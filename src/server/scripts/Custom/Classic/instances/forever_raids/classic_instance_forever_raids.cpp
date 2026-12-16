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

// Classic 1.60 (Forever): the two raids live opened on 9 Dec 2026, Hyjal Summit (map 2981, 20 players, 13 bosses) and
// The Barrow Deeps (map 3052, 10 players, 8 bosses). EARLY VERSION: no sniff of either raid exists yet, so the bosses are
// simple stand-ins (their own SmartAI: melee plus the few spells the client and DBM name for them) that drop the loot the
// public loot reads list. These scripts only keep the boss states, so kills save to the weekly raid lock and the client gets
// ENCOUNTER_START / ENCOUNTER_END / BOSS_KILL. Replace the stand-ins boss by boss as live data appears.
//
// Encounter ids: client 71346 DungeonEncounter (opened by the live keys, raidkeys-1210; Hyjal 3337-3349 also in the live
// hotfix cache, push 114938). 3488 Umbrinoth is in the client too but is not one of the eight bosses live has, so it is left
// out. Creature ids: DBM-Vanilla for Chillhowl 259867 / Well of Sorrow 259866; every other boss is a stand-in entry
// 8387000-8387026 (2026_12_10_90 world SQL) until the live creature is known. Live ids (world 2026_12_10_97, ForeverDB loot
// lists): Bandalar 249790, Old Gloomlurker 250070, Tracker Stillwind 250074, Gharalis 250075, Ancient of Decay 250076,
// Kathris 250077, Khalith 259902, Elder Tangleclaw 259904; part 2 (world 2026_12_10_98): Time-Lost Battalion 263564,
// Sylvestris 257638, Anara 249787, Elder Minderel 253861, Nythus 250078, Amethrax 259907.

#include "ScriptMgr.h"
#include "InstanceScript.h"
#include "Log.h"
#include "Map.h"
#include "SpellAuraEffects.h"
#include "SpellScript.h"
#include "Unit.h"
#include "SpellScript.h"
#include "Unit.h"
#include "classic_dungeon_encounter_tracker.h"
#include "Containers.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "Spell.h"
#include "SpellInfo.h"

namespace
{
constexpr uint32 CLASSIC_HYJAL_SUMMIT_MAP_ID = 2981;
constexpr uint32 CLASSIC_BARROW_DEEPS_MAP_ID = 3052;

enum ClassicHyjalSummitBosses : uint32
{
    CHS_BANDALAR = 0,           // 3337 Bandalar, Summit Guardian
    CHS_OLD_GLOOMLURKER,        // 3338
    CHS_TIME_LOST_BATTALION,    // 3339
    CHS_SYLVESTRIS,             // 3340 Sylvestris and Stormwraith
    CHS_PRIESTESS_ECLIPSE,      // 3341 Priestess of the Eclipse (Anara Chillwind)
    CHS_RESTORATION_ALARO,      // 3342 The Restoration of Ala'ro (Elder Minderel)
    CHS_TRACKER_STILLWIND,      // 3343
    CHS_ANCIENT_OF_DECAY,       // 3344
    CHS_GHARALIS,               // 3345 Gharalis the Abyssal
    CHS_KATHRIS,                // 3346 Kathris the Haunted
    CHS_COUNCIL_OF_THORNS,      // 3347
    CHS_NYTHUS,                 // 3348 Nythus the Dreambound
    CHS_WILD_KING,              // 3349 The Wild King
    CHS_MAX
};

enum ClassicBarrowDeepsBosses : uint32
{
    CBD_CHILLHOWL = 0,          // 3491 Yeti (Chillhowl)
    CBD_ELDER_TANGLECLAW,       // 3486 Furbolg Shaman (Elder Tangleclaw)
    CBD_KHALITH,                // 3489 Khalith the Dreadspinner
    CBD_WELL_OF_SORROW,         // 3483
    CBD_AMETHRAX,               // 3484
    CBD_DELLYNAR,               // 3487 Del'lynar Songwood
    CBD_RAVUS_DARLISSA,         // 3485 Torment of the Sayaad (Ravus and Darlissa)
    CBD_SONYA,                  // 3490 The Fallen Warden (Sonya Darkhallow)
    CBD_MAX
};

constexpr ClassicDungeonBossEntry ClassicHyjalSummitBossEntries[] =
{
    { CHS_BANDALAR, 249790 },
    { CHS_OLD_GLOOMLURKER, 250070 },
    { CHS_TIME_LOST_BATTALION, 263564 },
    { CHS_SYLVESTRIS, 257638 },            // Sylvestris Dusksong
    { CHS_SYLVESTRIS, 8387004 },            // Stormwraith, her hippogryph: both must die
    { CHS_PRIESTESS_ECLIPSE, 249787 },
    { CHS_RESTORATION_ALARO, 253861 },
    { CHS_TRACKER_STILLWIND, 250074 },
    { CHS_ANCIENT_OF_DECAY, 250076 },
    { CHS_GHARALIS, 250075 },
    { CHS_KATHRIS, 250077 },
    { CHS_COUNCIL_OF_THORNS, 8387011 },     // three council members, all must die
    { CHS_COUNCIL_OF_THORNS, 8387012 },
    { CHS_COUNCIL_OF_THORNS, 8387013 },
    { CHS_NYTHUS, 250078 },
    { CHS_WILD_KING, 8387015 }
};

constexpr ClassicDungeonBossEntry ClassicBarrowDeepsBossEntries[] =
{
    { CBD_CHILLHOWL, 259867 },
    { CBD_ELDER_TANGLECLAW, 259904 },
    { CBD_KHALITH, 259902 },
    { CBD_KHALITH, 271308 },                // Broodweaver Arrax (world 2026_12_14_81): both must die
    { CBD_WELL_OF_SORROW, 259866 },
    { CBD_AMETHRAX, 259907 },
    { CBD_DELLYNAR, 8387025 },
    { CBD_RAVUS_DARLISSA, 8387023 },        // Ravus
    { CBD_RAVUS_DARLISSA, 8387024 },        // Darlissa: both must die
    { CBD_SONYA, 8387026 }
};

// one Server.log line per boss state change, so a test run can check pulls, wipes and kills without a client
void ClassicForeverRaidLogBossState(InstanceScript const& script, char const* raid, uint32 bossId, EncounterState state)
{
    TC_LOG_INFO("server.raids", "[raids] {} instance {} boss {} state {}", raid, script.instance->GetInstanceId(), bossId, InstanceScript::GetBossStateName(state));
}
}

