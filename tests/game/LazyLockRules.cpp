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

#include <string>

using namespace LazyLock;

namespace
{
// A warlock with no build marker (no talent points, no Wrack / Incinerate / Soul Link / Demonic Sacrifice: the Leveling list) and every
// other spell known and ready except the racial, no on-use trinkets, a fresh target in range, armor and pet up.
Input Fresh()
{
    Input in;
    for (uint32_t s = DemonArmor; s < Count; ++s)
        in.known |= Bit(Cast(s)), in.ready |= Bit(Cast(s));
    in.has_target = true;
    in.in_combat = true;
    in.has_pet = true;
    in.armor_up = true;
    in.ready &= ~Bit(Racial);
    in.known &= ~(Bit(Trinket1) | Bit(Trinket2));
    in.ready &= ~(Bit(Trinket1) | Bit(Trinket2));
    in.known &= ~(Bit(Wrack) | Bit(Incinerate) | Bit(SoulLink) | Bit(DemonicSacrifice));
    return in;
}
}

TEST_CASE("LazyLock module: Nothing happens while a cast is going", "[LazyLock]")
{
    Input in = Fresh();
    in.casting = true;
    CHECK(Pick(in) == None);
}

TEST_CASE("LazyLock module: A fresh melee mob gets Bane of Agony, then the dots, then Shadow Bolt", "[LazyLock]")
{
    Input in = Fresh();
    CHECK(Pick(in) == AmplifyCurse);
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == Corruption);
    in.on_target |= Bit(Corruption);
    CHECK(Pick(in) == Immolate);
    in.on_target |= Bit(Immolate);
    CHECK(Pick(in) == SiphonLife);
    in.on_target |= Bit(SiphonLife);
    CHECK(Pick(in) == Conflagrate);
    in.ready &= ~Bit(Conflagrate);
    CHECK(Pick(in) == ShadowBolt);
}

TEST_CASE("LazyLock module: A caster gets its Bane and Curse of Tongues beside it (Forever: one Bane and one Curse)", "[LazyLock]")
{
    Input in = Fresh();
    in.target_caster = true;
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == CurseOfTongues);
    in.on_target |= Bit(CurseOfTongues);
    CHECK(Pick(in) == Corruption);
}

TEST_CASE("LazyLock module: A caster whose Tongues is already another warlock's gets no second Tongues", "[LazyLock]")
{
    Input in = Fresh();
    in.target_caster = true;
    in.on_target_any |= Bit(CurseOfTongues);
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == Corruption);
}

TEST_CASE("LazyLock module: A caster without Tongues trained gets Agony and the dots", "[LazyLock]")
{
    Input in = Fresh();
    in.target_caster = true;
    in.known &= ~Bit(CurseOfTongues);
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == Corruption);
}

TEST_CASE("LazyLock module: One curse only: a curse of ours on the target is not replaced, and the Bane is its own slot", "[LazyLock]")
{
    Input in = Fresh();
    in.target_caster = true;
    in.in_group = true;
    in.on_target |= Bit(CurseOfTongues);
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    in.on_target |= Bit(BaneOfAgony);
    CHECK(Pick(in) == Corruption);
}

TEST_CASE("LazyLock module: The global cooldown leaves nothing to cast", "[LazyLock]")
{
    Input in = Fresh();
    in.ready = 0;
    CHECK(Pick(in) == None);
}

TEST_CASE("LazyLock module: A mob about to die gets no dots, an ordinary one a finisher, a boss still the dots", "[LazyLock]")
{
    Input in = Fresh();
    in.target_hp_pct = 30;
    CHECK(Pick(in) == ShadowBolt);
    in.target_boss = true;
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
}

TEST_CASE("LazyLock module: Shadowburn needs two shards and the last 20 percent", "[LazyLock]")
{
    Input in = Fresh();
    in.target_hp_pct = 15;
    in.soul_shards = 1;
    in.ready &= ~Bit(DrainSoul);
    CHECK(Pick(in) == ShadowBolt);
    in.soul_shards = 2;
    CHECK(Pick(in) == Shadowburn);
}

TEST_CASE("LazyLock module: Drain Soul tops up the shards on a dying ordinary mob", "[LazyLock]")
{
    Input in = Fresh();
    in.target_hp_pct = 20;
    in.soul_shards = 1;
    CHECK(Pick(in) == DrainSoul);
    in.target_boss = true;
    CHECK(Pick(in) != DrainSoul);
}

TEST_CASE("LazyLock module: Shadow Trance puts the instant bolt before the dots", "[LazyLock]")
{
    Input in = Fresh();
    in.trance = true;
    CHECK(Pick(in) == ShadowBoltTrance);
}

