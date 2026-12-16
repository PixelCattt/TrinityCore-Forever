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

// Classic 1.60 port of VMaNGOS src/scripts/world/npc_j_eevee.cpp (ScriptDev2 lineage, GPL-2)
// J'eevee (14500), the warlock imp in Gorzeeki Wildeyes' jar. One script, two jobs by map:
// - Scholomance (quest 7629 "Imp Delivery"): released in the alchemy lab ("Release Imp" 23180 -> event 8438, which summons him),
//   he works the tables, then gives his summoner the "Parchment Created" credit and teleports away.
// - Dire Maul (quest 7631 "Dreadsteed of Xoroth"): summoned by the ritual pedestal (classic_dreadsteed_ritual.cpp), he walks
//   the circle and lays out the ritual objects, then teleports away.

#include "ScriptMgr.h"
#include "Creature.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"
#include "classic_dire_maul.h"
#include "classic_scholomance.h"
#include "classic_script_text.h"
#include <array>

namespace
{
enum ClassicJeevee
{
    NPC_J_EEVEE                     = 14500,

    SPELL_J_EEVEE_SUMMONS_OBJECT    = 23140,
    SPELL_J_EEVEE_TELEPORT          = 7791,

    SAY_J_EEVEE_DREADSTEED_1        = 9702,
    SAY_J_EEVEE_DREADSTEED_2        = 9703,
    SAY_J_EEVEE_DREADSTEED_3        = 9704,
    SAY_J_EEVEE_DREADSTEED_4        = 9706,

    SAY_J_EEVEE_SCHOLOMANCE_1       = 9769,
    SAY_J_EEVEE_SCHOLOMANCE_2       = 9770,
    SAY_J_EEVEE_SCHOLOMANCE_3       = 9771,
    SAY_J_EEVEE_SCHOLOMANCE_4       = 9742
};

struct ClassicJeeveeLocation
{
    float x, y, z, o;
    uint32 wait;
};

std::array<ClassicJeeveeLocation, 5> const JeeveeDreadsteedLocations =
{ {
    { -38.939999f, 812.849976f, -29.530002f, 4.890318f, 3500 }, // spawn
    { -27.768442f, 812.457703f, -29.535814f, 6.258483f, 4000 }, // first point
    { -45.293509f, 822.046747f, -29.535671f, 2.211563f, 3000 }, // second point
    { -44.074763f, 802.921135f, -29.535734f, 4.357706f, 3000 }, // third point
    { -38.939999f, 812.849976f, -29.530002f, 4.890318f, 4000 }  // last point
} };

std::array<ClassicJeeveeLocation, 14> const JeeveeScholomanceLocations =
{ {
    { 38.706051f, 156.989319f, 83.545631f, 1.585528f, 2000 },   //  0 spawn, text 1
    { 38.123325f, 159.745956f, 83.545631f, 1.587492f, 300 },    //  1
    { 36.478260f, 160.530975f, 83.545631f, 3.179874f, 4000 },   //  2 works the table
    { 38.123325f, 159.745956f, 83.545631f, 5.250862f, 100 },    //  3 text 2 when he sets off
    { 41.213757f, 155.202774f, 83.545631f, 0.098650f, 50 },     //  4
    { 45.890804f, 155.115601f, 83.545631f, 0.018146f, 50 },     //  5
    { 46.639896f, 160.362015f, 83.545631f, 2.549089f, 50 },     //  6
    { 44.227440f, 160.631088f, 83.545631f, 2.549089f, 4000 },   //  7 works the table
    { 46.639896f, 160.362015f, 83.545631f, 5.250862f, 300 },    //  8 runs, text 3 when he sets off
    { 46.425823f, 154.547577f, 83.645631f, 3.108989f, 50 },     //  9
    { 34.415833f, 154.561859f, 83.645631f, 3.140403f, 50 },     // 10
    { 28.838001f, 160.411469f, 83.645631f, 2.378568f, 100 },    // 11 walks again
    { 33.201927f, 160.234833f, 83.645624f, 6.242730f, 4000 },   // 12 works the table, then text 4 + credit
    { 33.201927f, 160.234833f, 83.645624f, 6.242730f, 2000 }    // 13 done: teleports away
} };
}

// VMaNGOS npc_j_eevee_dreadsteedAI
struct classic_npc_j_eevee_dreadsteed : public ScriptedAI
{
    classic_npc_j_eevee_dreadsteed(Creature* creature) : ScriptedAI(creature)
    {
        me->SetWalk(true);
    }

    ObjectGuid playerGuid;
    uint32 waitTimer = JeeveeDreadsteedLocations[0].wait;
    uint8 currentPoint = 0;
    bool waypointReached = true;

    // the ritual pedestal hands over the player who started the ritual
    void SetGUID(ObjectGuid const& guid, int32 id) override
    {
        if (id == DM_JEEVEE_GUID_PLAYER)
            playerGuid = guid;
    }