class classic_instance_hyjal_summit : public InstanceMapScript
{
public:
    classic_instance_hyjal_summit() : InstanceMapScript("classic_instance_hyjal_summit", CLASSIC_HYJAL_SUMMIT_MAP_ID) { }

    struct classic_instance_hyjal_summit_InstanceScript : public InstanceScript
    {
        classic_instance_hyjal_summit_InstanceScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders("CHS");
            SetBossNumber(CHS_MAX);
            static constexpr DungeonEncounterData encounters[] =
            {
                { CHS_BANDALAR, {{ 3337 }} },
                { CHS_OLD_GLOOMLURKER, {{ 3338 }} },
                { CHS_TIME_LOST_BATTALION, {{ 3339 }} },
                { CHS_SYLVESTRIS, {{ 3340 }} },
                { CHS_PRIESTESS_ECLIPSE, {{ 3341 }} },
                { CHS_RESTORATION_ALARO, {{ 3342 }} },
                { CHS_TRACKER_STILLWIND, {{ 3343 }} },
                { CHS_ANCIENT_OF_DECAY, {{ 3344 }} },
                { CHS_GHARALIS, {{ 3345 }} },
                { CHS_KATHRIS, {{ 3346 }} },
                { CHS_COUNCIL_OF_THORNS, {{ 3347 }} },
                { CHS_NYTHUS, {{ 3348 }} },
                { CHS_WILD_KING, {{ 3349 }} }
            };
            LoadDungeonEncounterData(encounters);
        }

        ClassicDungeonEncounterTracker _encounterTracker{ *this, ClassicHyjalSummitBossEntries };

        bool SetBossState(uint32 id, EncounterState state) override
        {
            EncounterState const old = GetBossState(id);
            if (!InstanceScript::SetBossState(id, state))
                return false;
            if (old != state)
                ClassicForeverRaidLogBossState(*this, "Hyjal Summit", id, state);
            return true;
        }

        void OnCreatureCreate(Creature* creature) override
        {
            InstanceScript::OnCreatureCreate(creature);
            _encounterTracker.OnCreatureCreate(creature);
        }

        void OnCreatureRemove(Creature* creature) override
        {
            InstanceScript::OnCreatureRemove(creature);
            _encounterTracker.OnCreatureRemove(creature);
        }

        void OnUnitDeath(Unit* unit) override
        {
            _encounterTracker.OnUnitDeath(unit);
        }

        void Update(uint32 diff) override
        {
            _encounterTracker.Update(diff);
        }
    };

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new classic_instance_hyjal_summit_InstanceScript(map);
    }
};

