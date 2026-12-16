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

// A level 60 paladin with every spell of its rules known and ready, in combat with a fresh normal target in melee that attacks
// someone else, full mana, nobody hurt, nothing around but the target.
Input Fresh()
{
    Input in;
    in.cls = kPaladin;
    in.known = Spells(kPaladin);
    in.ready = Spells(kPaladin);
    in.usable = Spells(kPaladin);
    in.in_combat = true;
    in.has_target = true;
    in.target_in_melee = true;
    in.target_in_range = true;
    in.target_attacking = true;
    in.enemies_close = 1;
    in.enemies_near_target = 1;
    in.swing_left_ms = 500;
    in.has_healee = true;
    in.healee_is_self = true;
    return in;
}

std::initializer_list<uint32_t> const kShockTalents = { Id::HolyShock, Id::DivineFavor, Id::ConsecratedGround, Id::OathOfLight };

// The Unsealed Wrath build (12/8/31): no Holy Shock talents.
Input UwBuild() { Input in = Fresh(); DropAll(in.known, kShockTalents); in.points = { 12, 8, 31 }; in.tree = 3; return in; }
// Shockadin PvE (23/0/28): Holy Shock, Divine Favor, Consecrated Ground, Seal of Command too; no Unsealed Wrath.
Input ShockBuild() { Input in = Fresh(); DropAll(in.known, { Id::UnsealedWrath, Id::OathOfLight }); in.points = { 23, 0, 28 }; in.tree = 3; return in; }
// Shockadin PvP (21/0/30): Oath of Light, no Consecrated Ground.

Input WithTalents(std::initializer_list<uint32_t> talents, std::array<int, 3> points, int tree)
{
    Input in = Fresh();
    in.known = { Id::SealOfRighteousness, Id::SealOfTheCrusader, Id::Judgement, Id::HolyLight, Id::FlashOfLight, Id::Consecration,
                 Id::Exorcism, Id::HammerOfWrath, Id::HammerOfJustice, Id::BlessingOfMight, Id::BlessingOfWisdom, Id::DevotionAura,
                 Id::RetributionAura, Id::DivineShield, Id::LayOnHands, Id::HolyStrike };
    in.known.insert(in.known.end(), talents);
    in.points = points;
    in.tree = tree;
    return in;
}
}

TEST_CASE("LazyKey paladin: each Wowhead Forever Retribution build is chosen by its own talents, hybrids included", "[LazyKey][LazyKeyPaladin]")
{
    using namespace Id;
    // Unsealed Wrath 12/8/31 (PvE, dungeon, PvP): a hybrid with Holy and Protection points, still its own list.
    CHECK(PaladinBuildOf(WithTalents({ UnsealedWrath, SealOfCommand }, { 12, 8, 31 }, 3)) == PaladinBuild::UnsealedWrath);
    // Shockadin PvE 23/0/28: most points in Retribution, but Holy Shock and Consecrated Ground make it a Shockadin.
    CHECK(PaladinBuildOf(WithTalents({ HolyShock, DivineFavor, ConsecratedGround, SealOfCommand }, { 23, 0, 28 }, 3)) == PaladinBuild::Shockadin);
    // Shockadin PvP 21/0/30: Oath of Light, no Consecrated Ground: no list of its own, the Shockadin one.
    CHECK(PaladinBuildOf(WithTalents({ HolyShock, DivineFavor, OathOfLight, SealOfCommand }, { 21, 0, 30 }, 3)) == PaladinBuild::Shockadin);
    // Levelling: no capstone and no Holy Shock yet, the tree decides.
    CHECK(PaladinBuildOf(WithTalents({ SealOfCommand }, { 0, 0, 20 }, 3)) == PaladinBuild::UnsealedWrath);
    CHECK(PaladinBuildOf(WithTalents({}, { 15, 0, 5 }, 1)) == PaladinBuild::Shockadin);
    CHECK(PaladinBuildOf(WithTalents({}, { 0, 0, 0 }, 0)) == PaladinBuild::UnsealedWrath);
}

