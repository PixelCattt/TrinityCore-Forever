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

#include "../../src/modules/LazyKey/LazyLockRules.h"

#include <initializer_list>

using namespace LazyLock;

namespace
{
// A level 60 warlock with the trainer's spells (no talent spells), everything ready but the racial, armor and pet up, a fresh target.
Input Base()
{
    Input in;
    for (Cast s : { DemonArmor, SummonImp, SummonVoidwalker, SummonSayaad, DeathCoil, DrainLife, LifeTap, ShadowBoltTrance,
                    CurseOfTongues, CurseOfElements, CurseOfRecklessness, BaneOfAgony, BaneOfDoom, Corruption, Immolate, SoulFire,
                    SearingPain, Hellfire, DrainSoul, ShadowBolt, Wand, Fear, HowlOfTerror, Racial })
        in.known |= Bit(s);
    in.ready = in.known & ~Bit(Racial);
    in.has_target = true;
    in.in_combat = true;
    in.has_pet = true;
    in.armor_up = true;
    in.soul_link_up = true;
    in.soul_shards = 3;
    return in;
}

void Learn(Input& in, std::initializer_list<Cast> spells)
{
    for (Cast s : spells)
        in.known |= Bit(s), in.ready |= Bit(s);
}

void Talents(Input& in, std::initializer_list<Talent> talents)
{
    for (Talent t : talents)
        in.talents |= TBit(t);
}

// The guide builds (Wowhead Forever talent-build guides).
Input WrackKit()          // Affliction 35/11/5
{
    Input in = Base();
    Learn(in, { Wrack, SiphonLife, AmplifyCurse, DemonicSacrifice });
    Talents(in, { ShadowMastery, ImprovedShadowBolt });
    in.points = { 35, 11, 5 };
    in.pet = Pet::None;
    in.has_pet = false;
    in.sacrificed = true;
    return in;
}

Input SmRuinKit()         // Affliction 30/0/21
{
    Input in = Base();
    Learn(in, { SiphonLife, AmplifyCurse });
    Talents(in, { ShadowMastery, ImprovedShadowBolt });
    in.points = { 30, 0, 21 };
    in.pet = Pet::Sayaad;
    return in;
}

Input DemoFireKit()       // Demonology 2/31/18, Fire (also the dungeon build)
{
    Input in = Base();
    Learn(in, { DemonicSacrifice, SoulLink });
    Talents(in, { DemonicPact, ImprovedImp, Aftermath, DemonicBrand, DemonicEnergies });
    in.points = { 2, 31, 18 };
    in.pet = Pet::Imp;
    in.sacrificed = true;
    in.brand_up = true;
    return in;
}

Input DemoShadowKit()     // Demonology 2/31/18, Shadow
{
    Input in = Base();
    Learn(in, { DemonicSacrifice, SoulLink });
    Talents(in, { DemonicPact, ImprovedSayaad, ImprovedShadowBolt, DemonicBrand, DemonicEnergies });
    in.points = { 2, 31, 18 };
    in.pet = Pet::Sayaad;
    in.sacrificed = true;
    in.brand_up = true;
    return in;
}

Input DestroKit()         // Destruction 14/4/33, Sayaad
{
    Input in = Base();
    Learn(in, { Incinerate, Conflagrate, Shadowburn, AmplifyCurse });
    Talents(in, { ShadowAndFlame, Aftermath });
    in.points = { 14, 4, 33 };
    in.pet = Pet::Sayaad;
    return in;
}

Input SoulLinkKit()       // PvP SL/Conflagrate 0/21/30: no list of its own, the deepest tree's (Destruction)
{
    Input in = Base();
    Learn(in, { SoulLink, DemonicSacrifice, Conflagrate, Shadowburn });
    Talents(in, { Aftermath });
    in.points = { 0, 21, 30 };
    in.pet = Pet::Voidwalker;
    return in;
}

constexpr uint64_t kDots = Bit(BaneOfAgony) | Bit(Corruption) | Bit(SiphonLife) | Bit(Immolate) | Bit(CurseOfElements);

// Presses with every DoT the list may want already up, for `n` presses with different procs and health: never `s`.
bool NeverCasts(Input in, Cast s)
{
    for (int hp : { 100, 60, 30, 15 })
        for (bool trance : { false, true })
            for (bool dots : { false, true })
            {
                Input t = in;
                t.target_hp_pct = hp;
                t.trance = trance;
                t.decimation = hp < 35;
                if (dots)
                    t.on_target |= kDots;
                if (Pick(t) == s)
                    return false;
            }
    return true;
}
}

