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
using B = MageBuild;

// The spells every mage gets from the trainer (and the Frostfire Bolt book).
std::vector<uint32_t> Baseline()
{
    using namespace Id;
    return { Shoot, Fireball, Frostbolt, ArcaneMissiles, FireBlast, ArcaneExplosion, FrostNova, ArcaneIntellect, FrostArmor, IceArmor,
             MageArmor, Counterspell, Scorch, Evocation, ConeOfCold, FrostfireBolt };
}

// A level 60 mage of one of Wowhead Forever's talent builds: its talent spells known, everything ready, buffed, in combat with a
// fresh target at range (not in melee), full mana.
Input Mage(std::vector<uint32_t> talents, std::array<int, 3> points)
{
    Input in;
    in.cls = kMage;
    in.known = Baseline();
    in.known.insert(in.known.end(), talents.begin(), talents.end());
    in.ready = Spells(kMage);
    in.points = points;
    in.tree = int(std::max_element(points.begin(), points.end()) - points.begin()) + 1;
    in.in_combat = true;
    in.has_target = true;
    in.target_in_range = true;
    in.target_distance = 25;
    in.on_self = { Id::ArcaneIntellect, Id::IceArmor };
    return in;
}

using namespace Id;
Input ArcaneFire()   { return Mage({ ArcanePower, PresenceOfMind, ArcaneBlast, MissileBarrageTalent, ArcaneWrath, HeatingUpTalent, Pyroblast }, { 32, 16, 3 }); }
Input ArcanePvp()    { return Mage({ ArcanePower, PresenceOfMind, ArcaneBlast, MissileBarrageTalent, ArcaneWrath, HeatingUpTalent, Pyroblast }, { 32, 19, 0 }); }
Input FullArcane()   { return Mage({ ArcanePower, PresenceOfMind, ArcaneBlast, MissileBarrageTalent, ArcaneWrath }, { 35, 13, 3 }); }
Input Experimental() { return Mage({ PresenceOfMind, ArcaneBlast, MissileBarrageTalent, HeatingUpTalent, ImprovedScorch, Pyroblast }, { 29, 19, 3 }); }
Input DeepFire()     { return Mage({ ArcaneBlast, MissileBarrageTalent, Combustion, HeatingUpTalent, ImprovedScorch, Pyroblast }, { 16, 32, 3 }); }
Input FirePvp()      { return Mage({ PresenceOfMind, MissileBarrageTalent, HeatingUpTalent, ImprovedScorch, Pyroblast }, { 21, 28, 2 }); }
Input Frostfire()    { return Mage({ HeatingUpTalent, ImprovedScorch, Pyroblast, FingersOfFrostTalent, IceLance }, { 0, 29, 22 }); }
Input FrostRaid()    { return Mage({ IceBarrier, WintersChillTalent, FingersOfFrostTalent, ColdSnap, IceLance }, { 18, 0, 33 }); }
Input FrostAoeFarm() { return Mage({ IceBarrier, FingersOfFrostTalent, ColdSnap, IceLance }, { 18, 0, 33 }); }
Input FrostSolo()    { return Mage({ IceBarrier, WintersChillTalent, FingersOfFrostTalent, ColdSnap, IceLance }, { 0, 3, 48 }); }
Input FrostPvp()     { return Mage({ MissileBarrageTalent, IceBarrier, WintersChillTalent, FingersOfFrostTalent, ColdSnap, IceLance }, { 17, 0, 34 }); }

void Drop(std::vector<uint32_t>& v, uint32_t id) { v.erase(std::remove(v.begin(), v.end(), id), v.end()); }
// No proc or buff on the mage but the out-of-combat ones.
void ClearSelf(Input& in) { in.self_auras.clear(); in.on_self = { Id::ArcaneIntellect, Id::IceArmor }; }
void Self(Input& in, uint32_t id, int stacks = 1, int left_ms = 10000) { in.on_self.push_back(id); in.self_auras.push_back({ id, stacks, left_ms }); }
void Mine(Input& in, uint32_t id, int stacks = 1, int left_ms = 10000) { in.on_target.push_back(id); in.target_auras.push_back({ id, stacks, left_ms }); }
}

