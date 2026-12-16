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
void DropAll(std::vector<uint32_t>& v, std::initializer_list<uint32_t> ids) { for (uint32_t id : ids) Drop(v, id); }

// A level 60 warrior with every spell of its rules known and ready (no reactive condition met), in combat with a fresh normal target
// in melee that attacks someone else (a tank holds it), 50 rage, Battle Shout up and Rend on the target.
Input Fresh()
{
    Input in;
    in.cls = kWarrior;
    in.known = Spells(kWarrior);
    in.ready = Spells(kWarrior);
    in.in_combat = true;
    in.has_target = true;
    in.target_in_melee = true;
    in.target_in_range = true;
    in.target_attacking = true;
    in.rage = 50;
    in.enemies_near_target = 1;
    in.creature_type = kHumanoid;
    in.on_self = { Id::BattleShout };
    in.on_target = { Id::Rend };
    return in;
}

std::initializer_list<uint32_t> const kFuryMarkers = { Id::Bloodthirst, Id::DeathWish, Id::Flurry, Id::RecklessSwings, Id::ImprovedWhirlwind,
                                                       Id::DualWieldSpecialization, Id::GoreDrinker };
std::initializer_list<uint32_t> const kArmsMarkers = { Id::MortalStrike, Id::SweepingStrikes, Id::SpearingStrike, Id::Weaponmaster,
                                                       Id::Bloodthrill, Id::ImprovedSlam, Id::ImprovedHamstring };

Input ArmsRaid() { Input in = Fresh(); DropAll(in.known, kFuryMarkers); Drop(in.known, Id::ImprovedHamstring); in.form = Form::Battle; in.points = { 32, 17, 2 }; in.tree = 1; return in; }
Input ArmsLeveling()
{
    Input in = Fresh();
    DropAll(in.known, kFuryMarkers);
    DropAll(in.known, { Id::ImprovedHamstring, Id::ImprovedHeroicStrike, Id::SpearingStrike });
    in.form = Form::Battle;
    in.points = { 35, 16, 0 };
    in.tree = 1;
    return in;
}
Input Fury() { Input in = Fresh(); DropAll(in.known, kArmsMarkers); Drop(in.known, Id::GoreDrinker); in.form = Form::Berserker; in.points = { 17, 34, 0 }; in.tree = 2; return in; }

// The talents a guide build takes (from Wowhead Forever's talent grids), with the class's baseline spells.
Input WithTalents(std::initializer_list<uint32_t> talents, std::array<int, 3> points, int tree)
{
    Input in = Fresh();
    in.known = { Id::HeroicStrike, Id::Rend, Id::Charge, Id::ThunderClap, Id::Overpower, Id::SunderArmor, Id::Execute, Id::Whirlwind,
                 Id::Cleave, Id::DemoralizingShout, Id::BattleShout, Id::Bloodrage, Id::BattleStance, Id::DefensiveStance,
                 Id::BerserkerStance, Id::Slam, Id::Hamstring, Id::Intercept, Id::Recklessness, Id::Pummel, Id::Taunt };
    in.known.insert(in.known.end(), talents);
    in.points = points;
    in.tree = tree;
    return in;
}
}