TEST_CASE("LazyLock builds: each guide build is chosen by its talents, hybrids included", "[LazyLock]")
{
    CHECK(BuildOf(WrackKit()) == Build::Wrack);                   // 35/11/5: Demonology points don't make it Demonology
    CHECK(BuildOf(SmRuinKit()) == Build::ShadowBoltAffliction);   // 30/0/21: 21 Destruction points don't make it Destruction
    CHECK(BuildOf(DemoFireKit()) == Build::DemoFire);             // 2/31/18
    CHECK(BuildOf(DemoShadowKit()) == Build::DemoShadow);
    CHECK(BuildOf(DestroKit()) == Build::Destruction);            // 14/4/33
    CHECK(BuildOf(SoulLinkKit()) == Build::Destruction);          // PvP 0/21/30: no list of its own, the deepest tree

    Input imp = DestroKit();                                      // 14/6/31 Imp build: Improved Imp does not make it Demonology
    Talents(imp, { ImprovedImp, DemonicEnergies });
    CHECK(BuildOf(imp) == Build::Destruction);

    Input sac = DestroKit();                                      // 7/11/33 Sacrifice build
    Learn(sac, { DemonicSacrifice });
    CHECK(BuildOf(sac) == Build::Destruction);

    Input pvp = Base();                                           // PvP Demonic Pact / Affliction 20/31/0: the Shadow Bolt list
    Learn(pvp, { AmplifyCurse, DemonicSacrifice, SoulLink });
    Talents(pvp, { DemonicPact });
    pvp.points = { 20, 31, 0 };
    CHECK(BuildOf(pvp) == Build::DemoShadow);

    Input sl = Base();                                            // PvP SL/Shadowburn 16/24/11
    Learn(sl, { SoulLink, DemonicSacrifice, Shadowburn, AmplifyCurse });
    sl.points = { 16, 24, 11 };
    CHECK(BuildOf(sl) == Build::DemoShadow);                      // the deepest tree, Demonology without Improved Imp
}

TEST_CASE("LazyLock builds: no marker yet: the deepest tree, none spent: Leveling", "[LazyLock]")
{
    Input in = Base();
    CHECK(BuildOf(in) == Build::Leveling);
    in.points = { 12, 0, 0 };
    CHECK(BuildOf(in) == Build::ShadowBoltAffliction);
    in.points = { 0, 0, 20 };
    CHECK(BuildOf(in) == Build::Destruction);
    in.points = { 0, 15, 0 };
    CHECK(BuildOf(in) == Build::DemoShadow);
    Talents(in, { ImprovedImp });
    CHECK(BuildOf(in) == Build::DemoFire);
}

// --- Wrack ---------------------------------------------------------------------------------------------------------------------

TEST_CASE("LazyLock Wrack: Amplify + Agony, Curse, Corruption, Siphon Life, then Wrack", "[LazyLock]")
{
    Input in = WrackKit();
    in.in_group = true;
    CHECK(Pick(in) == AmplifyCurse);
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == CurseOfElements);
    in.on_target |= Bit(CurseOfElements);
    CHECK(Pick(in) == Corruption);
    in.on_target |= Bit(Corruption);
    CHECK(Pick(in) == SiphonLife);
    in.on_target |= Bit(SiphonLife);
    CHECK(Pick(in) == Wrack);
}

TEST_CASE("LazyLock Wrack: Bane of Agony on a boss too (never Doom), no Immolate, no hard-cast Shadow Bolt", "[LazyLock]")
{
    Input in = WrackKit();
    in.target_boss = true;
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    CHECK(NeverCasts(in, BaneOfDoom));
    CHECK(NeverCasts(in, Immolate));
    CHECK(NeverCasts(in, ShadowBolt));
}

