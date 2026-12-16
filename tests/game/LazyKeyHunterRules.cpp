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


#include "tc_catch2.h"

#include "../../src/modules/LazyKey/LazyKeyRules.h"

using namespace LazyKey;

namespace
{
void Drop(std::vector<uint32_t>& v, uint32_t id) { v.erase(std::remove(v.begin(), v.end(), id), v.end()); }

// A level 60 hunter of one talent build: the build markers given are known (the other markers not), every other spell known and
// ready, in combat with a target 30 yards off that is already marked, Auto Shot going, Aspect of the Hawk on, a pet out, full mana.
// The target is at 40 %: not a long fight, so Bestial Wrath and Rapid Fire stay out of the order tests.
Input HunterOf(std::initializer_list<uint32_t> markers, int beast, int marks, int surv)
{
    Input in;
    in.cls = kHunter;
    in.known = Spells(kHunter);
    in.ready = Spells(kHunter);
    for (uint32_t m : { Id::BestialWrath, Id::SniperShot, Id::LoneWolf, Id::StriderKick, Id::LaceratingStrikes })
        Drop(in.known, m);
    for (uint32_t m : markers)
        in.known.push_back(m);
    in.points = { beast, marks, surv };
    in.tree = beast + marks + surv == 0 ? 0 : beast >= marks && beast >= surv ? 1 : marks >= surv ? 2 : 3;
    in.in_combat = true;
    in.has_target = true;
    in.target_in_melee = false;
    in.target_in_range = true;
    in.target_distance = 30;
    in.target_on_me = false;
    in.target_attacking = true;
    in.target_hp_pct = 40;
    in.auto_shooting = true;
    in.has_pet = true;
    in.pet_hp_pct = 100;
    in.enemies_near_target = 1;
    in.on_self = { Id::AspectOfTheHawk };
    in.on_target = { Id::HuntersMark };
    return in;
}

Input BeastMastery() { return HunterOf({ Id::BestialWrath }, 31, 20, 0); }
Input Marksmanship() { return HunterOf({ Id::SniperShot }, 7, 39, 5); }
Input SurvivalMelee() { return HunterOf({ Id::StriderKick }, 16, 10, 25); }
Input SurvivalWeave() { return HunterOf({ Id::LaceratingStrikes }, 0, 20, 31); }
}

TEST_CASE("LazyKey hunter: every guide build's talents pick its list", "[LazyKey]")
{
    CHECK(HunterBuildOf(HunterOf({ Id::BestialWrath }, 31, 20, 0)) == HunterBuild::BeastMastery);          // BM PvE
    CHECK(HunterBuildOf(HunterOf({ Id::BestialWrath }, 31, 16, 4)) == HunterBuild::BeastMastery);          // BM PvP
    CHECK(HunterBuildOf(HunterOf({ Id::SniperShot }, 7, 39, 5)) == HunterBuild::Marksmanship);             // MM PvE
    CHECK(HunterBuildOf(HunterOf({ Id::SniperShot, Id::LoneWolf }, 0, 40, 11)) == HunterBuild::Marksmanship); // MM PvP
    CHECK(HunterBuildOf(HunterOf({ Id::StriderKick }, 16, 10, 25)) == HunterBuild::SurvivalMelee);         // SV melee
    CHECK(HunterBuildOf(HunterOf({ Id::StriderKick }, 22, 0, 29)) == HunterBuild::SurvivalMelee);          // SV PvP
    CHECK(HunterBuildOf(HunterOf({ Id::LaceratingStrikes }, 0, 20, 31)) == HunterBuild::SurvivalWeave);    // SV weaving
    // A hybrid with Bestial Wrath and Sniper Shot plays Beast Mastery; Lacerating Strikes outranks Strider Kick.
    CHECK(HunterBuildOf(HunterOf({ Id::BestialWrath, Id::SniperShot }, 31, 20, 0)) == HunterBuild::BeastMastery);
    CHECK(HunterBuildOf(HunterOf({ Id::StriderKick, Id::LaceratingStrikes }, 0, 20, 31)) == HunterBuild::SurvivalWeave);
    // Levelling, no marker yet: the deepest tree.
    CHECK(HunterBuildOf(HunterOf({}, 15, 0, 0)) == HunterBuild::BeastMastery);
    CHECK(HunterBuildOf(HunterOf({}, 0, 15, 0)) == HunterBuild::Marksmanship);
    CHECK(HunterBuildOf(HunterOf({}, 0, 0, 15)) == HunterBuild::SurvivalWeave);
    CHECK(HunterBuildOf(HunterOf({}, 0, 0, 0)) == HunterBuild::Marksmanship);
}