TEST_CASE("LazyKey warrior: each Wowhead Forever build is chosen by its own talents, hybrids included", "[LazyKey][LazyKeyWarrior]")
{
    using namespace Id;
    // Arms PvE 32/17/2: Mortal Strike, Weaponmaster, Sweeping Strikes, Spearing Strike, Bloodthrill, Improved Slam, Improved Heroic Strike.
    CHECK(WarriorBuildOf(WithTalents({ MortalStrike, Weaponmaster, SweepingStrikes, SpearingStrike, ImprovedHeroicStrike, Bloodthrill, ImprovedSlam }, { 32, 17, 2 }, 1))
          == WarriorBuild::ArmsRaid);
    // Arms PvP 35/16/0: Improved Hamstring instead of Improved Heroic Strike: no list of its own, the levelling one (same points).
    CHECK(WarriorBuildOf(WithTalents({ MortalStrike, ImprovedHamstring, Weaponmaster, SweepingStrikes, SpearingStrike, Bloodthrill, ImprovedSlam }, { 35, 16, 0 }, 1))
          == WarriorBuild::ArmsLeveling);
    // Arms Leveling 35/16/0: neither, no Spearing Strike.
    CHECK(WarriorBuildOf(WithTalents({ MortalStrike, Weaponmaster, SweepingStrikes, Bloodthrill, ImprovedSlam }, { 35, 16, 0 }, 1)) == WarriorBuild::ArmsLeveling);
    // Fury raid 17/34/0: 17 points in Arms (Improved Heroic Strike among them) do not make it Arms.
    CHECK(WarriorBuildOf(WithTalents({ ImprovedHeroicStrike, DeathWish, Flurry, Bloodthirst, DualWieldSpecialization, ImprovedWhirlwind, RecklessSwings }, { 17, 34, 0 }, 2))
          == WarriorBuild::Fury);
    // 2H Fury 20/31/0: Two-Handed Weapon Specialization (also an Arms talent) and no Dual Wield Specialization: the same Fury list.
    CHECK(WarriorBuildOf(WithTalents({ TwoHandedWeaponSpecialization, ImprovedHeroicStrike, DeathWish, Flurry, Bloodthirst, ImprovedWhirlwind, RecklessSwings }, { 20, 31, 0 }, 2))
          == WarriorBuild::Fury);
    // Fury PvP 17/34/0: Gore Drinker: no list of its own, the Fury one.
    CHECK(WarriorBuildOf(WithTalents({ DeathWish, Flurry, Bloodthirst, ImprovedWhirlwind, GoreDrinker, RecklessSwings }, { 17, 34, 0 }, 2)) == WarriorBuild::Fury);
    // Levelling toward Fury with only Arms-tree points so far (the raid build's order starts in Arms): no marker yet, tree decides.
    CHECK(WarriorBuildOf(WithTalents({ ImprovedHeroicStrike }, { 13, 0, 0 }, 1)) == WarriorBuild::ArmsRaid);
    CHECK(WarriorBuildOf(WithTalents({}, { 0, 10, 0 }, 2)) == WarriorBuild::Fury);
    // A hybrid the guides don't list (Sweeping Strikes and Death Wish): the tree with the most points.
    CHECK(WarriorBuildOf(WithTalents({ SweepingStrikes, DeathWish }, { 21, 30, 0 }, 2)) == WarriorBuild::Fury);
    CHECK(WarriorBuildOf(WithTalents({ SweepingStrikes, DeathWish }, { 30, 21, 0 }, 1)) == WarriorBuild::ArmsLeveling);
    // No talents at all.
    CHECK(WarriorBuildOf(WithTalents({}, { 0, 0, 0 }, 0)) == WarriorBuild::ArmsLeveling);
}

TEST_CASE("LazyKey warrior: Arms raid keeps Rend, then Mortal Strike, Overpower, Execute, Spearing Strike, Slam, Sunder, Heroic Strike", "[LazyKey][LazyKeyWarrior]")
{
    Input in = ArmsRaid();
    in.target_elite = true;
    in.usable = { Id::Overpower };
    in.on_self.clear();
    CHECK(Pick(in).spell == Id::BattleShout);
    in.on_self = { Id::BattleShout };
    in.on_target.clear();
    CHECK(Pick(in).spell == Id::Rend);
    in.on_target = { Id::Rend };
    CHECK(Pick(in).spell == Id::MortalStrike);
    Drop(in.ready, Id::MortalStrike);
    in.cd_left = { { Id::MortalStrike, 4000 } };
    CHECK(Pick(in).spell == Id::Overpower);
    in.usable.clear();
    CHECK(Pick(in).spell == Id::Slam);                        // a humanoid: Slam before Spearing Strike
    in.creature_type = kDragonkin;
    CHECK(Pick(in).spell == Id::SpearingStrike);              // its bonus target: before Slam
    in.creature_type = kHumanoid;
    Drop(in.ready, Id::Slam);
    CHECK(Pick(in).spell == Id::SpearingStrike);
    Drop(in.ready, Id::SpearingStrike);
    CHECK(Pick(in).spell == Id::SunderArmor);                 // an elite: five Sunders
    in.target_auras_any = { { Id::SunderArmor, 5, 20000 } };
    CHECK(Pick(in).spell == Id::HeroicStrike);                // above 40 rage
    in.rage = 40;
    CHECK(Pick(in).spell == 0);
    CHECK(OffGlobalCooldown(Id::HeroicStrike));
}

TEST_CASE("LazyKey warrior: Arms raid executes after its strikes, never Slams or Heroic Strikes in the execute range", "[LazyKey][LazyKeyWarrior]")
{
    Input in = ArmsRaid();
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::MortalStrike);                // "weave Execute in, but continue the cycle"
    Drop(in.ready, Id::MortalStrike);
    CHECK(Pick(in).spell == Id::Execute);
    Drop(in.ready, Id::Execute);
    Drop(in.ready, Id::SpearingStrike);
    in.rage = 90;
    CHECK(Pick(in).spell == 0);                               // no Slam, no Heroic Strike: Execute eats the rage
}