TEST_CASE("LazyLock Wrack: Shadow Trance after the DoTs, before Wrack; Life Tap below 40 percent before a new Wrack", "[LazyLock]")
{
    Input in = WrackKit();
    in.on_target |= kDots;
    in.trance = true;
    CHECK(Pick(in) == ShadowBoltTrance);
    in.trance = false;
    in.mana_pct = 35;
    CHECK(Pick(in) == LifeTap);
    in.hp_pct = 45;
    CHECK(Pick(in) == Wrack);
}

TEST_CASE("LazyLock Wrack: the channel is clipped for a due DoT or a Trance proc, otherwise left alone", "[LazyLock]")
{
    Input in = WrackKit();
    in.on_target |= kDots;
    in.casting = true;
    in.channeling_wrack = true;
    in.target_left_ms[Corruption] = 6000;
    in.target_left_ms[BaneOfAgony] = 9000;
    in.target_left_ms[SiphonLife] = 9000;
    CHECK(Pick(in) == None);
    in.target_left_ms[Corruption] = 1000;
    CHECK(Pick(in) == Corruption);
    in.target_left_ms[Corruption] = 6000;
    in.trance = true;
    CHECK(Pick(in) == ShadowBoltTrance);
    in.trance = false;
    in.on_target &= ~Bit(BaneOfAgony);
    CHECK(Pick(in) == AmplifyCurse);
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    // Another build's channel (Drain Life) is never clipped.
    in.channeling_wrack = false;
    CHECK(Pick(in) == None);
}

TEST_CASE("LazyLock Wrack: the Imp is summoned and sacrificed, and no demon after (it would undo the sacrifice)", "[LazyLock]")
{
    Input in = WrackKit();
    in.has_target = false;
    in.in_combat = false;
    in.sacrificed = false;
    CHECK(Pick(in) == SummonImp);
    in.has_pet = true;
    in.pet = Pet::Imp;
    CHECK(Pick(in) == DemonicSacrifice);
    in.has_pet = false;
    in.pet = Pet::None;
    in.sacrificed = true;
    CHECK(Pick(in) == None);
}

// --- Shadow Bolt Affliction (SM Ruin) --------------------------------------------------------------------------------------------

TEST_CASE("LazyLock SM Ruin: Trance first, Doom on a boss, Curse, Corruption, Siphon Life, Immolate, Shadow Bolt", "[LazyLock]")
{
    Input in = SmRuinKit();
    in.target_boss = true;
    in.trance = true;
    CHECK(Pick(in) == ShadowBoltTrance);
    in.trance = false;
    CHECK(Pick(in) == BaneOfDoom);
    in.on_target |= Bit(BaneOfDoom);
    CHECK(Pick(in) == CurseOfElements);
    in.on_target |= Bit(CurseOfElements);
    CHECK(Pick(in) == Corruption);
    in.on_target |= Bit(Corruption);
    CHECK(Pick(in) == SiphonLife);
    in.on_target |= Bit(SiphonLife);
    CHECK(Pick(in) == Immolate);
    in.on_target |= Bit(Immolate);
    CHECK(Pick(in) == ShadowBolt);
}

TEST_CASE("LazyLock SM Ruin: a short fight gets Amplify Curse + Agony, a boss near its end too", "[LazyLock]")
{
    Input in = SmRuinKit();
    CHECK(Pick(in) == AmplifyCurse);
    in.target_boss = true;
    in.target_hp_pct = 20;
    CHECK(Pick(in) == AmplifyCurse);
    CHECK(NeverCasts(SmRuinKit(), Wrack));
    CHECK(NeverCasts(SmRuinKit(), Incinerate));
}

