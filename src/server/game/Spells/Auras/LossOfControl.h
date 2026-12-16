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

#ifndef TRINITY_LOSS_OF_CONTROL_H
#define TRINITY_LOSS_OF_CONTROL_H

#include "Define.h"
#include "SharedDefines.h"
#include "SpellAuraDefines.h"

class AuraApplication;

// Classic 1.60: the centre-screen loss-of-control alert ("Stunned 4.2", "Silenced", "Holy locked"). Live sends
// SMSG_LOSS_OF_CONTROL_AURA_UPDATE when a crowd-control aura lands and SMSG_ADD_LOSS_OF_CONTROL when an interrupt locks a school.
// Every type below comes from the live sniffs of 2026-12-01..12 (566 aura updates, 12 school lockouts), as type / mechanic pairs:
// 1/charm (possess), 2/disoriented + 2/polymorph (confuse), 3/charm, 4/horror (fear without the fear mechanic), 5/fear + 5/sleep +
// 5/freeze + 5/knockout + 5/sapped (stun without the stun mechanic), 6/banish (pacify), 7/root, 8/silence, 10/disarm, 11 (school
// lockouts, mechanic 0 or interrupt), 12/stun, 13/fear. The order is the retail one; 9 (pacify + silence) is the only value the
// sniffs did not show, it is the slot between silence and disarm in that order.
namespace LossOfControl
{
    enum Type : uint8
    {
        TYPE_NONE               = 0,
        TYPE_POSSESS            = 1,
        TYPE_CONFUSE            = 2,
        TYPE_CHARM              = 3,
        TYPE_FEAR               = 4,
        TYPE_STUN               = 5,
        TYPE_PACIFY             = 6,
        TYPE_ROOT               = 7,
        TYPE_SILENCE            = 8,
        TYPE_PACIFY_SILENCE     = 9,
        TYPE_DISARM             = 10,
        TYPE_SCHOOL_INTERRUPT   = 11,
        TYPE_STUN_MECHANIC      = 12,
        TYPE_FEAR_MECHANIC      = 13
    };

    // The alert type for one aura effect, TYPE_NONE when the effect takes no control away. mechanic: the effect's mechanic (its
    // own, else the spell's).
    inline Type TypeForAura(uint32 auraType, uint32 mechanic)
    {
        switch (auraType)
        {
            case SPELL_AURA_MOD_POSSESS:
                return TYPE_POSSESS;
            case SPELL_AURA_MOD_CONFUSE:
                return TYPE_CONFUSE;
            case SPELL_AURA_MOD_CHARM:
                return TYPE_CHARM;
            case SPELL_AURA_MOD_FEAR:
                return mechanic == MECHANIC_FEAR ? TYPE_FEAR_MECHANIC : TYPE_FEAR;
            case SPELL_AURA_MOD_STUN:
            case SPELL_AURA_MOD_STUN_DISABLE_GRAVITY:
                return mechanic == MECHANIC_STUN ? TYPE_STUN_MECHANIC : TYPE_STUN;
            case SPELL_AURA_MOD_PACIFY:
                return TYPE_PACIFY;
            case SPELL_AURA_MOD_ROOT:
            case SPELL_AURA_MOD_ROOT_2:
            case SPELL_AURA_MOD_ROOT_DISABLE_GRAVITY:
                return TYPE_ROOT;
            case SPELL_AURA_MOD_SILENCE:
                return TYPE_SILENCE;
            case SPELL_AURA_MOD_PACIFY_SILENCE:
                return TYPE_PACIFY_SILENCE;
            case SPELL_AURA_MOD_DISARM:
            case SPELL_AURA_MOD_DISARM_OFFHAND:
            case SPELL_AURA_MOD_DISARM_RANGED:
                return TYPE_DISARM;
            default:
                return TYPE_NONE;
        }
    }

    // Sends SMSG_LOSS_OF_CONTROL_AURA_UPDATE for the crowd-control effects in effMask of a harmful aura on a player (nothing when
    // none of them takes control away). Like live, it goes to everyone who sees the player: the battleground sniff of 2026-12-11
    // carries it for 70 different players; each client shows only its own. Defined in Unit.cpp.
    void SendAuraUpdate(AuraApplication const* aurApp, uint32 effMask);
}

#endif