TEST_CASE("LazyKey warrior: Bloodthrill's proc lets Arms Overpower without a dodge", "[LazyKey][LazyKeyWarrior]")
{
    Input in = ArmsRaid();
    Drop(in.ready, Id::MortalStrike);
    in.cd_left = { { Id::MortalStrike, 4000 } };
    CHECK(Pick(in).spell == Id::Slam);
    in.on_self.push_back(Id::OverpowerProc);
    CHECK(Pick(in).spell == Id::Overpower);
}

TEST_CASE("LazyKey warrior: Arms keeps 30 rage for Mortal Strike coming off cooldown", "[LazyKey][LazyKeyWarrior]")
{
    Input in = ArmsRaid();
    Drop(in.ready, Id::MortalStrike);
    in.rage = 30;
    in.cd_left = { { Id::MortalStrike, 1000 } };
    CHECK(Pick(in).spell == 0);                               // Slam would starve Mortal Strike
    in.rage = 45;
    CHECK(Pick(in).spell == Id::Slam);
    in.rage = 20;
    in.cd_left = { { Id::MortalStrike, 5000 } };
    CHECK(Pick(in).spell == Id::Slam);
}

TEST_CASE("LazyKey warrior: Arms with two or more by the target: Sweeping Strikes pooled for, Cleave only while it is far off", "[LazyKey][LazyKeyWarrior]")
{
    Input in = ArmsRaid();
    in.enemies_near_target = 2;
    in.attackers_close = 0;                                   // behind a tank: nothing attacks the player
    in.rage = 40;
    CHECK(Pick(in).spell == Id::MortalStrike);                // 40 is not enough for both: Mortal Strike first
    in.rage = 60;
    CHECK(Pick(in).spell == Id::SweepingStrikes);
    CHECK(OffGlobalCooldown(Id::SweepingStrikes));
    Drop(in.ready, Id::SweepingStrikes);
    Drop(in.ready, Id::MortalStrike);
    in.cd_left = { { Id::SweepingStrikes, 3000 }, { Id::MortalStrike, 4000 } };
    in.rage = 50;
    CHECK(Pick(in).spell != Id::Cleave);                      // sweep back in 3 s: no Cleave
    CHECK(Pick(in).spell != Id::Whirlwind);                   // Battle Stance: Whirlwind is a Berserker strike (refused live 2026-12-06)
    in.form = Form::Berserker;
    CHECK(Pick(in).spell == Id::Whirlwind);
    in.form = Form::Battle;
    in.cd_left = { { Id::SweepingStrikes, 20000 }, { Id::MortalStrike, 4000 } };
    CHECK(Pick(in).spell == Id::Cleave);
    in.enemies_near_target = 1;
    CHECK(Pick(in).spell == Id::Slam);                        // single target: no Cleave, no Whirlwind
}

TEST_CASE("LazyKey warrior: Arms saves Recklessness for a boss's execute range or a sweep", "[LazyKey][LazyKeyWarrior]")
{
    Input in = ArmsRaid();
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::MortalStrike);                // trash: no Recklessness
    in.target_boss = true;
    CHECK(Pick(in).spell == Id::Recklessness);
    in.target_hp_pct = 60;
    CHECK(Pick(in).spell == Id::MortalStrike);
    in.enemies_near_target = 3;
    in.on_self.push_back(Id::SweepingStrikes);
    CHECK(Pick(in).spell == Id::Recklessness);
}

TEST_CASE("LazyKey warrior: Arms puts Thunder Clap and Demoralizing Shout on a boss only when nobody has", "[LazyKey][LazyKeyWarrior]")
{
    Input in = ArmsRaid();
    in.target_boss = true;
    in.rage = 40;
    in.target_auras_any = { { Id::SunderArmor, 5, 20000 } };
    for (uint32_t id : { Id::MortalStrike, Id::Slam, Id::SpearingStrike, Id::Recklessness })
        Drop(in.ready, id);
    in.cd_left = { { Id::MortalStrike, 4000 } };
    CHECK(Pick(in).spell == Id::ThunderClap);
    in.target_auras_any.push_back({ Id::ThunderClap, 1, 8000 });
    CHECK(Pick(in).spell == Id::DemoralizingShout);
    in.target_auras_any.push_back({ Id::DemoralizingShout, 1, 30000 });
    CHECK(Pick(in).spell == 0);
    in.target_boss = false;
    in.target_auras_any = { { Id::SunderArmor, 5, 20000 } };
    CHECK(Pick(in).spell == 0);                               // trash: neither
}