TEST_CASE("LazyLock SM Ruin: the dungeon build's Shadowburn on the move; the Sayaad is its demon", "[LazyLock]")
{
    Input in = SmRuinKit();
    Learn(in, { Shadowburn });
    in.on_target |= kDots;
    in.moving = true;
    CHECK(Pick(in) == Shadowburn);
    in.ready &= ~Bit(Shadowburn);
    in.mana_pct = 60;
    CHECK(Pick(in) == LifeTap);   // nothing instant left: mana on the move
    in.moving = false;
    CHECK(Pick(in) == ShadowBolt);

    Input pet = SmRuinKit();
    pet.has_target = false;
    pet.in_combat = false;
    pet.has_pet = false;
    pet.pet = Pet::None;
    CHECK(Pick(pet) == SummonSayaad);
}

// --- Demonology Fire ----------------------------------------------------------------------------------------------------------

TEST_CASE("LazyLock Demonology Fire: Brand, Bane, Curse, Immolate, Corruption, Searing Pain filler, never Shadow Bolt", "[LazyLock]")
{
    Input in = DemoFireKit();
    in.in_group = true;
    in.brand_up = false;
    CHECK(Pick(in) == SearingPain);
    in.brand_up = true;
    CHECK(Pick(in) == BaneOfAgony);   // no Amplify Curse in this build
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == CurseOfElements);
    in.on_target |= Bit(CurseOfElements);
    CHECK(Pick(in) == Immolate);
    in.on_target |= Bit(Immolate);
    CHECK(Pick(in) == Corruption);
    in.on_target |= Bit(Corruption);
    CHECK(Pick(in) == SearingPain);
    CHECK(NeverCasts(DemoFireKit(), ShadowBolt));
    CHECK(NeverCasts(DemoFireKit(), ShadowBoltTrance));
}

TEST_CASE("LazyLock Demonology Fire: Soul Fire under Decimation, before Corruption", "[LazyLock]")
{
    Input in = DemoFireKit();
    in.target_boss = true;
    in.on_target |= Bit(BaneOfDoom) | Bit(CurseOfElements) | Bit(Immolate);
    in.target_hp_pct = 30;
    CHECK(Pick(in) == Corruption);
    in.decimation = true;
    CHECK(Pick(in) == SoulFire);
    in.ready &= ~Bit(SoulFire);   // its 6 s cooldown
    CHECK(Pick(in) == Corruption);
}

TEST_CASE("LazyLock Demonology Fire: Life Tap when the Imp runs dry (Demonic Energies)", "[LazyLock]")
{
    Input in = DemoFireKit();
    in.on_target |= kDots;
    in.mana_pct = 70;
    in.pet_mana_pct = 10;
    CHECK(Pick(in) == LifeTap);
    in.pet_mana_pct = 60;
    CHECK(Pick(in) == SearingPain);
}

TEST_CASE("LazyLock Demonology Fire: the Sayaad summoned and sacrificed, then the Imp (Demonic Pact keeps the buff)", "[LazyLock]")
{
    Input in = DemoFireKit();
    in.has_target = false;
    in.in_combat = false;
    in.sacrificed = false;
    in.has_pet = false;
    in.pet = Pet::None;
    CHECK(Pick(in) == SummonSayaad);
    in.has_pet = true;
    in.pet = Pet::Imp;            // the wrong demon out: swapped for the one to sacrifice
    CHECK(Pick(in) == SummonSayaad);
    in.pet = Pet::Sayaad;
    CHECK(Pick(in) == DemonicSacrifice);
    in.has_pet = false;
    in.pet = Pet::None;
    in.sacrificed = true;
    CHECK(Pick(in) == SummonImp);
    in.has_pet = true;
    in.pet = Pet::Imp;
    in.soul_link_up = false;
    CHECK(Pick(in) == SoulLink);
    in.soul_link_up = true;
    CHECK(Pick(in) == None);
}

// --- Demonology Shadow --------------------------------------------------------------------------------------------------------

