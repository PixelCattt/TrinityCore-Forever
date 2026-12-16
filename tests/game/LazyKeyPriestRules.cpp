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
// A level 60 priest knowing the trainer spells and the given talents, everything ready, buffed, in combat with a fresh target at
// range (not on the priest), full health and mana.
Input Priest(std::vector<uint32_t> talents, std::array<int, 3> points, Role role = Role::Dps)
{
    Input in;
    in.cls = kPriest;
    in.role = role;
    in.known = { Shoot, Smite, ShadowWordPain, MindBlast, PowerWordShield, Renew, LesserHeal, Heal, FlashHeal, GreaterHeal, InnerFire,
                 PowerWordFortitude, HolyFire, PrayerOfHealing, PsychicScream, DevouringPlague, ShadowWordDeath };
    in.known.insert(in.known.end(), talents.begin(), talents.end());
    in.ready = Spells(kPriest);
    in.points = points;
    in.tree = int(std::max_element(points.begin(), points.end()) - points.begin()) + 1;
    in.in_combat = true;
    in.has_target = true;
    in.target_in_range = true;
    in.on_self = { PowerWordFortitude, InnerFire };
    return in;
}

// Wowhead Forever's Shadow builds (raid 15/3/33, dungeon 13/0/38, PvP 16/3/32), in Shadowform.
Input ShadowRaid()
{
    Input in = Priest({ Shadowform, Darkness, VampiricEmbrace, ShadowWeaving, MindFlay, ImprovedShadowWordPain, ImprovedMindBlast, ShadowFocus },
                      { 15, 3, 33 });
    in.form = Form::Shadow;
    return in;
}

void Drop(std::vector<uint32_t>& v, uint32_t id) { v.erase(std::remove(v.begin(), v.end(), id), v.end()); }
}

TEST_CASE("LazyKey priest: the Shadow builds and a levelling Shadow priest play the Shadow list, a Holy priest the Smite list", "[LazyKey]")
{
    CHECK(PriestShadowBuild(ShadowRaid()));
    CHECK(PriestShadowBuild(Priest({ Shadowform, MindFlay, VampiricEmbrace, SpiritTap }, { 13, 0, 38 })));
    CHECK(PriestShadowBuild(Priest({ Shadowform, MindFlay, VampiricEmbrace, Silence, Blackout }, { 16, 3, 32 })));
    CHECK(PriestShadowBuild(Priest({ SpiritTap }, { 0, 0, 5 })));            // levelling, before Mind Flay
    CHECK(PriestShadowBuild(Priest({ ShadowFocus }, { 11, 0, 5 })));         // a marker beats the deeper Discipline tree
    CHECK_FALSE(PriestShadowBuild(Priest({}, { 31, 20, 0 })));
    Input holy = Priest({}, { 31, 20, 0 });
    holy.on_target = { ShadowWordPain };
    holy.mana_pct = 10;                                                      // no Mind Blast, no Holy Fire
    CHECK(Pick(holy).spell == Smite);
    Input none = Priest({}, { 0, 0, 0 });
    none.tree = 0;
    CHECK(Pick(none).spell == ShadowWordPain);
}

TEST_CASE("LazyKey priest: Shadow keeps Pain and Plague, then Mind Blast, Death, Vampiric Embrace, Mind Flay", "[LazyKey]")
{
    Input in = ShadowRaid();
    CHECK(Pick(in).spell == ShadowWordPain);
    in.on_target.push_back(ShadowWordPain);
    CHECK(Pick(in).spell == DevouringPlague);
    in.on_target.push_back(DevouringPlague);
    CHECK(Pick(in).spell == MindBlast);
    Drop(in.ready, MindBlast);
    CHECK(Pick(in).spell == ShadowWordDeath);
    Drop(in.ready, ShadowWordDeath);
    CHECK(Pick(in).spell == VampiricEmbrace);
    in.on_target.push_back(VampiricEmbrace);
    CHECK(Pick(in).spell == MindFlay);
    // Never the Holy filler in the Shadow list.
    Drop(in.ready, MindFlay);
    CHECK(Pick(in).spell != Smite);
    CHECK(Pick(in).spell != HolyFire);
}

