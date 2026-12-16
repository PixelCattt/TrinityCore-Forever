/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// Classic 1.60 port of VMaNGOS src/scripts/eastern_kingdoms/eastern_plaguelands/stratholme/boss_nerubenkan.cpp (ScriptDev2 lineage, GPL-2)
// Scarabs as on live 1.60 combat logs: Crypt Scarabs (16795, 1.5 s cast, 8 short-lived scarabs) about every 3 s, Raise
// Undead Scarab (17235) about once or twice a fight; the VMaNGOS version spawned them by hand with no cast.

#include "ScriptMgr.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "InstanceScript.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"
#include "ThreatManager.h"
#include "classic_stratholme.h"

namespace
{
enum ClassicNerubenkan : uint32
{
    SPELL_ENCASINGWEBS          = 4962,
    SPELL_PIERCEARMOR           = 6016,
    SPELL_RAISEUNDEADSCARAB     = 17235,
    SPELL_CRYPT_SCARABS         = 16795
};
}

struct classic_boss_nerubenkan : public ScriptedAI
{
    classic_boss_nerubenkan(Creature* creature) : ScriptedAI(creature) { }

    uint32 EncasingWebs_Timer = 0;
    uint32 PierceArmor_Timer = 0;
    uint32 RaiseUndeadScarab_Timer = 0;
    uint32 CryptScarabs_Timer = 0;

    ObjectGuid WebbedPlayerGuid;
    float WebbedPlayerAggro = 0.0f;

    void Reset() override
    {
        EncasingWebs_Timer = 7000;
        PierceArmor_Timer = 15000;
        RaiseUndeadScarab_Timer = urand(8000, 12000);
        CryptScarabs_Timer = 3000;

        WebbedPlayerGuid.Clear();
        WebbedPlayerAggro = 0;
    }

    void JustSummoned(Creature* summon) override
    {
        if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
            summon->AI()->AttackStart(target);
    }

    void JustDied(Unit* /*killer*/) override
    {
        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(TYPE_NERUB, DONE);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        if (!WebbedPlayerGuid.IsEmpty())
        {
            if (Player* pTarget = ObjectAccessor::GetPlayer(*me, WebbedPlayerGuid))
            {
                if (!pTarget->HasAura(SPELL_ENCASINGWEBS))
                {
                    me->GetThreatManager().AddThreat(pTarget, WebbedPlayerAggro, nullptr, true, true);
                    WebbedPlayerGuid.Clear();
                    WebbedPlayerAggro = 0;
                }
            }
            else
            {
                WebbedPlayerGuid.Clear();
                WebbedPlayerAggro = 0;
            }
        }

        //EncasingWebs
        if (EncasingWebs_Timer < diff)
        {
            if (Unit* pTarget = me->GetVictim())
            {
                if (DoCast(pTarget, SPELL_ENCASINGWEBS) == SPELL_CAST_OK)
                {
                    WebbedPlayerGuid = pTarget->GetGUID();
                    WebbedPlayerAggro = me->GetThreatManager().GetThreat(pTarget);
                    me->GetThreatManager().ModifyThreatByPercent(pTarget, -100);
                    EncasingWebs_Timer = urand(10000, 15000);
                }
            }
        }
        else
            EncasingWebs_Timer -= diff;

        //PierceArmor
        if (PierceArmor_Timer < diff)
        {
            if (DoCastVictim(SPELL_PIERCEARMOR) == SPELL_CAST_OK)
                PierceArmor_Timer = urand(15000, 20000);
        }
        else
            PierceArmor_Timer -= diff;

        //RaiseUndeadScarab
        if (RaiseUndeadScarab_Timer < diff)
        {
            if (DoCastSelf(SPELL_RAISEUNDEADSCARAB) == SPELL_CAST_OK)
            {
                RaiseUndeadScarab_Timer = urand(15000, 25000);
                return;
            }
        }
        else
            RaiseUndeadScarab_Timer -= diff;

        //CryptScarabs
        if (CryptScarabs_Timer < diff)
        {
            if (DoCastSelf(SPELL_CRYPT_SCARABS) == SPELL_CAST_OK)
                CryptScarabs_Timer = urand(2500, 3500);
        }
        else
            CryptScarabs_Timer -= diff;
    }
};

void AddSC_classic_boss_nerubenkan()
{
    RegisterCreatureAI(classic_boss_nerubenkan);
}