TEST_CASE("LazyLock Demonology Shadow: Bane, Curse, Brand, Immolate, Corruption, Shadow Bolt; no Soul Fire", "[LazyLock]")
{
    Input in = DemoShadowKit();
    in.in_group = true;
    in.brand_up = false;
    CHECK(Pick(in) == BaneOfAgony);
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == CurseOfElements);
    in.on_target |= Bit(CurseOfElements);
    CHECK(Pick(in) == SearingPain);
    in.brand_up = true;
    CHECK(Pick(in) == Immolate);
    in.on_target |= Bit(Immolate);
    CHECK(Pick(in) == Corruption);
    in.on_target |= Bit(Corruption);
    CHECK(Pick(in) == ShadowBolt);
    in.decimation = true;
    in.target_hp_pct = 30;
    CHECK(Pick(in) == ShadowBolt);
    CHECK(NeverCasts(DemoShadowKit(), SoulFire));
}

TEST_CASE("LazyLock Demonology Shadow: the Imp sacrificed, the Sayaad kept", "[LazyLock]")
{
    Input in = DemoShadowKit();
    in.has_target = false;
    in.in_combat = false;
    in.sacrificed = false;
    in.pet = Pet::Imp;
    CHECK(Pick(in) == DemonicSacrifice);
    in.sacrificed = true;
    in.has_pet = false;
    in.pet = Pet::None;
    CHECK(Pick(in) == SummonSayaad);
}

// --- Destruction --------------------------------------------------------------------------------------------------------------

TEST_CASE("LazyLock Destruction: Bane, Curse, Immolate, Corruption, Conflagrate, Shadowburn, Incinerate", "[LazyLock]")
{
    Input in = DestroKit();
    in.in_group = true;
    CHECK(Pick(in) == AmplifyCurse);
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == CurseOfElements);
    in.on_target |= Bit(CurseOfElements);
    CHECK(Pick(in) == Immolate);
    in.on_target |= Bit(Immolate);
    CHECK(Pick(in) == Corruption);
    in.on_target |= Bit(Corruption);
    CHECK(Pick(in) == Conflagrate);
    in.ready &= ~Bit(Conflagrate);
    CHECK(Pick(in) == Shadowburn);  // full health: Shadow and Flame casts it on cooldown
    in.ready &= ~Bit(Shadowburn);
    CHECK(Pick(in) == Incinerate);
    CHECK(NeverCasts(DestroKit(), ShadowBolt));
    CHECK(NeverCasts(DestroKit(), Wrack));
}

TEST_CASE("LazyLock Destruction: Immolate is refreshed before it runs out; Shadowburn with a single shard", "[LazyLock]")
{
    Input in = DestroKit();
    in.on_target |= kDots;
    in.ready &= ~(Bit(Conflagrate) | Bit(Shadowburn));
    in.target_left_ms[Immolate] = 1800;
    CHECK(Pick(in) == Immolate);
    in.target_left_ms[Immolate] = 8000;
    CHECK(Pick(in) == Incinerate);
    in.ready |= Bit(Shadowburn);
    in.soul_shards = 1;
    CHECK(Pick(in) == Shadowburn);
    in.soul_shards = 0;
    CHECK(Pick(in) == Incinerate);
}

TEST_CASE("LazyLock Destruction: levelling before Incinerate plays the same list with Shadow Bolt", "[LazyLock]")
{
    Input in = Base();
    Learn(in, { Conflagrate, Shadowburn });
    in.points = { 0, 0, 25 };
    in.on_target |= kDots;
    CHECK(BuildOf(in) == Build::Destruction);
    CHECK(Pick(in) == Conflagrate);
    in.ready &= ~Bit(Conflagrate);
    CHECK(Pick(in) == ShadowBolt);  // no Shadow and Flame: Shadowburn only as the finisher
    in.target_hp_pct = 15;
    CHECK(Pick(in) == Shadowburn);
}

TEST_CASE("LazyLock Destruction: the demon per build: Sayaad, Imp (Improved Imp), none after the Sayaad's sacrifice", "[LazyLock]")
{
    auto petPress = [](Input in)
    {
        in.has_target = false;
        in.in_combat = false;
        in.has_pet = false;
        in.pet = Pet::None;
        return in;
    };
    CHECK(Pick(petPress(DestroKit())) == SummonSayaad);
    Input imp = DestroKit();
    Talents(imp, { ImprovedImp, DemonicEnergies });
    CHECK(Pick(petPress(imp)) == SummonImp);
    Input sac = petPress(DestroKit());
    Learn(sac, { DemonicSacrifice });
    CHECK(Pick(sac) == SummonSayaad);
    sac.has_pet = true;
    sac.pet = Pet::Sayaad;
    CHECK(Pick(sac) == DemonicSacrifice);
    sac.has_pet = false;
    sac.pet = Pet::None;
    sac.sacrificed = true;
    CHECK(Pick(sac) == None);
}