TEST_CASE("LazyKey mage: every Wowhead Forever build is told apart by its talents", "[LazyKey]")
{
    CHECK(MageBuildOf(ArcaneFire()) == B::ArcaneFire);
    CHECK(MageBuildOf(ArcanePvp()) == B::ArcaneFire);
    CHECK(MageBuildOf(FullArcane()) == B::FullArcane);
    CHECK(MageBuildOf(Experimental()) == B::Experimental);
    CHECK(MageBuildOf(DeepFire()) == B::DeepFire);
    CHECK(MageBuildOf(FirePvp()) == B::DeepFire);
    CHECK(MageBuildOf(Frostfire()) == B::Frostfire);
    CHECK(MageBuildOf(FrostRaid()) == B::Frost);
    CHECK(MageBuildOf(FrostAoeFarm()) == B::Frost);
    CHECK(MageBuildOf(FrostSolo()) == B::Frost);
    CHECK(MageBuildOf(FrostPvp()) == B::Frost);

    // Levelling: before the capstones the markers still split them.
    CHECK(MageBuildOf(Mage({ ArcaneBlast, HeatingUpTalent, Pyroblast }, { 20, 10, 0 })) == B::ArcaneFire);
    CHECK(MageBuildOf(Mage({ ArcaneBlast, HeatingUpTalent, Pyroblast, ImprovedScorch }, { 10, 20, 0 })) == B::DeepFire);
    CHECK(MageBuildOf(Mage({ HeatingUpTalent, Pyroblast, FingersOfFrostTalent }, { 0, 25, 5 })) == B::Frostfire);
    CHECK(MageBuildOf(Mage({ ArcaneWrath }, { 25, 0, 0 })) == B::FullArcane);
    CHECK(MageBuildOf(Mage({}, { 10, 0, 0 })) == B::ArcaneFire);
    CHECK(MageBuildOf(Mage({}, { 0, 0, 10 })) == B::Frost);
    CHECK(MageBuildOf(Mage({}, { 0, 10, 0 })) == B::DeepFire);
    Input none = Mage({}, { 0, 0, 0 });
    none.tree = 0;
    CHECK(MageBuildOf(none) == B::DeepFire);
    CHECK(Pick(none).spell == Id::FireBlast);          // a fresh mage with no talents: Fire Blast, then Fireball
    Drop(none.ready, Id::FireBlast);
    CHECK(Pick(none).spell == Id::Fireball);
}

TEST_CASE("LazyKey mage: Arcane Fire goes Pyroblast at 3 Heating Up > Fire Blast > Missile Barrage > Arcane Blast to 4 > Arcane Wrath > Scorch", "[LazyKey]")
{
    Input in = ArcaneFire();
    Self(in, HeatingUp, 3);
    Self(in, MissileBarrage);
    CHECK(Pick(in).spell == Pyroblast);
    in.self_auras.clear();
    Self(in, HeatingUp, 2);
    Self(in, MissileBarrage);
    CHECK(Pick(in).spell == FireBlast);
    Drop(in.ready, FireBlast);
    CHECK(Pick(in).spell == ArcaneMissiles);
    in.self_auras.clear();
    in.on_self = { ArcaneIntellect, IceArmor };
    CHECK(Pick(in).spell == ArcaneBlast);
    Self(in, ArcaneBlastBuff, 4);
    Drop(in.ready, PresenceOfMind);
    Drop(in.ready, ArcanePower);
    CHECK(Pick(in).spell == ArcaneWrath);
    Drop(in.ready, ArcaneWrath);
    CHECK(Pick(in).spell == Scorch);
    // Never the Fire or Frost fillers.
    Drop(in.ready, Scorch);
    Choice const c = Pick(in);
    CHECK(c.spell != Fireball);
    CHECK(c.spell != Frostbolt);
}

TEST_CASE("LazyKey mage: Arcane Power waits for 4 Arcane Blast stacks and a big fight; Presence of Mind goes on Arcane Wrath", "[LazyKey]")
{
    Input in = ArcaneFire();
    Drop(in.ready, FireBlast);
    in.target_boss = true;
    Self(in, ArcaneBlastBuff, 3);
    CHECK(Pick(in).spell == ArcaneBlast);               // not Arcane Power yet
    in.self_auras.clear();
    Self(in, ArcaneBlastBuff, 4);
    CHECK(Pick(in).spell == ArcanePower);
    CHECK(OffGlobalCooldown(ArcanePower));
    Drop(in.ready, ArcanePower);
    CHECK(Pick(in).spell == PresenceOfMind);
    CHECK(OffGlobalCooldown(PresenceOfMind));
    Input trash = ArcaneFire();                         // trash: no cooldowns
    Drop(trash.ready, FireBlast);
    Self(trash, ArcaneBlastBuff, 4);
    CHECK(Pick(trash).spell == ArcaneWrath);
    trash.target_elite = true;                          // elites get them
    CHECK(Pick(trash).spell == ArcanePower);
}