TEST_CASE("LazyKey hunter: Beast Mastery stings, sends hawks, Arcane Shot in their gaps, Aimed Shot last, then Intimidation", "[LazyKey]")
{
    Input in = BeastMastery();
    CHECK(Pick(in).spell == Id::SerpentSting);
    in.on_target.push_back(Id::SerpentSting);
    CHECK(Pick(in).spell == Id::SummonHawk);
    Drop(in.ready, Id::SummonHawk);
    CHECK(Pick(in).spell == Id::ArcaneShot);
    Drop(in.ready, Id::ArcaneShot);
    CHECK(Pick(in).spell == Id::AimedShot);
    in.moving = true;                                   // Aimed Shot is a cast
    CHECK(Pick(in).spell == Id::Intimidation);
    Drop(in.ready, Id::Intimidation);
    CHECK(Pick(in).spell == 0);
    CHECK(Pick(in).spell != Id::SniperShot);
}

TEST_CASE("LazyKey hunter: two hawks out or a dying target: Arcane Shot takes the shared cooldown (live test 2026-12-06)", "[LazyKey]")
{
    Input in = BeastMastery();
    in.on_target.push_back(Id::SerpentSting);
    in.hawks = 1;
    CHECK(Pick(in).spell == Id::SummonHawk);
    in.hawks = 2;
    CHECK(Pick(in).spell == Id::ArcaneShot);            // a third hawk would replace the oldest with seconds left
    in.hawks = 0;
    in.target_hp_pct = 7;
    CHECK(Pick(in).spell == Id::ArcaneShot);            // dying: no hawk
    in.target_boss = true;
    Drop(in.ready, Id::BestialWrath);
    Drop(in.ready, Id::RapidFire);
    in.on_target.push_back(Id::HuntersMark);
    CHECK(Pick(in).spell == Id::SummonHawk);           // a boss at 7 % still lasts
}

TEST_CASE("LazyKey hunter: Beast Mastery opens with Auto Shot and its cooldowns on a long fight, not on dying trash", "[LazyKey]")
{
    Input in = BeastMastery();
    in.auto_shooting = false;
    CHECK(Pick(in).spell == Id::AutoShot);
    in.auto_shooting = true;
    in.target_hp_pct = 100;
    in.target_boss = true;
    CHECK(Pick(in).spell == Id::BestialWrath);
    CHECK(OffGlobalCooldown(Id::BestialWrath));
    in.has_pet = false;                                 // no pet to enrage
    CHECK(Pick(in).spell == Id::RapidFire);
    CHECK(OffGlobalCooldown(Id::RapidFire));
    in.has_pet = true;
    in.target_boss = false;
    in.target_hp_pct = 40;
    CHECK(Pick(in).spell == Id::SerpentSting);
}

TEST_CASE("LazyKey hunter: Beast Mastery marks a fresh target, Multi-Shots a pack, sends a hawk in melee and in the dead zone", "[LazyKey]")
{
    Input in = BeastMastery();
    in.on_target.clear();
    in.target_hp_pct = 100;
    Drop(in.ready, Id::BestialWrath);
    Drop(in.ready, Id::RapidFire);
    CHECK(Pick(in).spell == Id::HuntersMark);
    in.on_target.push_back(Id::HuntersMark);
    in.enemies_near_target = 3;
    CHECK(Pick(in).spell == Id::MultiShot);
    in.enemies_near_target = 1;
    in.target_distance = 6;
    CHECK(Pick(in).spell == Id::SummonHawk);
    in.target_in_melee = true;
    CHECK(Pick(in).spell == Id::SummonHawk);
    Drop(in.ready, Id::SummonHawk);
    CHECK(Pick(in).spell == Id::RaptorStrike);
    in.usable.push_back(Id::MongooseBite);
    CHECK(Pick(in).spell == Id::MongooseBite);
}