class classic_instance_barrow_deeps : public InstanceMapScript
{
public:
    classic_instance_barrow_deeps() : InstanceMapScript("classic_instance_barrow_deeps", CLASSIC_BARROW_DEEPS_MAP_ID) { }

    struct classic_instance_barrow_deeps_InstanceScript : public InstanceScript
    {
        classic_instance_barrow_deeps_InstanceScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders("CBD");
            SetBossNumber(CBD_MAX);
            static constexpr DungeonEncounterData encounters[] =
            {
                { CBD_CHILLHOWL, {{ 3491 }} },
                { CBD_ELDER_TANGLECLAW, {{ 3486 }} },
                { CBD_KHALITH, {{ 3489 }} },
                { CBD_WELL_OF_SORROW, {{ 3483 }} },
                { CBD_AMETHRAX, {{ 3484 }} },
                { CBD_DELLYNAR, {{ 3487 }} },
                { CBD_RAVUS_DARLISSA, {{ 3485 }} },
                { CBD_SONYA, {{ 3490 }} }
            };
            LoadDungeonEncounterData(encounters);
        }

        ClassicDungeonEncounterTracker _encounterTracker{ *this, ClassicBarrowDeepsBossEntries };

        bool SetBossState(uint32 id, EncounterState state) override
        {
            EncounterState const old = GetBossState(id);
            if (!InstanceScript::SetBossState(id, state))
                return false;
            if (old != state)
                ClassicForeverRaidLogBossState(*this, "Barrow Deeps", id, state);
            return true;
        }

        void OnCreatureCreate(Creature* creature) override
        {
            InstanceScript::OnCreatureCreate(creature);
            _encounterTracker.OnCreatureCreate(creature);
        }

        void OnCreatureRemove(Creature* creature) override
        {
            InstanceScript::OnCreatureRemove(creature);
            _encounterTracker.OnCreatureRemove(creature);
        }

        void OnUnitDeath(Unit* unit) override
        {
            _encounterTracker.OnUnitDeath(unit);
        }

        void Update(uint32 diff) override
        {
            _encounterTracker.Update(diff);
        }
    };

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new classic_instance_barrow_deeps_InstanceScript(map);
    }
};