TEST_CASE("LazyKey mage: Arcane Blast short on mana stops at one stack", "[LazyKey]")
{
    Input in = ArcaneFire();
    Drop(in.ready, FireBlast);
    in.mana_pct = 20;
    CHECK(Pick(in).spell == ArcaneBlast);
    Self(in, ArcaneBlastBuff, 1);
    CHECK(Pick(in).spell == ArcaneWrath);
}

TEST_CASE("LazyKey mage: Full Arcane never casts a Fire spell and hard-casts Arcane Missiles when short on mana", "[LazyKey]")
{
    Input in = FullArcane();
    Self(in, MissileBarrage);
    CHECK(Pick(in).spell == ArcaneMissiles);
    ClearSelf(in);
    CHECK(Pick(in).spell == ArcaneWrath);
    Drop(in.ready, ArcaneWrath);
    Self(in, ArcaneBlastBuff, 4);
    CHECK(Pick(in).spell == ArcaneBlast);               // heavy-mana list: Arcane Blast past 4 stacks
    in.mana_pct = 40;
    CHECK(Pick(in).spell == ArcaneMissiles);            // less-mana list
    ClearSelf(in);
    CHECK(Pick(in).spell == ArcaneBlast);
    for (uint32_t fire : { FireBlast, Scorch, Fireball, Pyroblast })
        CHECK(Pick(in).spell != fire);
}

TEST_CASE("LazyKey mage: Experimental Arcane Fire refreshes Improved Scorch under 4 s, has no Arcane Wrath, ends on Scorch", "[LazyKey]")
{
    Input in = Experimental();
    Self(in, HeatingUp, 3);
    CHECK(Pick(in).spell == Scorch);                    // no Fire Vulnerability yet
    Mine(in, FireVulnerability, 2, 3000);
    CHECK(Pick(in).spell == Scorch);                    // under 4 s
    in.target_auras.clear();
    Mine(in, FireVulnerability, 2, 20000);              // not stacked to 5 on purpose
    CHECK(Pick(in).spell == Pyroblast);
    in.self_auras.clear();
    CHECK(Pick(in).spell == FireBlast);
    Drop(in.ready, FireBlast);
    CHECK(Pick(in).spell == ArcaneBlast);
    Self(in, ArcaneBlastBuff, 4);
    CHECK(Pick(in).spell == Scorch);
}

TEST_CASE("LazyKey mage: Deep Fire pulls with Pyroblast, keeps Scorch at 5 and one Arcane Blast, then Heating Up, Fire Blast, Fireball", "[LazyKey]")
{
    Input in = DeepFire();
    in.in_combat = false;
    CHECK(Pick(in).spell == Pyroblast);
    in.in_combat = true;
    in.target_elite = true;
    CHECK(Pick(in).spell == Scorch);                    // stack Fire Vulnerability
    Mine(in, FireVulnerability, 4, 25000);
    CHECK(Pick(in).spell == Scorch);
    in.target_auras.clear();
    Mine(in, FireVulnerability, 5, 3000);
    CHECK(Pick(in).spell == Scorch);                    // refresh under 4 s
    in.target_auras.clear();
    Mine(in, FireVulnerability, 5, 25000);
    CHECK(Pick(in).spell == ArcaneBlast);               // the 1-stack spell-damage buff
    Self(in, ArcaneBlastBuff, 1);
    Self(in, HeatingUp, 3);
    Drop(in.ready, Combustion);
    CHECK(Pick(in).spell == Pyroblast);
    in.self_auras = { { ArcaneBlastBuff, 1, 10000 } };
    CHECK(Pick(in).spell == FireBlast);
    Drop(in.ready, FireBlast);
    in.cd_left = { { FireBlast, 6000 } };
    Self(in, MissileBarrage);
    CHECK(Pick(in).spell == ArcaneMissiles);
    in.self_auras = { { ArcaneBlastBuff, 1, 10000 } };
    in.on_self = { ArcaneIntellect, IceArmor, ArcaneBlastBuff };
    CHECK(Pick(in).spell == Fireball);
    in.cd_left = { { FireBlast, 2000 } };
    CHECK(Pick(in).spell == Scorch);                    // Fire Blast nearly back
    // Never Frostfire Bolt, Frostbolt or Arcane Wrath.
    in.cd_left.clear();
    Drop(in.ready, Fireball);
    Drop(in.ready, Scorch);
    Choice const c = Pick(in);
    CHECK(c.spell != FrostfireBolt);
    CHECK(c.spell != Frostbolt);
}

