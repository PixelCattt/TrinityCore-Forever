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

#ifndef LazyKeyGame_h__
#define LazyKeyGame_h__

#include "Define.h"
#include "SharedDefines.h"
#include <array>

class Player;
class Unit;

// The game side of LazyKey: what the player knows and can do, and the actions themselves, done the way the
// client's own requests are handled. Everything here runs on the world thread for the player who pressed the key.
namespace LazyKeyModule
{
    enum class CastOutcome : uint8
    {
        Cast,        // the spell (or item) went off
        Wait,        // a passing state: try again on a later press
        NoResource,  // not enough power or a missing reagent
        Refused      // anything else the server refused
    };

    enum class SpecRole : uint8 { Damage, Tank, Healer };

    // Highest rank of the rank-1 spell spellId in the player's spell book, or spellId when none is known.
    uint32 HighestKnownRank(Player const* player, uint32 spellId);

    // The highest known rank is off cooldown and off the global cooldown.
    bool IsReady(Player const* player, uint32 spellId);

    // Casts the highest known rank as the player, without sending the client an error text on a refusal.
    CastOutcome CastSpell(Player* player, uint32 spellId, Unit* target);

    // The player's last casts on an enemy are remembered from the cast until it lands plus a global cooldown (the aura of a debuff
    // can arrive a moment after the cast, or the cast missed): a press in that window treats the debuff as on the target, so the
    // next press doesn't cast it a second time. A missed debuff is cast again once the window is over.
    bool CastRecentlyOn(Player const* player, uint32 spellId, Unit const* target);

    void StartMeleeAttack(Player* player, Unit* target);
    void SendPetToAttack(Player* player, Unit* target);

    // On-use spell of the item in an equipment slot (0 when none), whether it is ready, and using it.
    uint32 EquippedOnUseSpell(Player const* player, uint8 equipmentSlot);
    bool IsEquippedItemReady(Player const* player, uint8 equipmentSlot);
    CastOutcome UseEquippedItem(Player* player, uint8 equipmentSlot);

    // Talent points the player spent in each of the class's three trees, left to right (0 each when unknown).
    std::array<int32, 3> TalentPointsPerTree(Player const* player);

    // A retail ChrSpecialization id for the player (the Forever client has one spec per class): the tree with the most talent
    // points, else the first signature spell the player knows, else the class default.
    uint32 EffectiveSpecId(Player const* player);
    SpecRole RoleOfSpec(uint8 playerClass, uint32 specId);

    // Current power in the units the client shows (rage is stored x10).
    int32 DisplayPower(Player const* player, Powers power);

    // Spell name in the default DBC locale, "spell" when missing. Never nullptr.
    char const* SpellName(uint32 spellId);
}

#endif // LazyKeyGame_h__