TEST_CASE("LazyKey hunter: Marksmanship goes Serpent Sting, Arcane Shot, Aimed Shot, Sniper Shot, and never sends a hawk", "[LazyKey]")
{
    Input in = Marksmanship();
    CHECK(Pick(in).spell == Id::SerpentSting);
    in.on_target.push_back(Id::SerpentSting);
    CHECK(Pick(in).spell == Id::ArcaneShot);
    Drop(in.ready, Id::ArcaneShot);
    CHECK(Pick(in).spell == Id::AimedShot);
    Drop(in.ready, Id::AimedShot);
    CHECK(Pick(in).spell == Id::SniperShot);
    in.mana_pct = 35;                                   // Sniper Shot is mana-hungry
    CHECK(Pick(in).spell == 0);
    in.mana_pct = 100;
    in.target_distance = 6;                             // dead zone: nothing shoots, no hawk either
    CHECK(Pick(in).spell == 0);
    in.target_distance = 30;
    in.enemies_near_target = 4;
    CHECK(Pick(in).spell == Id::MultiShot);
}

TEST_CASE("LazyKey hunter: Rapid Fire whenever a fight lasts, Bestial Wrath only for Beast Mastery", "[LazyKey]")
{
    Input in = Marksmanship();
    in.target_hp_pct = 100;
    CHECK(Pick(in).spell == Id::RapidFire);
    in.known.push_back(Id::BestialWrath);               // a hybrid with Bestial Wrath plays Beast Mastery
    CHECK(Pick(in).spell == Id::BestialWrath);
}

