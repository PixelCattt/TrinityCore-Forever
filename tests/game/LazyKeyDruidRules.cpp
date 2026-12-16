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
using namespace LazyKey::Id;

namespace
{
// A level 60 druid of one Wowhead Forever build: the baseline spells plus that build's talents, all ready; in combat with a fresh trash
// target in melee and in range, full mana and energy, no combo points, nobody hurt.
Input DruidWith(std::initializer_list<uint32_t> talents, std::array<int, 3> points, Form form, Role role = Role::Dps)
{
    Input in;
    in.cls = kDruid;
    in.role = role;
    in.form = form;
    in.known = { Wrath, Moonfire, Rejuvenation, HealingTouch, Regrowth, MarkOfTheWild, Thorns, BearForm, DireBearForm, CatForm, Maul, Swipe,
                 DemoralizingRoar, Claw, Rake, Rip, FerociousBite, Shred, FaerieFire, FaerieFireFeral, Starfire, Enrage, Growl, Bash,
                 FrenziedRegeneration, Innervate };
    in.known.insert(in.known.end(), talents.begin(), talents.end());
    in.ready = in.known;
    in.points = points;
    in.tree = int(std::max_element(points.begin(), points.end()) - points.begin()) + 1;
    in.in_combat = true;
    in.has_target = true;
    in.target_in_melee = true;
    in.target_in_range = true;
    in.target_on_me = true;
    in.target_attacking = true;
    in.has_healee = true;
    in.healee_is_self = true;
    return in;
}

// Feral: pure cat 9/32/10 (Shredding Attacks), open world 9/33/9, hybrid tank 9/32/10, PvP 0/35/16 (Swiftmend): one cat list.
Input Feral(Form form = Form::Cat) { return DruidWith({ ShiftingPower, LeaderOfThePack, FeralFerocity }, { 9, 32, 10 }, form); }
// Balance: PvE 31/0/13 and its variants, PvP 33/0/18: one Wrath / Starfire list.
Input Balance(Form form = Form::Moonkin) { return DruidWith({ MoonkinForm, Eclipse, InsectSwarm, NaturesGrace, Moonglow }, { 31, 0, 13 }, form); }

void Drop(std::vector<uint32_t>& v, uint32_t id) { v.erase(std::remove(v.begin(), v.end(), id), v.end()); }
void SelfStacks(Input& in, uint32_t id, int stacks) { in.on_self.push_back(id); in.self_auras.push_back({ id, stacks, 10000 }); }
void TargetFor(Input& in, uint32_t id, int ms) { in.on_target.push_back(id); in.target_auras.push_back({ id, 1, ms }); }
}

TEST_CASE("LazyKey druid: each Wowhead Forever build is told by its talents, not only the deepest tree", "[LazyKey]")
{
    CHECK(DruidBuildOf(Feral()) == DruidBuild::Feral);
    CHECK(DruidBuildOf(DruidWith({ ShiftingPower, LeaderOfThePack, FeralFerocity, Swiftmend }, { 0, 35, 16 }, Form::Cat)) == DruidBuild::Feral);
    CHECK(DruidBuildOf(Balance()) == DruidBuild::Balance);
    CHECK(DruidBuildOf(DruidWith({ MoonkinForm, Eclipse, InsectSwarm, NaturesGrace, Moonglow, Swiftmend }, { 33, 0, 18 }, Form::None)) == DruidBuild::Balance);
    // A levelling Balance druid the server reads as Feral (no points counted yet): its Insect Swarm says Balance.
    Input lev = DruidWith({ InsectSwarm }, { 0, 0, 0 }, Form::None);
    lev.tree = 2;
    CHECK(DruidBuildOf(lev) == DruidBuild::Balance);
    // No marker yet: the tree.
    CHECK(DruidBuildOf(DruidWith({}, { 5, 0, 0 }, Form::None)) == DruidBuild::Balance);
    CHECK(DruidBuildOf(DruidWith({}, { 0, 5, 0 }, Form::None)) == DruidBuild::Feral);
    CHECK(DruidBuildOf(DruidWith({ Swiftmend }, { 0, 0, 31 }, Form::None)) == DruidBuild::Restoration);
}

TEST_CASE("LazyKey druid: a feral buffs in caster form out of combat, then takes Cat Form; Bear Form or tank means the bear", "[LazyKey]")
{
    Input in = Feral(Form::None);
    in.in_combat = false;
    CHECK(Pick(in).spell == MarkOfTheWild);
    in.on_self.push_back(MarkOfTheWild);
    CHECK(Pick(in).spell == Thorns);
    in.on_self.push_back(Thorns);
    CHECK(Pick(in).spell == CatForm);
    in = Feral(Form::None);
    CHECK(Pick(in).spell == CatForm);                  // in combat: straight to Cat Form
    in.role = Role::Tank;
    CHECK(Pick(in).spell == DireBearForm);
    in = Feral(Form::Bear);
    in.role = Role::Tank;
    in.rage = 50;
    CHECK(Pick(in).spell == DemoralizingRoar);         // the bear tank list, unchanged
}

TEST_CASE("LazyKey druid: cat priority: Rake, Rip at 5, Clearcasting Shred, Shifting Power, pool, Shred or Claw", "[LazyKey]")
{
    Input in = Feral();
    in.target_behind = true;
    CHECK(Pick(in).spell == Rake);
    TargetFor(in, Rake, 9000);
    CHECK(Pick(in).spell == Shred);                    // full energy: Shifting Power would waste energy
    in.combo = 5;
    CHECK(Pick(in).spell == Rip);
    TargetFor(in, Rip, 12000);
    in.energy = 50;
    CHECK(Pick(in).spell == ShiftingPower);
    Drop(in.ready, ShiftingPower);
    CHECK(Pick(in).spell == 0);                        // 5 points, Rip up: pool
    in.energy = 95;
    CHECK(Pick(in).spell == Shred);                    // about to cap: spend
    SelfStacks(in, DruidClearcasting, 1);
    in.combo = 2;
    in.energy = 10;
    CHECK(Pick(in).spell == Shred);                    // Clearcasting: a free Shred
    in.target_behind = false;
    CHECK(Pick(in).spell == Claw);                     // in front: Claw
}