TEST_CASE("LazyKey paladin: Unsealed Wrath keeps Command, judges, Hammer of Wrath, Holy Strike, the Echo swap, Exorcism", "[LazyKey][LazyKeyPaladin]")
{
    Input in = UwBuild();
    CHECK(Pick(in).spell == Id::SealOfCommand);
    in.on_self = { Id::SealOfCommand };
    CHECK(Pick(in).spell == Id::Judgement);
    CHECK(OffGlobalCooldown(Id::Judgement));
    Drop(in.ready, Id::Judgement);
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::HammerOfWrath);
    in.target_hp_pct = 60;
    CHECK(Pick(in).spell == Id::HolyStrike);
    in.echo_stacks = 3;
    CHECK(Pick(in).spell == Id::HolyStrike);                 // the swap comes after Holy Strike
    Drop(in.ready, Id::HolyStrike);
    CHECK(Pick(in).spell == Id::SealOfRighteousness);
    in.on_self = { Id::SealOfRighteousness };
    in.target_undead_or_demon = true;
    CHECK(Pick(in).spell == Id::Exorcism);                   // Righteousness kept until its swing spends the Echoes
    in.echo_stacks = 0;
    CHECK(Pick(in).spell == Id::SealOfCommand);
}

TEST_CASE("LazyKey paladin: Unsealed Wrath spends fewer Echoes on a dying target, none without the talent", "[LazyKey][LazyKeyPaladin]")
{
    Input in = UwBuild();
    in.on_self = { Id::SealOfCommand };
    DropAll(in.ready, { Id::Judgement, Id::HolyStrike, Id::HammerOfWrath });
    in.echo_stacks = 1;
    CHECK(Pick(in).spell == 0);
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::SealOfRighteousness);
    in.target_hp_pct = 2;
    CHECK(Pick(in).spell == 0);                         // dead before the swing (live test 2026-12-06)
    in.target_hp_pct = 15;
    Drop(in.known, Id::UnsealedWrath);
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey paladin: Unsealed Wrath Consecrates with three around and mana to spare, not on one", "[LazyKey][LazyKeyPaladin]")
{
    Input in = UwBuild();
    in.on_self = { Id::SealOfCommand };
    Drop(in.ready, Id::Judgement);
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::HammerOfWrath);
    in.enemies_close = 3;
    CHECK(Pick(in).spell == Id::Consecration);               // AoE: just after Judgement, before Hammer of Wrath
    in.mana_pct = 25;
    CHECK(Pick(in).spell == Id::HammerOfWrath);              // mana low: Consecration goes first
}

TEST_CASE("LazyKey paladin: a levelling Retribution paladin seals Righteousness before Command is talented", "[LazyKey][LazyKeyPaladin]")
{
    Input in = WithTalents({}, { 0, 0, 12 }, 3);
    CHECK(Pick(in).spell == Id::SealOfRighteousness);
    in.on_self = { Id::SealOfRighteousness };
    CHECK(Pick(in).spell == Id::Judgement);
    Drop(in.ready, Id::Judgement);
    CHECK(Pick(in).spell == Id::HolyStrike);
    Drop(in.ready, Id::HolyStrike);
    in.enemies_close = 2;
    CHECK(Pick(in).spell == 0);                              // no Consecration while levelling on two
}

TEST_CASE("LazyKey paladin: both builds open a lasting target with a judged Seal of the Crusader", "[LazyKey][LazyKeyPaladin]")
{
    for (Input in : { UwBuild(), ShockBuild() })
    {
        in.target_elite = true;
        CHECK(Pick(in).spell == Id::SealOfTheCrusader);
        in.on_self = { Id::SealOfTheCrusader };
        CHECK(Pick(in).spell == Id::Judgement);
        in.crusader_judged = true;
        uint32_t const seal = PaladinBuildOf(in) == PaladinBuild::UnsealedWrath ? Id::SealOfCommand : Id::SealOfRighteousness;
        CHECK(Pick(in).spell == seal);
    }
}