TEST_CASE("LazyLock module: The racial goes on a fight that will last, not on a nearly dead mob", "[LazyLock]")
{
    Input in = Fresh();
    in.ready |= Bit(Racial);
    CHECK(Pick(in) == AmplifyCurse);   // the DoTs first (guides: cooldowns once the DoTs are up)
    in.on_target = Bit(BaneOfAgony) | Bit(Corruption) | Bit(Immolate) | Bit(SiphonLife);
    CHECK(Pick(in) == Racial);
    in.target_hp_pct = 40;
    CHECK(Pick(in) != Racial);
}

TEST_CASE("LazyLock module: Low health: Death Coil, then Drain Life", "[LazyLock]")
{
    Input in = Fresh();
    in.hp_pct = 25;
    CHECK(Pick(in) == DeathCoil);
    in.ready &= ~Bit(DeathCoil);
    CHECK(Pick(in) == DrainLife);
}

TEST_CASE("LazyLock module: Low mana and healthy: Life Tap; low mana and hurt: no tap", "[LazyLock]")
{
    Input in = Fresh();
    in.mana_pct = 15;
    CHECK(Pick(in) == LifeTap);
    in.hp_pct = 45;
    CHECK(Pick(in) != LifeTap);
}

TEST_CASE("LazyLock module: Armor and pet only with no enemy selected; the pet only out of combat", "[LazyLock]")
{
    Input in = Fresh();
    in.has_target = false;
    in.armor_up = false;
    CHECK(Pick(in) == DemonArmor);
    in.armor_up = true;
    in.has_pet = false;
    CHECK(Pick(in) != SummonVoidwalker);
    in.in_combat = false;
    CHECK(Pick(in) == SummonVoidwalker);
}

TEST_CASE("LazyLock module: A press at an enemy never summons the pet or buffs, in or out of combat", "[LazyLock]")
{
    Input in = Fresh();
    in.has_pet = false;
    in.armor_up = false;
    in.in_combat = false;
    in.ready &= ~Bit(AmplifyCurse);
    CHECK(Pick(in) == BaneOfAgony);
    in.on_target = Bit(BaneOfAgony) | Bit(Corruption) | Bit(Immolate) | Bit(SiphonLife);
    in.ready &= ~Bit(Conflagrate);
    CHECK(Pick(in) == ShadowBolt);
    in.in_combat = true;
    CHECK(Pick(in) == ShadowBolt);
}

TEST_CASE("LazyLock module: An enemy hitting the warlock in melee: Death Coil, then Fear", "[LazyLock]")
{
    Input in = Fresh();
    in.target_close = true;
    CHECK(Pick(in) == DeathCoil);
    in.ready &= ~Bit(DeathCoil);
    CHECK(Pick(in) == Fear);
    in.target_feared = true;   // running: back to the rotation
    CHECK(Pick(in) == AmplifyCurse);
}

TEST_CASE("LazyLock module: Two or more in melee get Howl of Terror before Fear", "[LazyLock]")
{
    Input in = Fresh();
    in.target_close = true;
    in.attackers_close = 2;
    in.ready &= ~Bit(DeathCoil);
    CHECK(Pick(in) == HowlOfTerror);
    in.ready &= ~Bit(HowlOfTerror);
    CHECK(Pick(in) == Fear);
}

TEST_CASE("LazyLock module: No Fear on a boss or on a mob in a dungeon; a player in a dungeon still", "[LazyLock]")
{
    Input in = Fresh();
    in.target_close = true;
    in.ready &= ~Bit(DeathCoil);
    in.target_boss = true;
    CHECK(Pick(in) != Fear);
    in.target_boss = false;
    in.fear_safe = false;
    CHECK(Pick(in) != Fear);
    CHECK(Pick(in) != HowlOfTerror);
    in.target_player = true;
    CHECK(Pick(in) == Fear);
}

TEST_CASE("LazyLock module: A far enemy is not feared", "[LazyLock]")
{
    Input in = Fresh();
    in.ready &= ~Bit(DeathCoil);
    CHECK(Pick(in) == AmplifyCurse);
}