TEST_CASE("LazyKey mage: Deep Fire on trash stacks no Scorch past half health; without Improved Scorch it never chases the debuff", "[LazyKey]")
{
    Input in = DeepFire();
    in.target_hp_pct = 40;
    Self(in, ArcaneBlastBuff, 1);
    CHECK(Pick(in).spell == FireBlast);
    Input pvp = FirePvp();                              // Improved Scorch, no Arcane Blast
    pvp.target_hp_pct = 40;
    CHECK(Pick(pvp).spell == FireBlast);
    Input nots = DeepFire();
    Drop(nots.known, ImprovedScorch);
    Self(nots, ArcaneBlastBuff, 1);
    CHECK(Pick(nots).spell == FireBlast);
}

TEST_CASE("LazyKey mage: Combustion needs Scorch at 5, Heating Up stacked and a big fight", "[LazyKey]")
{
    Input in = DeepFire();
    Mine(in, FireVulnerability, 5, 25000);
    Self(in, ArcaneBlastBuff, 1);
    Self(in, HeatingUp, 2);
    CHECK(Pick(in).spell == FireBlast);                 // trash: no Combustion
    in.target_boss = true;
    CHECK(Pick(in).spell == Combustion);
    CHECK(OffGlobalCooldown(Combustion));
    in.target_auras.clear();
    Mine(in, FireVulnerability, 3, 25000);
    CHECK(Pick(in).spell == Scorch);
}

TEST_CASE("LazyKey mage: Frostfire spends a fresh Fingers of Frost on Frostfire Bolt and the last charge on Fire Blast or Ice Lance", "[LazyKey]")
{
    Input in = Frostfire();
    in.in_combat = false;
    CHECK(Pick(in).spell == Pyroblast);
    in.in_combat = true;
    Mine(in, FireVulnerability, 5, 25000);
    Self(in, HeatingUp, 3);
    Self(in, FingersOfFrost, 2);
    CHECK(Pick(in).spell == Pyroblast);                 // 3 Heating Up beats every charge
    in.self_auras = { { FingersOfFrost, 2, 10000 } };
    CHECK(Pick(in).spell == FrostfireBolt);
    in.self_auras = { { FingersOfFrost, 1, 10000 } };
    CHECK(Pick(in).spell == FireBlast);
    Drop(in.ready, FireBlast);
    CHECK(Pick(in).spell == IceLance);
    in.self_auras.clear();
    CHECK(Pick(in).spell == FrostfireBolt);
    Drop(in.ready, FrostfireBolt);
    CHECK(Pick(in).spell != Fireball);                  // never Deep Fire's filler
    CHECK(Pick(in).spell != Frostbolt);
}

TEST_CASE("LazyKey mage: Frost goes Cold Snap > Cone of Cold at 5 Winter's Chill > Ice Lance on the last charge > Ice Barrier > Frostbolt", "[LazyKey]")
{
    Input in = FrostRaid();
    in.target_boss = true;
    in.target_distance = 8;
    Self(in, IceBarrier, 1, 50000);
    Self(in, FrigidPower, 1, 50000);
    Mine(in, WintersChill, 5);
    Self(in, FingersOfFrost, 1);
    in.cd_left = { { ConeOfCold, 8000 } };
    CHECK(Pick(in).spell == ColdSnap);
    CHECK(OffGlobalCooldown(ColdSnap));
    in.cd_left.clear();
    Drop(in.ready, ColdSnap);
    CHECK(Pick(in).spell == ConeOfCold);
    in.target_distance = 20;                            // out of the cone's reach
    CHECK(Pick(in).spell == IceLance);
    in.self_auras = { { IceBarrier, 1, 50000 }, { FrigidPower, 1, 50000 }, { FingersOfFrost, 2, 10000 } };
    CHECK(Pick(in).spell == Frostbolt);                 // two charges: the bolt first
    in.self_auras = { { FrigidPower, 1, 3000 } };
    in.on_self = { ArcaneIntellect, IceArmor, FrigidPower };
    CHECK(Pick(in).spell == IceBarrier);                // Frigid Power running out
    Drop(in.ready, IceBarrier);
    CHECK(Pick(in).spell == Frostbolt);
    Drop(in.ready, Frostbolt);
    CHECK(Pick(in).spell != FireBlast);                 // deep Frost never casts Fire Blast
}