// --- Soul Link ----------------------------------------------------------------------------------------------------------------

TEST_CASE("LazyLock Soul Link PvP: the Destruction list, Soul Link kept up", "[LazyLock]")
{
    Input in = SoulLinkKit();
    in.ready &= ~Bit(BaneOfDoom);
    in.on_target |= kDots;
    in.ready &= ~Bit(Conflagrate);
    in.target_hp_pct = 15;
    CHECK(Pick(in) == Shadowburn);

    Input up = SoulLinkKit();
    up.has_target = false;
    up.soul_link_up = false;
    CHECK(Pick(up) == SoulLink);
}

// --- Shared ---------------------------------------------------------------------------------------------------------------------

TEST_CASE("LazyLock builds: cooldowns once the DoTs are up, on a boss, not on a nearly dead mob", "[LazyLock]")
{
    for (Input in : { WrackKit(), SmRuinKit(), DemoFireKit(), DemoShadowKit(), DestroKit(), SoulLinkKit() })
    {
        in.ready |= Bit(Racial);
        in.on_target |= kDots | Bit(BaneOfDoom);
        in.target_hp_pct = 40;
        CHECK(Pick(in) != Racial);
        in.target_boss = true;
        CHECK(Pick(in) == Racial);
    }
}

TEST_CASE("LazyLock builds: moving: only instants", "[LazyLock]")
{
    for (Input in : { WrackKit(), SmRuinKit(), DemoFireKit(), DemoShadowKit(), DestroKit(), SoulLinkKit() })
    {
        in.moving = true;
        in.on_target |= kDots;
        in.ready &= ~(Bit(Conflagrate) | Bit(Shadowburn) | Bit(LifeTap));
        Cast const c = Pick(in);
        CHECK_FALSE(HasCastTime(c));
    }
}

TEST_CASE("LazyLock builds: Hellfire solo with three in melee, never in a group", "[LazyLock]")
{
    Input in = DestroKit();
    in.on_target |= kDots;
    in.ready &= ~(Bit(Conflagrate) | Bit(Shadowburn));
    in.attackers_close = 3;
    CHECK(Pick(in) == Hellfire);
    in.in_group = true;
    CHECK(Pick(in) == Incinerate);
}

TEST_CASE("LazyLock builds: a Hellfire channel is cut by Death Coil when health runs low", "[LazyLock]")
{
    Input in = DestroKit();
    in.casting = true;
    in.channeling_hellfire = true;
    in.hp_pct = 60;
    CHECK(Pick(in) == None);
    in.hp_pct = 35;
    CHECK(Pick(in) == DeathCoil);
}

TEST_CASE("LazyLock builds: a DoT with time left is not recast; another warlock's Elements makes ours Recklessness", "[LazyLock]")
{
    Input in = SmRuinKit();
    in.in_group = true;
    in.on_target |= Bit(BaneOfAgony) | Bit(SiphonLife) | Bit(Immolate) | Bit(CurseOfElements) | Bit(Corruption);
    in.target_left_ms[Corruption] = 5000;
    CHECK(Pick(in) == ShadowBolt);
    in.target_left_ms[Corruption] = 1200;
    CHECK(Pick(in) == Corruption);

    Input other = SmRuinKit();
    other.in_group = true;
    other.on_target |= Bit(BaneOfAgony);
    other.on_target_any |= Bit(CurseOfElements);
    CHECK(Pick(other) == CurseOfRecklessness);
}

TEST_CASE("LazyLock builds: solo trash gets no raid curse", "[LazyLock]")
{
    Input in = SmRuinKit();
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == Corruption);
    in.target_elite = true;
    CHECK(Pick(in) == CurseOfElements);
}