TEST_CASE("LazyKey hunter: out of combat the press keeps the aspect, Trueshot Aura and the pet, unless Lone Wolf", "[LazyKey]")
{
    Input in = Marksmanship();
    in.in_combat = false;
    in.has_target = false;
    in.on_self.clear();
    CHECK(Pick(in).spell == Id::AspectOfTheHawk);
    in.on_self.push_back(Id::AspectOfTheHawk);
    CHECK(Pick(in).spell == Id::TrueshotAura);
    in.on_self.push_back(Id::TrueshotAura);
    in.has_pet = false;
    in.pet_hp_pct = 0;
    CHECK(Pick(in).spell == Id::CallPet);
    in.blocked.push_back(Id::CallPet);                  // the pet is dead
    CHECK(Pick(in).spell == Id::RevivePet);
    in.known.push_back(Id::LoneWolf);                   // the PvP build fights without a pet
    CHECK(Pick(in).spell == 0);
    Drop(in.known, Id::LoneWolf);
    in.blocked.clear();
    in.has_pet = true;
    in.pet_hp_pct = 50;
    CHECK(Pick(in).spell == Id::MendPet);
    in.pet_hp_pct = 100;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey hunter: melee Survival holds Raptor Strike, Mongoose Bite, Counterattack, Immolation Trap, Strider Kick, hawks", "[LazyKey]")
{
    Input in = SurvivalMelee();
    in.on_self = { Id::AspectOfTheBeast };
    in.target_in_melee = true;
    in.target_distance = 0;
    in.usable = { Id::MongooseBite, Id::Counterattack };
    CHECK(Pick(in).spell == Id::RaptorStrike);
    CHECK(OffGlobalCooldown(Id::RaptorStrike));
    Drop(in.ready, Id::RaptorStrike);
    CHECK(Pick(in).spell == Id::MongooseBite);
    in.usable = { Id::Counterattack };
    CHECK(Pick(in).spell == Id::Counterattack);
    in.usable.clear();
    CHECK(Pick(in).spell == Id::ImmolationTrap);
    Drop(in.ready, Id::ImmolationTrap);
    CHECK(Pick(in).spell == Id::StriderKick);
    Drop(in.ready, Id::StriderKick);
    CHECK(Pick(in).spell == Id::SummonHawk);
    Drop(in.ready, Id::SummonHawk);
    CHECK(Pick(in).spell == 0);                         // never Wing Clip or Aimed Shot
}

TEST_CASE("LazyKey hunter: melee Survival stings at range and waits for the player to close in; its aspect is the Beast", "[LazyKey]")
{
    Input in = SurvivalMelee();
    in.on_self = { Id::AspectOfTheBeast };
    in.on_self.push_back(Id::StriderKick);              // the run-out under Strider Kick's buff
    CHECK(Pick(in).spell == Id::SerpentSting);
    in.on_target.push_back(Id::SerpentSting);
    CHECK(Pick(in).spell == Id::SummonHawk);
    Drop(in.ready, Id::SummonHawk);
    CHECK(Pick(in).spell == 0);                         // no Arcane / Aimed Shot rotation at range

    Input ooc = SurvivalMelee();
    ooc.in_combat = false;
    ooc.on_self = { Id::AspectOfTheHawk, Id::TrueshotAura };
    CHECK(Pick(ooc).spell == Id::AspectOfTheBeast);     // Deadly Aspects: melee swings proc haste under the Beast
    Drop(ooc.known, Id::DeadlyAspects);
    CHECK(Pick(ooc).spell == Id::AspectOfTheMonkey);
    ooc.in_combat = true;                               // no aspect dance in a fight
    CHECK(Pick(ooc).spell != Id::AspectOfTheMonkey);
}

TEST_CASE("LazyKey hunter: weaving Survival plays the side the player stands on", "[LazyKey]")
{
    Input in = SurvivalWeave();
    CHECK(Pick(in).spell == Id::AimedShot);
    Drop(in.ready, Id::AimedShot);
    Drop(in.ready, Id::MultiShot);                      // shared cooldown
    CHECK(Pick(in).spell == Id::SerpentSting);
    in.on_target.push_back(Id::SerpentSting);
    CHECK(Pick(in).spell == Id::ArcaneShot);
    Drop(in.ready, Id::ArcaneShot);
    CHECK(Pick(in).spell == 0);                         // let Auto Shot finish, run in
    in.ready.push_back(Id::MultiShot);
    in.moving = true;
    CHECK(Pick(in).spell == Id::MultiShot);             // max weaving filler
    CHECK(Pick(in).spell != Id::SummonHawk);

    in.target_in_melee = true;
    in.target_distance = 0;
    in.usable.push_back(Id::MongooseBite);
    CHECK(Pick(in).spell == Id::RaptorStrike);
    Drop(in.ready, Id::RaptorStrike);
    CHECK(Pick(in).spell == Id::MongooseBite);
    in.usable.clear();
    CHECK(Pick(in).spell == Id::ImmolationTrap);
    Drop(in.ready, Id::ImmolationTrap);
    CHECK(Pick(in).spell == Id::WingClip);              // a filler even when the target hits someone else
    in.on_target.push_back(Id::WingClip);
    CHECK(Pick(in).spell == 0);
    in.target_in_melee = false;
    in.target_distance = 6;
    CHECK(Pick(in).spell == 0);                         // dead zone
}

TEST_CASE("LazyKey hunter: levelling hunters play their tree's list before its key talent", "[LazyKey]")
{
    // Beast Mastery tree before Bestial Wrath and Summon Hawk.
    Input in = HunterOf({}, 20, 0, 0);
    Drop(in.known, Id::SummonHawk);
    in.on_target.push_back(Id::SerpentSting);
    CHECK(Pick(in).spell == Id::ArcaneShot);
    Drop(in.ready, Id::ArcaneShot);
    CHECK(Pick(in).spell == Id::AimedShot);
    // Survival tree before Strider Kick or Lacerating Strikes: the weaving list (Aimed Shot first, no Sniper Shot).
    Input sv = HunterOf({}, 0, 5, 20);
    CHECK(HunterBuildOf(sv) == HunterBuild::SurvivalWeave);
    CHECK(Pick(sv).spell == Id::AimedShot);
}