TEST_CASE("LazyKey warrior: Arms levelling skips Bloodrage and keeps Heroic Strike for the rage cap", "[LazyKey][LazyKeyWarrior]")
{
    Input in = ArmsLeveling();
    in.rage = 5;
    CHECK(Pick(in).spell == 0);                               // no Bloodrage
    in.rage = 50;
    in.on_target.clear();
    in.target_hp_pct = 35;
    CHECK(Pick(in).spell == Id::MortalStrike);                // a dying mob gets no Rend
    Drop(in.ready, Id::MortalStrike);
    Drop(in.ready, Id::Slam);
    in.cd_left = { { Id::MortalStrike, 4000 } };
    CHECK(Pick(in).spell == 0);
    in.rage = 85;
    CHECK(Pick(in).spell == Id::HeroicStrike);
}

TEST_CASE("LazyKey warrior: a levelling Arms warrior before Mortal Strike still plays Arms: Rend, Overpower, Slam", "[LazyKey][LazyKeyWarrior]")
{
    Input in = WithTalents({}, { 15, 0, 0 }, 1);
    in.known = { Id::HeroicStrike, Id::Rend, Id::Overpower, Id::Execute, Id::BattleShout, Id::Charge, Id::Slam, Id::BattleStance };
    in.form = Form::Battle;
    in.on_target.clear();
    in.usable = { Id::Overpower };
    CHECK(Pick(in).spell == Id::Rend);
    in.on_target = { Id::Rend };
    CHECK(Pick(in).spell == Id::Overpower);
    in.usable.clear();
    CHECK(Pick(in).spell == Id::Slam);
    in.form = Form::Berserker;
    in.rage = 20;
    CHECK(Pick(in).spell == Id::BattleStance);                // Arms lives in Battle Stance (swapped with little rage to lose)
}

TEST_CASE("LazyKey warrior: Fury goes into Berserker Stance once fighting, Charges from Battle Stance, Intercepts from Berserker", "[LazyKey][LazyKeyWarrior]")
{
    Input in = Fury();
    in.form = Form::Battle;
    in.in_combat = false;
    in.target_in_melee = false;
    in.rage = 0;
    CHECK(Pick(in).spell == Id::Charge);
    CHECK(OffGlobalCooldown(Id::Charge));
    in.in_combat = true;
    in.target_in_melee = true;
    in.rage = 20;
    CHECK(Pick(in).spell == Id::BerserkerStance);
    in.rage = 50;
    CHECK(Pick(in).spell != Id::BerserkerStance);             // rage to lose: spend it first
    in.form = Form::Berserker;
    in.in_combat = false;
    in.target_in_melee = false;
    in.rage = 15;
    CHECK(Pick(in).spell == Id::Intercept);
}

TEST_CASE("LazyKey warrior: Fury single target: Execute, Whirlwind, Bloodthirst, Reckless Swings, Heroic Strike above 65, Hamstring above 85", "[LazyKey][LazyKeyWarrior]")
{
    Input in = Fury();
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::Execute);
    in.target_hp_pct = 80;
    CHECK(Pick(in).spell == Id::Whirlwind);
    Drop(in.ready, Id::Whirlwind);
    CHECK(Pick(in).spell == Id::Bloodthirst);
    Drop(in.ready, Id::Bloodthirst);
    in.rage = 20;
    CHECK(Pick(in).spell == Id::RecklessSwings);
    Drop(in.ready, Id::RecklessSwings);
    in.usable = { Id::Overpower };
    CHECK(Pick(in).spell == 0);                               // Overpower needs Battle Stance: no stance dance
    in.rage = 65;
    CHECK(Pick(in).spell == 0);
    in.rage = 70;
    CHECK(Pick(in).spell == Id::HeroicStrike);
    Drop(in.ready, Id::HeroicStrike);
    in.rage = 90;
    CHECK(Pick(in).spell == Id::Hamstring);
}