TEST_CASE("LazyKey paladin: Shockadin keeps Righteousness, judges, Consecrates on cooldown, Holy Strikes, Divine Favor then Holy Shock", "[LazyKey][LazyKeyPaladin]")
{
    Input in = ShockBuild();
    in.on_self = { Id::SealOfCommand };
    CHECK(Pick(in).spell == Id::SealOfRighteousness);        // never Command, though it is talented
    in.on_self = { Id::SealOfRighteousness };
    CHECK(Pick(in).spell == Id::Judgement);
    Drop(in.ready, Id::Judgement);
    CHECK(Pick(in).spell == Id::Consecration);               // one enemy: Consecrated Ground still wants it
    Drop(in.ready, Id::Consecration);
    CHECK(Pick(in).spell == Id::HolyStrike);
    Drop(in.ready, Id::HolyStrike);
    CHECK(Pick(in).spell == Id::DivineFavor);
    CHECK(OffGlobalCooldown(Id::DivineFavor));
    in.on_self.push_back(Id::DivineFavor);
    CHECK(Pick(in).spell == Id::HolyShock);
    Drop(in.ready, Id::HolyShock);
    in.target_undead_or_demon = true;
    CHECK(Pick(in).spell == Id::Exorcism);
}

TEST_CASE("LazyKey paladin: Shockadin Holy Shocks out of melee and saves Consecration when mana runs low", "[LazyKey][LazyKeyPaladin]")
{
    Input in = ShockBuild();
    in.on_self = { Id::SealOfRighteousness, Id::DivineFavor };
    in.target_in_melee = false;
    CHECK(Pick(in).spell == Id::HolyShock);
    in.target_in_melee = true;
    Drop(in.ready, Id::Judgement);
    in.mana_pct = 20;
    CHECK(Pick(in).spell == Id::HolyStrike);
}

TEST_CASE("LazyKey paladin: Shockadin's Hammer of Wrath waits for a swing", "[LazyKey][LazyKeyPaladin]")
{
    Input in = ShockBuild();
    in.on_self = { Id::SealOfRighteousness };
    DropAll(in.ready, { Id::Judgement, Id::Consecration, Id::HolyStrike, Id::HolyShock, Id::DivineFavor });
    in.target_hp_pct = 15;
    in.swing_left_ms = 300;                                  // a swing about to land: don't reset it
    CHECK(Pick(in).spell == 0);
    in.swing_left_ms = 2500;
    CHECK(Pick(in).spell == Id::HammerOfWrath);

}

TEST_CASE("LazyKey paladin: no build casts the other's signature spell", "[LazyKey][LazyKeyPaladin]")
{
    Input in = Fresh();                                      // everything known and ready
    for (int hp : { 80, 15 })
        for (int echoes : { 0, 3 })
            for (int close : { 1, 4 })
            {
                in.target_hp_pct = hp;
                in.echo_stacks = echoes;
                in.enemies_close = close;
                for (auto const& self : { std::vector<uint32_t>{}, std::vector<uint32_t>{ Id::SealOfCommand }, std::vector<uint32_t>{ Id::SealOfRighteousness } })
                {
                    in.on_self = self;
                    uint32_t const uw = UnsealedWrathDps(in).spell;
                    CHECK((uw != Id::HolyShock && uw != Id::DivineFavor));
                    CHECK(ShockadinDps(in).spell != Id::SealOfCommand);
                }
            }
}

TEST_CASE("LazyKey paladin: out of combat Blessing of Might and Retribution Aura; a healer fights with its build's list", "[LazyKey][LazyKeyPaladin]")
{
    Input in = UwBuild();
    in.in_combat = false;
    CHECK(Pick(in).spell == Id::BlessingOfMight);
    in.on_self = { Id::BlessingOfMight };
    CHECK(Pick(in).spell == Id::RetributionAura);

    Input heal = ShockBuild();
    heal.role = Role::Heal;
    heal.on_self = { Id::SealOfCommand };
    CHECK(Pick(heal).spell == Id::SealOfRighteousness);      // nobody hurt: fights as a Shockadin
}