    void MovementInform(uint32 type, uint32 pointId) override
    {
        if (type != POINT_MOTION_TYPE)
            return;

        switch (pointId)
        {
            case 1:
            case 2:
            case 3:
                me->SetFacingTo(JeeveeDreadsteedLocations[currentPoint].o);
                waypointReached = true;
                DoCastSelf(SPELL_J_EEVEE_SUMMONS_OBJECT);
                break;
            case 4:
                me->SetFacingTo(JeeveeDreadsteedLocations[currentPoint].o);
                waypointReached = true;
                if (Player* player = ObjectAccessor::GetPlayer(*me, playerGuid))
                    ClassicScriptText(SAY_J_EEVEE_DREADSTEED_4, me, player);
                DoCastSelf(SPELL_J_EEVEE_TELEPORT, true);
                break;
            default:
                break;
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (UpdateVictim())
            return;

        if (!waypointReached)
            return;

        if (waitTimer > diff)
        {
            waitTimer -= diff;
            return;
        }

        waypointReached = false;
        if (currentPoint >= JeeveeDreadsteedLocations.size() - 1)
        {
            me->DespawnOrUnsummon(); // VMaNGOS DisappearAndDie()
            return;
        }

        switch (currentPoint)
        {
            case 0: ClassicScriptText(SAY_J_EEVEE_DREADSTEED_1, me); break;
            case 1: ClassicScriptText(SAY_J_EEVEE_DREADSTEED_2, me); break;
            case 2: ClassicScriptText(SAY_J_EEVEE_DREADSTEED_3, me); break;
            default: break;
        }

        ++currentPoint;
        ClassicJeeveeLocation const& to = JeeveeDreadsteedLocations[currentPoint];
        me->GetMotionMaster()->MovePoint(currentPoint, to.x, to.y, to.z);
        waitTimer = to.wait;
    }
};

// VMaNGOS npc_j_eevee_scholomanceAI
struct classic_npc_j_eevee_scholomance : public ScriptedAI
{
    classic_npc_j_eevee_scholomance(Creature* creature) : ScriptedAI(creature)
    {
        me->SetWalk(true);
    }

    ObjectGuid playerGuid;
    uint32 waitTimer = 4000;
    uint32 attackRepeatTimer = 1000; // he keeps hitting the table at the work points
    uint8 currentPoint = 0;
    bool waypointReached = true;

    void IsSummonedBy(WorldObject* summoner) override
    {
        if (Player* player = summoner->ToPlayer())
        {
            playerGuid = player->GetGUID();
            player->HandleEmoteCommand(EMOTE_ONESHOT_KNEEL);
        }
    }

    void Reset() override { } // VMaNGOS: carry on from where he left off

    void MovementInform(uint32 type, uint32 pointId) override
    {
        if (type != POINT_MOTION_TYPE)
            return;

        me->SetFacingTo(JeeveeScholomanceLocations[currentPoint].o);
        waypointReached = true;
        switch (pointId)
        {
            case 2:
            case 7:
            case 12:
                me->HandleEmoteCommand(EMOTE_ONESHOT_ATTACK_UNARMED);
                attackRepeatTimer = 1000;
                break;
            case 13:
                DoCastSelf(SPELL_J_EEVEE_TELEPORT, true);
                break;
            default:
                break;
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (UpdateVictim())
            return;

        if (!waypointReached)
            return;

        if (waitTimer > diff)
        {
            waitTimer -= diff;

            if (currentPoint == 2 || currentPoint == 7 || currentPoint == 12)
            {
                if (attackRepeatTimer > diff)
                    attackRepeatTimer -= diff;
                else
                {
                    me->HandleEmoteCommand(EMOTE_ONESHOT_ATTACK_UNARMED);
                    attackRepeatTimer = 1000;
                }
            }
            return;
        }

        waypointReached = false;
        if (currentPoint >= JeeveeScholomanceLocations.size() - 1)
        {
            me->DespawnOrUnsummon(); // VMaNGOS DisappearAndDie()
            return;
        }

        switch (currentPoint)
        {
            case 0:
                ClassicScriptText(SAY_J_EEVEE_SCHOLOMANCE_1, me);
                break;
            case 3:
                ClassicScriptText(SAY_J_EEVEE_SCHOLOMANCE_2, me);
                break;
            case 8:
                ClassicScriptText(SAY_J_EEVEE_SCHOLOMANCE_3, me);
                me->SetWalk(false);
                break;
            case 11:
                me->SetWalk(true);
                break;
            case 12:
                ClassicScriptText(SAY_J_EEVEE_SCHOLOMANCE_4, me);
                if (Player* player = ObjectAccessor::GetPlayer(*me, playerGuid))
                    player->KilledMonsterCredit(NPC_J_EEVEE, me->GetGUID());
                break;
            default:
                break;
        }

        ++currentPoint;
        ClassicJeeveeLocation const& to = JeeveeScholomanceLocations[currentPoint];
        me->GetMotionMaster()->MovePoint(currentPoint, to.x, to.y, to.z);
        waitTimer = to.wait;
    }
};

class classic_npc_j_eevee : public CreatureScript
{
public:
    classic_npc_j_eevee() : CreatureScript("classic_npc_j_eevee") { }

    CreatureAI* GetAI(Creature* creature) const override
    {
        if (creature->GetMapId() == CLASSIC_MAP_DIRE_MAUL)
            return new classic_npc_j_eevee_dreadsteed(creature);
        if (creature->GetMapId() == ClassicScholomance::MapId)
            return new classic_npc_j_eevee_scholomance(creature);
        return nullptr;
    }
};

void AddSC_classic_npc_j_eevee()
{
    new classic_npc_j_eevee();
}