TEST_CASE("LazyLock module: Both trinkets go whenever ready on a long fight once the DoTs are up, before the racial", "[LazyLock]")
{
    Input in = Fresh();
    in.known |= Bit(Trinket1) | Bit(Trinket2);
    in.ready |= Bit(Trinket1) | Bit(Trinket2) | Bit(Racial);
    in.on_target = Bit(BaneOfAgony) | Bit(Corruption) | Bit(Immolate) | Bit(SiphonLife);
    CHECK(Pick(in) == Trinket1);
    in.ready &= ~Bit(Trinket1);
    CHECK(Pick(in) == Trinket2);
    in.ready &= ~Bit(Trinket2);
    CHECK(Pick(in) == Racial);
    in.ready |= Bit(Trinket1);
    in.target_hp_pct = 40;   // nearly dead: save them
    CHECK(Pick(in) != Trinket1);
    in.target_player = true; // a player always gets them, after the curse a player gets
    CHECK(Pick(in) == CurseOfElements);
    in.on_target |= Bit(CurseOfElements);
    CHECK(Pick(in) == Trinket1);
}

TEST_CASE("LazyLock module: Trinkets, racial and Amplify Curse cost no global cooldown", "[LazyLock]")
{
    CHECK(OffGlobalCooldown(Trinket1));
    CHECK(OffGlobalCooldown(Trinket2));
    CHECK(OffGlobalCooldown(Racial));
    CHECK(OffGlobalCooldown(AmplifyCurse));
    CHECK_FALSE(OffGlobalCooldown(ShadowBolt));
    CHECK_FALSE(OffGlobalCooldown(DeathCoil));
}

TEST_CASE("LazyLock module: No target: upkeep only", "[LazyLock]")
{
    Input in = Fresh();
    in.has_target = false;
    CHECK(Pick(in) == None);
    in.armor_up = false;
    CHECK(Pick(in) == DemonArmor);
    in.armor_up = true;
    in.has_pet = false;
    in.in_combat = false;
    CHECK(Pick(in) == SummonVoidwalker);
}

TEST_CASE("LazyLock module: A target out of range gets nothing", "[LazyLock]")
{
    Input in = Fresh();
    in.target_in_range = false;
    CHECK(Pick(in) == None);
}

TEST_CASE("LazyLock module: The wand only when Shadow Bolt cannot be cast", "[LazyLock]")
{
    Input in = Fresh();
    in.wand_equipped = true;
    in.on_target = Bit(BaneOfAgony) | Bit(Corruption) | Bit(Immolate) | Bit(SiphonLife);
    in.ready &= ~Bit(Conflagrate);
    in.hp_pct = 45;   // too hurt to Life Tap
    in.mana_pct = 30;
    CHECK(Pick(in) == ShadowBolt);   // low mana alone does not send a warlock to the wand
    in.blocked = Bit(ShadowBolt);    // the server refused it: no mana
    CHECK(Pick(in) == Wand);
    in.wand_shooting = true;
    CHECK(Pick(in) == None);
}

TEST_CASE("LazyLock module: The global cooldown never turns into a wand shot", "[LazyLock]")
{
    Input in = Fresh();
    in.wand_equipped = true;
    in.gcd = true;
    in.ready &= ~Bit(ShadowBolt);
    CHECK(Pick(in) == None);
}

TEST_CASE("LazyLock module: A pet that cannot be summoned does not hold the upkeep back", "[LazyLock]")
{
    Input in = Fresh();
    in.has_target = false;
    in.has_pet = false;
    in.in_combat = false;
    in.soul_shards = 0;
    CHECK(Pick(in) == SummonVoidwalker);
    in.blocked = Bit(SummonVoidwalker);   // refused for want of a shard
    CHECK(Pick(in) == None);
    in.has_target = true;          // an enemy selected fights as usual
    CHECK(Pick(in) == AmplifyCurse);
}

TEST_CASE("LazyLock module: A refused dot is skipped and the list moves on", "[LazyLock]")
{
    Input in = Fresh();
    in.on_target = Bit(BaneOfAgony);
    in.blocked = Bit(Corruption);
    CHECK(Pick(in) == Immolate);
}

TEST_CASE("LazyLock module: The reason of the choice is reported", "[LazyLock]")
{
    Input in = Fresh();
    char const* why = nullptr;
    CHECK(Pick(in, &why) == AmplifyCurse);
    CHECK(std::string(why) == "before Bane of Agony");
    in.has_target = false;
    CHECK(Pick(in, &why) == None);
    CHECK(std::string(why) == "no target");
}

TEST_CASE("LazyLock module: Without a wand Shadow Bolt goes on to 5 percent mana", "[LazyLock]")
{
    Input in = Fresh();
    in.on_target = Bit(BaneOfAgony) | Bit(Corruption) | Bit(Immolate) | Bit(SiphonLife);
    in.ready &= ~Bit(Conflagrate);
    in.hp_pct = 45;   // too hurt to Life Tap
    in.mana_pct = 12;
    CHECK(Pick(in) == ShadowBolt);
    in.mana_pct = 3;
    CHECK(Pick(in) == None);
}