TEST_CASE("LazyKey priest: Shadow opens with Mind Blast; no Plague or Embrace on a dying trash mob", "[LazyKey]")
{
    Input in = ShadowRaid();
    in.in_combat = false;
    CHECK(Pick(in).spell == MindBlast);
    in.in_combat = true;
    in.target_hp_pct = 20;
    CHECK(Pick(in).spell == MindBlast);                 // no Pain under 25 %, no Plague on a short fight
    in.target_elite = true;
    CHECK(Pick(in).spell == DevouringPlague);
    in.target_boss = true;
    CHECK(Pick(in).spell == ShadowWordPain);
}

TEST_CASE("LazyKey priest: Shadow Word: Death waits while its backlash could kill", "[LazyKey]")
{
    Input in = ShadowRaid();
    in.on_target = { ShadowWordPain, DevouringPlague, VampiricEmbrace };
    Drop(in.ready, MindBlast);
    in.hp_pct = 35;
    in.target_on_me = false;
    CHECK(Pick(in).spell == MindFlay);
    in.hp_pct = 80;
    CHECK(Pick(in).spell == ShadowWordDeath);
}

TEST_CASE("LazyKey priest: Mind Flay needs 15 % mana, the wand below 10 %; Mind Flay is never clipped", "[LazyKey]")
{
    Input in = ShadowRaid();
    in.on_target = { ShadowWordPain, DevouringPlague, VampiricEmbrace };
    Drop(in.ready, MindBlast);
    Drop(in.ready, ShadowWordDeath);
    in.wand = true;
    in.mana_pct = 12;
    CHECK(Pick(in).spell == Shoot);                     // nothing else: the wand
    in.mana_pct = 5;
    CHECK(Pick(in).spell == Shoot);
    in.mana_pct = 100;
    in.casting = true;
    in.channeling = MindFlay;
    in.ready = Spells(kPriest);
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey priest: Out of combat the buffs go up, in Shadowform too; a damage priest takes Shadowform, a healer does not", "[LazyKey]")
{
    Input in = ShadowRaid();
    in.in_combat = false;
    in.has_target = false;
    in.on_self.clear();
    CHECK(Pick(in).spell == PowerWordFortitude);
    in.on_self.push_back(PowerWordFortitude);
    CHECK(Pick(in).spell == InnerFire);
    in.on_self.push_back(InnerFire);
    CHECK(Pick(in).spell == 0);
    in.form = Form::None;
    CHECK(Pick(in).spell == Shadowform);
    in.role = Role::Heal;
    in.has_healee = true;
    in.healee_is_self = true;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey priest: interrupt with Silence, shield when hit", "[LazyKey]")
{
    Input in = ShadowRaid();
    in.known.push_back(Silence);
    in.target_casting = true;
    CHECK(Pick(in).spell == Silence);
    in.target_casting = false;
    in.hp_pct = 45;
    in.target_on_me = true;
    CHECK(Pick(in).spell == PowerWordShield);
}

TEST_CASE("LazyKey priest: never starts the wand in a global cooldown's gap, only once nothing else will come", "[LazyKey]")
{
    Input in = ShadowRaid();
    in.on_target = { ShadowWordPain, DevouringPlague, VampiricEmbrace };
    in.wand = true;
    in.ready = { Shoot };   // every spell waits for the global cooldown after a Mind Flay (the wand has none)
    in.on_gcd = true;
    CHECK(Pick(in).spell == 0);
    in.on_gcd = false;      // nothing will come (no spell is on the global cooldown): the wand
    CHECK(Pick(in).spell == Shoot);
    in.on_gcd = true;       // out of mana: the wand at once, as before
    in.mana_pct = 5;
    CHECK(Pick(in).spell == Shoot);
}
