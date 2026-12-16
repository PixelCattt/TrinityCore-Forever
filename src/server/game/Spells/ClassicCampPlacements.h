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

// Classic 1.60 (WoW Forever) camping: the camp feature placement spells, what each may be placed over, and the reaches the camp
// scripts count with. Shared by the placement script (scripts/Custom/Classic/world/classic_go_scripts.cpp, the limit per fire) and
// the playerbot camp manager, so both count a fire's features the same way.

#ifndef TRINITY_CLASSIC_CAMP_PLACEMENTS_H
#define TRINITY_CLASSIC_CAMP_PLACEMENTS_H

#include "Define.h"
#include <array>

namespace ClassicCamp
{
constexpr uint32 SPELL_FOCUS_CAMPFIRE_TYPE = 4;     // the campfire's spell focus (GameObject spell focus type)
constexpr float CAMPFIRE_RANGE = 15.0f;             // sitting this close to the fire (same as HandleStandStateChangeOpcode)
// features this close to the resting player count: Camp Benefits 1229741 finds them with its area effects 1 and 2 (creatures and
// gameobjects round the caster's spot, radius index 9 = 20 yards), not round the fire
constexpr float CAMP_FEATURE_RANGE = 20.0f;
constexpr uint32 NPC_REAGENT_BOT = 242498;
constexpr uint32 SPELL_REAGENT_BOT = 1307266;

// A player's campfire "allows ... the placement of up to $s1 additional camp features" (70707 client texts: Basic Campfire 1307227
// effect 0 = 3, Journeyman 1307252 = 5, Expert 1307237 = 10). Nothing counted them, so any number could be placed (Azeldof,
// 2026-11-02). A feature counts for the fire it stands near. The higher tier features "may be placed over" a lower one "to replace
// it": that one is removed and the count stays the same. A campfire that is part of the world (no spell made it) has no limit.
struct CampPlacement
{
    uint32 SpellId;
    std::array<uint32, 2> Replaces;     // camp feature gameobjects this one may be placed over
    uint32 ReplacesNpc = 0;             // or the camp feature creature it may be placed over
};

inline constexpr CampPlacement CampPlacements[] =
{
    { 1307229, { } },                   // Camp Chair
    { 1307230, { } },                   // Camp Tent
    { 1307234, { } },                   // Enchanted Lute
    { 1307239, { } },                   // Faction Banner
    { 1307240, { } },                   // Faction Banner
    { 1307244, { } },                   // First Aid Kit
    { 1307245, { } },                   // Fish Bowl
    { 1307251, { } },                   // Incense Candle
    { 1307254, { } },                   // Lodestone
    { 1307259, { } },                   // Mana Well
    { SPELL_REAGENT_BOT, { } },          // Reagent Bot
    { 1307223, { 651952 } },            // Arcane Salvager, over an Enchanted Lute
    { 1307242, { 651948 } },            // Fermenter, over a Mana Well
    { 1307243, { 612275 } },            // Field Guide, over a Camp Chair
    { 1307246, { 651954 } },            // Fishing Hut, over a Fish Bowl
    { 1307247, { 651954 } },            // Fishing Rack, over a Fish Bowl
    { 1307248, { 651955 } },            // Greenhouse, over an Incense Candle
    { 1307255, { 612350, 612351 } },    // Loom, over a Faction Banner
    { 1307261, { 651950 } },            // Master Forge, over a Sharpening Wheel
    { 1307264, { 651956 } },            // Molten Foundry, over a Lodestone
    { 1307265, { 651953 } },            // Plague Doctor's Laboratory, over a First Aid Kit
    // the Sharpening Wheel and the profession features were missing, so they did not count against the fire's limit and one placed
    // over its basic feature did not replace it (Discord, Sagiroth 2026-11-25). What each replaces is its "May be placed over" text
    // (70399 client). Cookie's Feast and the Iron Oven need a Cooking Fire, not a Campfire, so they are not counted here.
    { 1307392, { } },                   // Sharpening Wheel
    { 1307174, { } },                   // Anarchist's Workbench
    { 1307175, { 651950 } },            // Anvil, over a Sharpening Wheel
    { 1307172, { 651948 } },            // Alchemy Laboratory, over a Mana Well
    { 1307176, { 651952 } },            // Arcane Forge, over an Enchanted Lute
    { 1307386, { 651956 } },            // Rock Garden, over a Lodestone
    { 1307395, { 528996 } },            // Tanning Rack, over a Camp Tent
    { 1307391, { 528996 } },            // Sewing Machine, over a Camp Tent
    { 1307393, { 612350, 612351 } },    // Spinning Wheel, over a Faction Banner
    { 1307397, { 612275 } },            // Trapper's Workbench, over a Camp Chair
    { 1307396, { 651953 } },            // Toxin Study, over a First Aid Kit
    // the two features that summon a creature were missing too, so they did not count and did not replace anything (Discord,
    // Sagiroth 2026-12-10). Client texts (Spell.db2): the Repair Bot "May be placed over a Reagent Bot to replace it", the Seed
    // Hybridizer "May be placed over an Incense Candle to replace it"; neither says it is outside the fire's limit.
    { 1307385, { }, NPC_REAGENT_BOT },  // Repair Bot (creature 254695), over a Reagent Bot
    { 1307387, { 651955 } },            // Seed Hybridizer (creature 260105), over an Incense Candle
};

constexpr CampPlacement const* FindCampPlacement(uint32 spellId)
{
    for (CampPlacement const& placement : CampPlacements)
        if (placement.SpellId == spellId)
            return &placement;
    return nullptr;
}

} // namespace ClassicCamp

#endif