TEST_CASE("LazyKey druid: cat Ferocious Bite only on a dying target or a short fight; Rake and Rip only on a target that lasts", "[LazyKey]")
{
    Input in = Feral();
    in.target_hp_pct = 12;
    in.combo = 4;
    CHECK(Pick(in).spell == FerociousBite);            // dies within seconds
    in.combo = 2;
    CHECK(Pick(in).spell == Claw);                     // no Rake on a dying trash mob
    in.target_hp_pct = 25;
    in.combo = 5;
    CHECK(Pick(in).spell == FerociousBite);            // 5 points on a short fight: no Rip
    in.combo = 2;
    in.target_elite = true;
    CHECK(Pick(in).spell != Rake);                     // an elite at 25 %: no new Rake (live test 2026-12-06)
    in = Feral();
    in.target_boss = true;
    in.target_hp_pct = 25;
    TargetFor(in, Rake, 9000);
    in.combo = 5;
    CHECK(Pick(in).spell == Rip);                      // a boss at 25 % still lasts
}

TEST_CASE("LazyKey druid: a levelling feral without Cat Form casts, without Ferocious Bite rips", "[LazyKey]")
{
    Input in = DruidWith({ FeralFerocity }, { 0, 5, 0 }, Form::None);
    Drop(in.known, CatForm);
    CHECK(Pick(in).spell == Moonfire);
    TargetFor(in, Moonfire, 9000);
    CHECK(Pick(in).spell == Wrath);
    in = Feral();
    Drop(in.known, FerociousBite);
    TargetFor(in, Rake, 9000);
    TargetFor(in, Rip, 9000);
    in.target_hp_pct = 20;
    in.combo = 5;
    in.on_target.pop_back();
    in.target_auras.pop_back();
    CHECK(Pick(in).spell == Rip);
}

TEST_CASE("LazyKey druid: a cat never casts the Balance spells, a Balance druid never takes Cat Form", "[LazyKey]")
{
    Input cat = Feral();
    cat.target_in_melee = false;
    CHECK(Pick(cat).spell == 0);                       // out of reach: no Wrath from Cat Form
    Input moon = Balance(Form::None);
    moon.tree = 2;                                     // even when the server's spec says Feral
    CHECK(Pick(moon).spell == MoonkinForm);
    moon.role = Role::Heal;                            // a healer fighting: no Moonkin Form (it stops heals), no Cat Form
    CHECK(Pick(moon).spell != MoonkinForm);
    CHECK(Pick(moon).spell != CatForm);
    Input lev = DruidWith({ InsectSwarm }, { 0, 0, 0 }, Form::None);
    lev.tree = 2;
    CHECK(Pick(lev).spell == InsectSwarm);
}

TEST_CASE("LazyKey druid: Balance buffs, then Moonkin Form; Faerie Fire once, Insect Swarm, Moonfire, Eclipse Starfire, Wrath", "[LazyKey]")
{
    Input in = Balance(Form::None);
    in.in_combat = false;
    in.has_target = false;
    CHECK(Pick(in).spell == MarkOfTheWild);
    in.on_self.push_back(MarkOfTheWild);
    in.on_self.push_back(Thorns);
    CHECK(Pick(in).spell == MoonkinForm);

    in = Balance();
    in.target_boss = true;
    CHECK(Pick(in).spell == FaerieFire);
    in.target_auras_any.push_back({ FaerieFire, 1, 30000 });   // another druid's
    CHECK(Pick(in).spell == InsectSwarm);
    TargetFor(in, InsectSwarm, 12000);
    CHECK(Pick(in).spell == Moonfire);
    TargetFor(in, Moonfire, 12000);
    CHECK(Pick(in).spell == Wrath);                    // no Eclipse charges: Wrath banks them
    SelfStacks(in, EclipseCharges, 2);
    CHECK(Pick(in).spell == Starfire);
    in.on_self.clear();
    in.self_auras.clear();
    SelfStacks(in, DruidClearcasting, 1);
    CHECK(Pick(in).spell == Starfire);                 // Clearcasting pays for the Starfire
}

TEST_CASE("LazyKey druid: Balance mana: Moonfire dropped first, Innervate at 10 %; trash gets no dots", "[LazyKey]")
{
    Input in = Balance();
    TargetFor(in, InsectSwarm, 12000);
    in.mana_pct = 25;
    CHECK(Pick(in).spell == Wrath);                    // no Moonfire when mana is tight
    in.mana_pct = 8;
    CHECK(Pick(in).spell == Innervate);
    in = Balance();
    in.target_hp_pct = 20;
    CHECK(Pick(in).spell == Wrath);                    // dying trash: no dots
}

TEST_CASE("LazyKey druid: levelling Balance without Eclipse nukes Starfire at good mana, Wrath when low", "[LazyKey]")
{
    Input in = DruidWith({ InsectSwarm, NaturesGrace }, { 20, 0, 0 }, Form::None);
    TargetFor(in, InsectSwarm, 12000);
    TargetFor(in, Moonfire, 12000);
    CHECK(Pick(in).spell == Starfire);
    in.mana_pct = 35;
    CHECK(Pick(in).spell == Wrath);
}