// Ancient of Decay (250076), Putrefaction. Client spell data: the 8 s channel 1258974 ticks 1259290 every second; 1259290 is a
// dummy on up to 3 enemies within 28 yd. Each hit sends the missile 1259678 at that player, which lands as 1315449 and summons
// a Fungi (274411) on the spot; the Fungi casts Spore Explosion 1315458 (world SQL 2026_12_10_99). The dummy has no effect of
// its own, so this script does that step. 1315449 is cast straight at the player (it is a missile itself, speed 1000): our core
// hands 1259678's trigger the boss as target, and 1315449 is flagged only-on-player, so that chain summoned nothing (r9 test).
class classic_spell_ancient_of_decay_putrefaction : public SpellScript
{
    static constexpr uint32 SPELL_PUTREFACTION_SUMMON_FUNGI = 1315449;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_PUTREFACTION_SUMMON_FUNGI });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!caster || !target)
            return;

        TC_LOG_DEBUG("server.raids", "[raids] Putrefaction: Fungi at {}", target->GetName());
        caster->CastSpell(target, SPELL_PUTREFACTION_SUMMON_FUNGI, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_ancient_of_decay_putrefaction::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// Putrefaction channel 1258974: effect 1 is a stun on the boss itself (it stands still for the 8 s). Our core stops every
// current cast when a stun lands (Unit::SetStunned -> CastStop), which would end this channel the moment it starts, even
// though the spell is flagged usable while stunned. So the stun's default handler is skipped here; a channelling creature
// neither moves nor swings anyway, so the fight looks the same.
class classic_aura_ancient_of_decay_putrefaction_channel : public AuraScript
{
    void PreventSelfStun(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        PreventDefaultAction();
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(classic_aura_ancient_of_decay_putrefaction_channel::PreventSelfStun, EFFECT_1, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
        OnEffectRemove += AuraEffectRemoveFn(classic_aura_ancient_of_decay_putrefaction_channel::PreventSelfStun, EFFECT_1, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
    }
};

// Chillhowl (259867), Stalagmite Upheaval. Client spell data (71346): 1302987 is a dummy on the enemies around him, and its
// tooltip says it "summons a stalagmite at an enemy's location, inflicting Frost damage to that enemy and all enemies within
// 5 yds". The 5 yd damage is 1305105 (area enemy around a destination, 5 yd) and 1310274 is the short dummy aura that marks the
// player first. So this script picks one player, marks them, and when the mark runs out the stalagmite lands where they stand
// then (players who move off the spot dodge it). Live combat logs (EG Link, CC BY 4.0) show about 23 casts per pull; the
// timer is in world SQL 2026_12_14_84 (INFERRED from that count).
class classic_spell_chillhowl_stalagmite_upheaval : public SpellScript
{
    static constexpr uint32 SPELL_STALAGMITE_UPHEAVAL_MARK = 1310274;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_STALAGMITE_UPHEAVAL_MARK });
    }

    void PickOnePlayer(std::list<WorldObject*>& targets)
    {
        targets.remove_if([](WorldObject* target) { return !target->IsPlayer(); });
        if (targets.size() > 1)
            Trinity::Containers::RandomResize(targets, 1);
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        if (Unit* target = GetHitUnit())
            GetCaster()->CastSpell(target, SPELL_STALAGMITE_UPHEAVAL_MARK, true);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(classic_spell_chillhowl_stalagmite_upheaval::PickOnePlayer, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectHitTarget += SpellEffectFn(classic_spell_chillhowl_stalagmite_upheaval::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

class classic_aura_chillhowl_stalagmite_upheaval_mark : public AuraScript
{
    static constexpr uint32 SPELL_STALAGMITE_UPHEAVAL_DAMAGE = 1305105;

    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_STALAGMITE_UPHEAVAL_DAMAGE });
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;

        Unit* caster = GetCaster();
        if (!caster || !caster->IsAlive())
            return;

        Position const spot = GetTarget()->GetPosition();
        caster->CastSpell(spot, SPELL_STALAGMITE_UPHEAVAL_DAMAGE, CastSpellExtraArgs(true));
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_chillhowl_stalagmite_upheaval_mark::HandleRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Khalith the Dreadspinner (259902), with Broodweaver Arrax (271308, SmartAI). From DBM-Raids-Forever (DBM-Vanilla, facts only)
// and the client spell data: Khalith does no damage himself. 1.2-2.4 s into the pull he casts Fixate (1308207: 1.0 s cast, then
// a 20 s channel on a random player that he may move during; its aura fixes his threat on that player). If he reaches the
// player he stops the channel and casts Coiled Gallows (1308194, 4.0 s) on them; a player who gets away interrupts it. After a
// full channel, a Gallows or an escape he fixates again (channel start to the next: 21.0-21.9 s). Gallows makes the player cast
// 1292098 on themselves: pacified, no actions, 25 damage a second, and a linked web (264331) the raid kills to free them
// (the web's death casts 1292326, which removes 1292098). The spell's vehicle ride (1292100) has no vehicle data, so the
// "immobilized" part of its tooltip is done here as a root. Arrax tells Khalith when it is pulled (data 1) and when it dies
// (data 2: Enrage 1303979, guides). The webs are cleared from every player on a wipe or a kill.
struct classic_boss_khalith_dreadspinner : public ScriptedAI
{
    enum
    {
        NPC_BROODWEAVER_ARRAX = 271308,
        SPELL_FIXATE          = 1308207,
        SPELL_COILED_GALLOWS  = 1308194,
        SPELL_GALLOWS_WEB     = 1292098,
        SPELL_KHALITH_ENRAGE  = 1303979,
        EVENT_FIXATE          = 1,
        EVENT_CHECK_REACH     = 2,
        DATA_BOND_PULLED      = 1,
        DATA_ARRAX_DIED       = 2
    };

    explicit classic_boss_khalith_dreadspinner(Creature* creature) : ScriptedAI(creature) { }

    void InitializeAI() override
    {
        me->SetCanMelee(false);
        ScriptedAI::InitializeAI();
    }

    void Reset() override
    {
        _events.Reset();
        _fixateTarget.Clear();
        _gallowsTarget.Clear();
        me->SetCanMelee(false);
    }

    void JustEngagedWith(Unit* who) override
    {
        ScriptedAI::JustEngagedWith(who);
        DoZoneInCombat();
        if (Creature* arrax = me->FindNearestCreature(NPC_BROODWEAVER_ARRAX, 60.0f))
            if (!arrax->IsInCombat() && arrax->AI())
                arrax->AI()->SetData(DATA_BOND_PULLED, DATA_BOND_PULLED);
        _events.ScheduleEvent(EVENT_FIXATE, 1200ms, 2400ms);
        _events.ScheduleEvent(EVENT_CHECK_REACH, 250ms);
    }

    void SetData(uint32 id, uint32 value) override
    {
        if (id == DATA_BOND_PULLED && value == DATA_BOND_PULLED && !me->IsInCombat() && me->IsAlive())
            DoZoneInCombat();
        else if (id == DATA_ARRAX_DIED && value == DATA_ARRAX_DIED && me->IsAlive())
            DoCastSelf(SPELL_KHALITH_ENRAGE, true);
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        ClearWebs();
        ScriptedAI::EnterEvadeMode(why);
    }

    void JustDied(Unit* /*killer*/) override
    {
        ClearWebs();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_FIXATE:
                    if (me->HasUnitState(UNIT_STATE_CASTING))
                    {
                        _events.Repeat(500ms);
                        break;
                    }
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 0.0f, true))
                    {
                        _fixateTarget = target->GetGUID();
                        DoCast(target, SPELL_FIXATE);
                        TC_LOG_DEBUG("server.raids", "[raids] Khalith fixates {}", target->GetName());
                    }
                    _events.Repeat(21000ms, 21900ms);
                    break;
                case EVENT_CHECK_REACH:
                    CheckReach();
                    _events.Repeat(250ms);
                    break;
                default:
                    break;
            }
        }
    }