TEST_CASE("LazyKey warrior: Fury Overpowers below 40 rage only while still in Battle Stance", "[LazyKey][LazyKeyWarrior]")
{
    Input in = Fury();
    in.form = Form::Battle;
    Drop(in.known, Id::BerserkerStance);                      // not learned yet
    Drop(in.ready, Id::Whirlwind);
    Drop(in.ready, Id::Bloodthirst);
    Drop(in.ready, Id::RecklessSwings);
    in.usable = { Id::Overpower };
    in.rage = 35;
    CHECK(Pick(in).spell == Id::Overpower);
    in.rage = 45;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey warrior: Fury with two or more by the target Whirlwinds first and Cleaves above 60", "[LazyKey][LazyKeyWarrior]")
{
    Input in = Fury();
    in.enemies_near_target = 3;
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::Whirlwind);
    Drop(in.ready, Id::Whirlwind);
    CHECK(Pick(in).spell == Id::Execute);
    in.target_hp_pct = 80;
    Drop(in.ready, Id::Bloodthirst);
    in.rage = 70;
    CHECK(Pick(in).spell == Id::Cleave);                      // instead of Heroic Strike
    Drop(in.ready, Id::Cleave);
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey warrior: Fury spends Death Wish and Recklessness on a boss's execute or cleave phase, not on trash", "[LazyKey][LazyKeyWarrior]")
{
    Input in = Fury();
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::Execute);                     // trash
    in.target_boss = true;
    in.target_hp_pct = 60;
    CHECK(Pick(in).spell == Id::Whirlwind);                   // boss, not yet
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::DeathWish);
    in.on_self.push_back(Id::DeathWish);
    Drop(in.ready, Id::DeathWish);
    CHECK(Pick(in).spell == Id::Recklessness);
    Drop(in.ready, Id::Recklessness);
    CHECK(Pick(in).spell == Id::Execute);
}

TEST_CASE("LazyKey warrior: Fury keeps Sunder Armor only when the party already sunders", "[LazyKey][LazyKeyWarrior]")
{
    Input in = Fury();
    in.target_boss = true;
    in.target_hp_pct = 60;
    CHECK(Pick(in).spell == Id::Whirlwind);
    in.target_auras_any = { { Id::SunderArmor, 3, 20000 } };
    CHECK(Pick(in).spell == Id::SunderArmor);
    in.target_auras_any = { { Id::SunderArmor, 5, 20000 } };
    CHECK(Pick(in).spell == Id::Whirlwind);
    in.target_auras_any = { { Id::SunderArmor, 5, 3000 } };
    CHECK(Pick(in).spell == Id::SunderArmor);                 // about to fall off
}

TEST_CASE("LazyKey warrior: levelling Fury before Bloodthirst and Berserker Stance keeps Rend and spends on Heroic Strike", "[LazyKey][LazyKeyWarrior]")
{
    Input in = WithTalents({}, { 0, 14, 0 }, 2);
    in.known = { Id::HeroicStrike, Id::Rend, Id::Overpower, Id::Execute, Id::BattleShout, Id::Charge, Id::BattleStance };
    in.form = Form::Battle;
    in.on_target.clear();
    in.rage = 20;
    CHECK(Pick(in).spell == Id::Rend);
    in.on_target = { Id::Rend };
    CHECK(Pick(in).spell == Id::HeroicStrike);
}

TEST_CASE("LazyKey warrior: no build casts another build's signature strike", "[LazyKey][LazyKeyWarrior]")
{
    Input in = Fresh();                                       // everything known and ready, every condition met
    in.form = Form::Battle;
    in.usable = Spells(kWarrior);
    in.on_target.clear();
    in.on_self.clear();
    for (int rage : { 10, 30, 50, 90 })
        for (int hp : { 80, 15 })
            for (int near : { 1, 3 })
            {
                in.rage = rage;
                in.target_hp_pct = hp;
                in.enemies_near_target = near;
                for (uint32_t s : { ArmsRaidDps(in).spell, ArmsLevelingDps(in).spell })
                    CHECK((s != Id::Bloodthirst && s != Id::DeathWish && s != Id::RecklessSwings));
                for (uint32_t s : { FuryDps(in).spell })
                    CHECK((s != Id::MortalStrike && s != Id::Slam && s != Id::SweepingStrikes && s != Id::SpearingStrike));
            }
}

TEST_CASE("LazyKey warrior: no target: Battle Shout, in or out of combat; the tank path is unchanged", "[LazyKey][LazyKeyWarrior]")
{
    Input in = Fury();
    in.in_combat = false;
    in.has_target = false;
    in.on_self.clear();
    CHECK(Pick(in).spell == Id::BattleShout);
    in.on_self = { Id::BattleShout };
    CHECK(Pick(in).spell == 0);
    in.on_self.clear();
    in.in_combat = true;                                      // between targets in a fight too (live 2026-12-06: it did nothing)
    in.form = Form::Berserker;
    CHECK(Pick(in).spell == Id::BattleShout);

    Input tank = Fury();
    tank.role = Role::Tank;
    tank.form = Form::Defensive;
    tank.target_on_me = true;
    CHECK(Pick(tank).spell == Id::ShieldBlock);               // no Berserker Stance, no Fury list for a tank
}