TEST_CASE("LazyKey mage: Frost keeps Cold Snap for big fights and pre-pulls Ice Barrier", "[LazyKey]")
{
    Input in = FrostSolo();
    Self(in, IceBarrier, 1, 50000);
    Self(in, FrigidPower, 1, 50000);
    in.cd_left = { { ConeOfCold, 8000 } };
    CHECK(Pick(in).spell == Frostbolt);                 // trash: no Cold Snap
    Input pull = FrostRaid();
    pull.in_combat = false;
    CHECK(Pick(pull).spell == IceBarrier);
    Self(pull, FrigidPower, 1, 60000);
    Self(pull, IceBarrier, 1, 60000);
    CHECK(Pick(pull).spell == Frostbolt);
    Input farm = FrostAoeFarm();                        // no Winter's Chill: plain Frostbolt and Ice Lance
    Self(farm, IceBarrier, 1, 50000);
    Self(farm, FrigidPower, 1, 50000);
    Mine(farm, WintersChill, 5);
    farm.target_distance = 8;
    CHECK(Pick(farm).spell == ConeOfCold);              // the debuff is read, whoever's talents (only a Winter's Chill mage has it)
}

TEST_CASE("LazyKey mage: Frost AoE spends Fingers of Frost on Cone of Cold and Ice Lance, then Arcane Explosion", "[LazyKey]")
{
    Input in = FrostRaid();
    Self(in, IceBarrier, 1, 50000);
    Self(in, FrigidPower, 1, 50000);
    in.enemies_near_target = 4;
    in.enemies_close = 4;
    in.target_distance = 6;
    Self(in, FingersOfFrost, 2);
    CHECK(Pick(in).spell == ConeOfCold);
    Drop(in.ready, ConeOfCold);
    in.cd_left = { { ConeOfCold, 8000 } };
    CHECK(Pick(in).spell == ColdSnap);
    Drop(in.ready, ColdSnap);
    CHECK(Pick(in).spell == IceLance);
    Drop(in.ready, IceLance);
    CHECK(Pick(in).spell == ArcaneExplosion);
}

TEST_CASE("LazyKey mage: Arcane Explosion on three around the mage, Blast Wave on two for a Fire mage that has it", "[LazyKey]")
{
    Input in = ArcaneFire();
    in.enemies_close = 3;
    CHECK(Pick(in).spell == ArcaneExplosion);
    in.enemies_close = 2;
    CHECK(Pick(in).spell != ArcaneExplosion);
    Input fire = DeepFire();
    fire.known.push_back(BlastWave);
    fire.enemies_close = 2;
    CHECK(Pick(fire).spell == BlastWave);
    Drop(fire.ready, BlastWave);
    fire.enemies_close = 3;
    CHECK(Pick(fire).spell == ArcaneExplosion);
}

TEST_CASE("LazyKey mage: Evocation when dry on a big fight, the wand on trash; Evocation in downtime", "[LazyKey]")
{
    Input in = ArcaneFire();
    Drop(in.ready, FireBlast);
    in.wand = true;
    in.mana_pct = 8;
    CHECK(Pick(in).spell == Shoot);
    in.target_boss = true;
    CHECK(Pick(in).spell == Evocation);
    Input rest = DeepFire();
    rest.in_combat = false;
    rest.has_target = false;
    rest.mana_pct = 30;
    CHECK(Pick(rest).spell == Evocation);
}

TEST_CASE("LazyKey mage: Out of combat the press puts up Arcane Intellect and armor; Counterspell is off the global cooldown", "[LazyKey]")
{
    Input in = FrostRaid();
    in.in_combat = false;
    in.has_target = false;
    in.on_self.clear();
    CHECK(Pick(in).spell == ArcaneIntellect);
    in.on_self.push_back(ArcaneIntellect);
    CHECK(Pick(in).spell == IceArmor);
    in.on_self.push_back(IceArmor);
    CHECK(Pick(in).spell == 0);
    CHECK(OffGlobalCooldown(Counterspell));
}