private:
    void CheckReach()
    {
        // Gallows cast running: a player who got out of reach breaks it, then he fixates again.
        if (!_gallowsTarget.IsEmpty())
        {
            Spell* spell = me->GetCurrentSpell(CURRENT_GENERIC_SPELL);
            if (!spell || spell->GetSpellInfo()->Id != SPELL_COILED_GALLOWS)
            {
                _gallowsTarget.Clear();
                _events.RescheduleEvent(EVENT_FIXATE, 500ms);
                return;
            }
            Unit* target = ObjectAccessor::GetUnit(*me, _gallowsTarget);
            if (!target || !target->IsAlive() || !me->IsWithinMeleeRange(target))
            {
                me->InterruptSpell(CURRENT_GENERIC_SPELL);
                _gallowsTarget.Clear();
                _events.RescheduleEvent(EVENT_FIXATE, 500ms);
            }
            return;
        }

        if (_fixateTarget.IsEmpty())
            return;

        Spell* channel = me->GetCurrentSpell(CURRENT_CHANNELED_SPELL);
        if (!channel || channel->GetSpellInfo()->Id != SPELL_FIXATE)
            return;

        Unit* target = ObjectAccessor::GetUnit(*me, _fixateTarget);
        if (!target || !target->IsAlive() || target->HasAura(SPELL_GALLOWS_WEB) || !me->IsWithinMeleeRange(target))
            return;

        me->InterruptSpell(CURRENT_CHANNELED_SPELL);
        _fixateTarget.Clear();
        _gallowsTarget = target->GetGUID();
        DoCast(target, SPELL_COILED_GALLOWS);
        _events.RescheduleEvent(EVENT_FIXATE, 4500ms);
        TC_LOG_DEBUG("server.raids", "[raids] Khalith casts Coiled Gallows on {}", target->GetName());
    }

    void ClearWebs()
    {
        if (InstanceScript* instance = me->GetInstanceScript())
            instance->DoRemoveAurasDueToSpellOnPlayers(SPELL_GALLOWS_WEB);
    }

    EventMap _events;
    ObjectGuid _fixateTarget;
    ObjectGuid _gallowsTarget;
};

// Coiled Gallows web on the player (1292098): its tooltip says "pacifying and immobilizing"; the immobilizing comes from a
// vehicle ride we have no data for, so the player is rooted while the web lasts.
class classic_aura_khalith_coiled_gallows_web : public AuraScript
{
    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->SetControlled(true, UNIT_STATE_ROOT);
    }

    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        GetTarget()->SetControlled(false, UNIT_STATE_ROOT);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_aura_khalith_coiled_gallows_web::HandleApply, EFFECT_2, SPELL_AURA_MOD_NO_ACTIONS, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(classic_aura_khalith_coiled_gallows_web::HandleRemove, EFFECT_2, SPELL_AURA_MOD_NO_ACTIONS, AURA_EFFECT_HANDLE_REAL);
    }
};

void AddSC_classic_instance_forever_raids()
{
    new classic_instance_hyjal_summit();
    new classic_instance_barrow_deeps();
    RegisterSpellScript(classic_spell_ancient_of_decay_putrefaction);
    RegisterSpellScript(classic_aura_ancient_of_decay_putrefaction_channel);
    RegisterSpellScript(classic_spell_chillhowl_stalagmite_upheaval);
    RegisterSpellScript(classic_aura_chillhowl_stalagmite_upheaval_mark);
    RegisterCreatureAI(classic_boss_khalith_dreadspinner);
    RegisterSpellScript(classic_aura_khalith_coiled_gallows_web);
}
