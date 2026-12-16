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



// One-button rotation for every class but the warlock (which keeps its own, LazyLockRules.h): the decision, on plain numbers.
//
// `.lazy` (the LazyKey add-on's key) gives the single next spell for the player's class, role and target, from what the
// player knows, what is ready, what is already on the target and the resources. LazyKeyPress.cpp gathers those facts from the live
// Player and casts the answer; this header holds no game objects, so the order of the rules is unit-tested (tests/game/LazyKeyRules.cpp).
//
// Spell ids are rank 1 of the vanilla (1.12) spells; the caller casts and checks the highest rank the player knows.
// Roles: the player's spec decides (tank / healer spec), `.lazy dps|tank|heal` overrides it for that press.
//   heal  the most hurt group member in reach (or the player) gets the heal that fits the gap; with nobody hurt the press fights.
//   tank  stance / form first, a taunt when the target is on someone else, the threat spells, then the rage dump.
//   dps   procs and executes, cooldowns on fights that last (bosses, players), dots kept up, the filler.
//
// Files: LazyKeyCommon.h (Input, Choice, helpers), LazyKey<Class>.h (each class's ids, spells and rotation), LazyKeyHeal.h (healing),
// and this header, which ties them together.
#pragma once

#include "LazyKeyWarrior.h"
#include "LazyKeyPaladin.h"
#include "LazyKeyHunter.h"
#include "LazyKeyRogue.h"
#include "LazyKeyPriest.h"
#include "LazyKeyShaman.h"
#include "LazyKeyMage.h"
#include "LazyKeyDruid.h"
#include "LazyKeyHeal.h"

namespace LazyKey {

// Every spell a class's rules look at: the caller fills known / ready / auras for these only.
inline std::vector<uint32_t> const& Spells(uint8_t cls)
{
    static std::vector<uint32_t> const none;
    switch (cls)
    {
        case kWarrior: return WarriorSpells();
        case kPaladin: return PaladinSpells();
        case kHunter: return HunterSpells();
        case kRogue: return RogueSpells();
        case kPriest: return PriestSpells();
        case kShaman: return ShamanSpells();
        case kMage: return MageSpells();
        case kDruid: return DruidSpells();
        default: return none;
    }
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
// Not the wand's Shoot: any spell cast after it stops the wand, so the press that starts it ends there (a priest dry of mana started
// the wand and the same press went on to Vampiric Embrace or Shadow Word: Pain, which stopped it again). Auto Shot runs beside the shots.
inline bool OffGlobalCooldown(uint32_t id)
{
    return WarriorOffGlobalCooldown(id)
        || PaladinOffGlobalCooldown(id)
        || HunterOffGlobalCooldown(id)
        || RogueOffGlobalCooldown(id)
        || PriestOffGlobalCooldown(id)
        || ShamanOffGlobalCooldown(id)
        || MageOffGlobalCooldown(id)
        || DruidOffGlobalCooldown(id);
}

// The talent tree (1-3, 0 = unknown) of a ChrSpecialization id; a druid's Guardian (104) plays the Feral tree.
constexpr int TreeOfSpec(uint8_t cls, uint32_t spec)
{
    switch (cls)
    {
        case kWarrior: return spec == 71 ? 1 : spec == 72 ? 2 : spec == 73 ? 3 : 0;
        case kPaladin: return spec == 65 ? 1 : spec == 66 ? 2 : spec == 70 ? 3 : 0;
        case kHunter:  return spec == 253 ? 1 : spec == 254 ? 2 : spec == 255 ? 3 : 0;
        case kRogue:   return spec == 259 ? 1 : spec == 260 ? 2 : spec == 261 ? 3 : 0;
        case kPriest:  return spec == 256 ? 1 : spec == 257 ? 2 : spec == 258 ? 3 : 0;
        case kShaman:  return spec == 262 ? 1 : spec == 263 ? 2 : spec == 264 ? 3 : 0;
        case kMage:    return spec == 62 ? 1 : spec == 63 ? 2 : spec == 64 ? 3 : 0;
        case kDruid:   return spec == 102 ? 1 : (spec == 103 || spec == 104) ? 2 : spec == 105 ? 3 : 0;
        default:       return 0;
    }
}

inline Choice WhileChanneling(Input const& in)
{
    switch (in.cls)
    {
        case kWarrior: return WarriorWhileChanneling(in);
        case kPaladin: return PaladinWhileChanneling(in);
        case kHunter: return HunterWhileChanneling(in);
        case kRogue: return RogueWhileChanneling(in);
        case kPriest: return PriestWhileChanneling(in);
        case kShaman: return ShamanWhileChanneling(in);
        case kMage: return MageWhileChanneling(in);
        case kDruid: return DruidWhileChanneling(in);
        default: return Nothing("busy channelling");
    }
}

// The next spell for this press, and in `why` the rule that chose it.
inline Choice Pick(Input const& in)
{
    if (in.casting)
        return in.channeling ? WhileChanneling(in) : Nothing("busy casting");
    if (in.role == Role::Heal && CanHeal(in.cls))
    {
        Choice const heal = PickHeal(in);
        if (heal.spell || heal.cancel_form)
            return heal;
        // Nobody needs a heal: fight, but keep mana for the next heal.
        if (in.in_combat && in.mana_pct < 40 && in.has_target)
            return Nothing("healer: saving mana");
    }
    switch (in.cls)
    {
        case kWarrior: return Warrior(in);
        case kPaladin: return Paladin(in);
        case kHunter:  return Hunter(in);
        case kRogue:   return Rogue(in);
        case kPriest:  return Priest(in);
        case kShaman:  return Shaman(in);
        case kMage:    return Mage(in);
        case kDruid:   return Druid(in);
        default:       return Nothing("class has no lazy rotation");
    }
}

// Melee classes and forms start their swing with the press (the caller turns auto attack on).
inline bool WantsAutoAttack(Input const& in)
{
    // Never from stealth (a rogue's or a prowling cat's swing would break it before the opener); the opener itself starts the fight.
    if (in.stealthed)
        return false;
    switch (in.cls)
    {
        case kWarrior: case kPaladin: case kRogue: return true;
        case kShaman:  return ShamanMeleeBuild(in) || in.target_in_melee || in.level < 10;   // a caster in melee swings too
        // In caster form only a druid without Cat Form yet (levelling) swings at an enemy in reach, between Wraths.
        case kDruid:   return in.form == Form::Bear || in.form == Form::Cat
                           || (in.form == Form::None && in.target_in_melee && !Knows(in, Id::CatForm) && in.role != Role::Heal);
        case kHunter:  return in.target_in_melee || Knows(in, Id::StriderKick);   // melee Survival swings while closing in
        default:       return false;
    }
}

} // namespace LazyKey
