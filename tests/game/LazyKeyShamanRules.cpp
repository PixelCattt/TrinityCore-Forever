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

// A level 60 shaman of one talent build: the build markers given are known (the other markers not), every other spell known and
// ready, in combat with a target in melee that is not casting, full mana, nobody hurt. The target is at 40 %: not a long fight, so
// Lightning Mastery, Rage of the Farseer and the single-target totems stay out of the order tests.
Input ShamanOf(std::initializer_list<uint32_t> markers, int ele, int enh, int resto, Role role = Role::Dps)
{
    Input in;
    in.cls = kShaman;
    in.role = role;
    in.known = Spells(kShaman);
    in.ready = Spells(kShaman);
    for (uint32_t m : { Id::LightningMastery, Id::LightningOverload, Id::CallOfThunder, Id::Stormstrike, Id::MaelstromWeapon,
                        Id::RageOfTheFarseer, Id::ManaTideTotem, Id::WaterShield, Id::ShamanSwiftness })
        Drop(in.known, m);
    for (uint32_t m : markers)
        in.known.push_back(m);
    in.points = { ele, enh, resto };
    in.tree = ele + enh + resto == 0 ? 0 : ele >= enh && ele >= resto ? 1 : enh >= resto ? 2 : 3;
    in.in_combat = true;
    in.has_target = true;
    in.target_in_melee = true;
    in.target_in_range = true;
    in.target_distance = 0;
    in.target_on_me = true;
    in.target_attacking = true;
    in.target_hp_pct = 40;
    in.enemies_near_target = 1;
    in.enemies_close = 1;
    in.has_healee = true;
    in.healee_is_self = true;
    in.healee_hp_pct = 100;
    return in;
}

Input Elemental() { return ShamanOf({ Id::LightningMastery, Id::LightningOverload, Id::CallOfThunder, Id::ManaTideTotem, Id::WaterShield }, 31, 4, 16); }
Input EnhancementRaid() { return ShamanOf({ Id::Stormstrike, Id::MaelstromWeapon, Id::RageOfTheFarseer }, 17, 34, 0); }
Input EnhancementDungeon() { return ShamanOf({ Id::Stormstrike, Id::MaelstromWeapon }, 17, 26, 8); }
}

TEST_CASE("LazyKey shaman: every guide build's talents pick its list", "[LazyKey]")
{
    using B = ShamanBuild;
    CHECK(ShamanBuildOf(Elemental()) == B::Elemental);                                                       // 31/4/16
    CHECK(ShamanBuildOf(ShamanOf({ Id::LightningMastery, Id::LightningOverload, Id::CallOfThunder }, 32, 11, 8)) == B::Elemental);
    CHECK(ShamanBuildOf(ShamanOf({ Id::LightningOverload, Id::CallOfThunder, Id::ShamanSwiftness, Id::ManaTideTotem, Id::WaterShield },
        30, 0, 21)) == B::Elemental);                                                                         // PvP Ele/Resto hybrid
    CHECK(ShamanBuildOf(ShamanOf({ Id::LightningMastery, Id::LightningOverload, Id::CallOfThunder, Id::Stormstrike }, 33, 18, 0))
        == B::Elemental);                                                                                     // PvP Stormcaller: Elemental's list
    CHECK(ShamanBuildOf(EnhancementRaid()) == B::EnhancementRaid);                                            // 17/34/0
    CHECK(ShamanBuildOf(EnhancementDungeon()) == B::EnhancementDungeon);                                      // 17/26/8
    CHECK(ShamanBuildOf(ShamanOf({ Id::Stormstrike }, 18, 26, 7)) == B::EnhancementDungeon);                  // PvP Control
    CHECK(ShamanBuildOf(ShamanOf({ Id::Stormstrike, Id::ShamanSwiftness, Id::WaterShield }, 0, 19, 32)) == B::EnhancementDungeon); // Sustain
    // Levelling, no marker yet: the deepest tree; an Enhancement build before Rage of the Farseer stays on the raid list.
    CHECK(ShamanBuildOf(ShamanOf({ Id::Stormstrike, Id::MaelstromWeapon }, 10, 30, 0)) == B::EnhancementRaid);
    CHECK(ShamanBuildOf(ShamanOf({}, 0, 15, 0)) == B::EnhancementRaid);
    CHECK(ShamanBuildOf(ShamanOf({}, 15, 0, 0)) == B::Elemental);
    CHECK(ShamanBuildOf(ShamanOf({}, 0, 0, 0)) == B::Elemental);
    CHECK(ShamanMeleeBuild(EnhancementDungeon()));
    CHECK_FALSE(ShamanMeleeBuild(Elemental()));
}

TEST_CASE("LazyKey shaman: Elemental interrupts, drops Searing Totem, keeps Flame Shock, then Chain Lightning and Lightning Bolt", "[LazyKey]")
{
    Input in = Elemental();
    in.target_in_melee = false;
    in.target_distance = 15;
    in.target_hp_pct = 100;
    Drop(in.ready, Id::LightningMastery);
    in.target_casting = true;
    CHECK(Pick(in).spell == Id::EarthShock);
    in.target_casting = false;
    CHECK(Pick(in).spell == Id::SearingTotem);
    in.totems.push_back(Id::SearingTotem);
    CHECK(Pick(in).spell == Id::FlameShock);
    in.on_target.push_back(Id::FlameShock);
    CHECK(Pick(in).spell == Id::ChainLightning);
    in.mana_pct = 45;                                   // optional Chain Lightning only with mana to spare
    CHECK(Pick(in).spell == Id::LightningBolt);
    in.on_self.push_back(Id::ShamanClearcasting);       // a free one
    CHECK(Pick(in).spell == Id::ChainLightning);
    in.on_self = { Id::LightningMastery };              // not under Lightning Mastery
    in.mana_pct = 100;
    CHECK(Pick(in).spell == Id::LightningBolt);
    CHECK(Pick(in).spell != Id::Stormstrike);
}

TEST_CASE("LazyKey shaman: Elemental casts Lightning Mastery after Flame Shock on a long fight, not on dying trash", "[LazyKey]")
{
    Input in = Elemental();
    in.target_in_melee = false;
    in.target_distance = 25;                            // out of Searing Totem's reach
    in.target_hp_pct = 100;
    CHECK(Pick(in).spell == Id::FlameShock);
    in.on_target.push_back(Id::FlameShock);
    CHECK(Pick(in).spell == Id::LightningMastery);
    CHECK(OffGlobalCooldown(Id::LightningMastery));
    in.target_hp_pct = 40;
    CHECK(Pick(in).spell == Id::ChainLightning);
    in.mana_pct = 35;
    CHECK(Pick(in).spell == Id::ManaTideTotem);
}

TEST_CASE("LazyKey shaman: Elemental on a pack: Magma Totem, Lightning Mastery, Chain Lightning, Fire Nova, then Flame Shock", "[LazyKey]")
{
    Input in = Elemental();
    in.enemies_near_target = 3;
    in.enemies_close = 3;
    CHECK(Pick(in).spell == Id::MagmaTotem);
    in.totems.push_back(Id::MagmaTotem);
    CHECK(Pick(in).spell == Id::LightningMastery);
    Drop(in.ready, Id::LightningMastery);
    CHECK(Pick(in).spell == Id::ChainLightning);
    Drop(in.ready, Id::ChainLightning);
    CHECK(Pick(in).spell == Id::FireNova);
    Drop(in.ready, Id::FireNova);
    CHECK(Pick(in).spell == Id::FlameShock);
    in.enemies_near_target = 1;
    in.enemies_close = 1;
    in.totems.clear();
    in.ready = Spells(kShaman);
    Drop(in.ready, Id::LightningMastery);
    Drop(in.ready, Id::SearingTotem);
    CHECK(Pick(in).spell == Id::FlameShock);            // one target: no Magma Totem, no Fire Nova
}

TEST_CASE("LazyKey shaman: the PvP Stormcaller plays the Elemental list, no Stormstrike", "[LazyKey]")
{
    Input in = ShamanOf({ Id::LightningMastery, Id::LightningOverload, Id::CallOfThunder, Id::Stormstrike }, 33, 18, 0);
    in.on_target.push_back(Id::FlameShock);
    in.totems.push_back(Id::SearingTotem);
    CHECK(Pick(in).spell != Id::Stormstrike);
    in.target_in_melee = false;
    in.target_distance = 25;
    CHECK(Pick(in).spell == Id::ChainLightning);
}
TEST_CASE("LazyKey shaman: Enhancement raid: totem, Flame Shock, Stormstrike, five-stack Lightning Bolt, Earth Shock, Fire Nova", "[LazyKey]")
{
    Input in = EnhancementRaid();
    in.target_hp_pct = 100;
    Drop(in.ready, Id::RageOfTheFarseer);
    CHECK(Pick(in).spell == Id::MagmaTotem);
    Drop(in.known, Id::MagmaTotem);                     // before level 26: Searing Totem
    CHECK(Pick(in).spell == Id::SearingTotem);
    in.totems.push_back(Id::SearingTotem);
    CHECK(Pick(in).spell == Id::FlameShock);
    in.on_target.push_back(Id::FlameShock);
    CHECK(Pick(in).spell == Id::Stormstrike);
    Drop(in.ready, Id::Stormstrike);
    in.self_auras.push_back({ Id::MaelstromWeaponAura, 4, 20000 });
    CHECK(Pick(in).spell == Id::EarthShock);            // four stacks: no bolt
    in.self_auras = { { Id::MaelstromWeaponAura, 5, 20000 } };
    CHECK(Pick(in).spell == Id::LightningBolt);
    in.self_auras.clear();
    Drop(in.ready, Id::EarthShock);
    CHECK(Pick(in).spell == Id::FireNova);
    in.mana_pct = 40;                                   // Fire Nova as a filler only with mana to spare
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey shaman: Enhancement raid uses Rage of the Farseer and Strength of Earth on bosses, not on trash", "[LazyKey]")
{
    Input in = EnhancementRaid();
    in.totems.push_back(Id::MagmaTotem);
    in.on_target.push_back(Id::FlameShock);
    Drop(in.ready, Id::Stormstrike);
    CHECK(Pick(in).spell == Id::EarthShock);
    in.target_boss = true;
    CHECK(Pick(in).spell == Id::RageOfTheFarseer);
    CHECK(OffGlobalCooldown(Id::RageOfTheFarseer));
    Drop(in.ready, Id::RageOfTheFarseer);
    CHECK(Pick(in).spell == Id::StrengthOfEarthTotem);
}

TEST_CASE("LazyKey shaman: Enhancement on a pack keeps Magma Totem and Fire Nova first", "[LazyKey]")
{
    Input in = EnhancementDungeon();
    in.enemies_close = 3;
    in.enemies_near_target = 3;
    CHECK(Pick(in).spell == Id::MagmaTotem);
    in.totems.push_back(Id::MagmaTotem);
    CHECK(Pick(in).spell == Id::FireNova);
    Drop(in.ready, Id::FireNova);
    CHECK(Pick(in).spell == Id::FlameShock);
}

TEST_CASE("LazyKey shaman: Enhancement dungeon never hard-casts Lightning Bolt and has no Rage of the Farseer", "[LazyKey]")
{
    Input in = EnhancementDungeon();
    in.target_boss = true;
    in.totems = { Id::MagmaTotem, Id::StrengthOfEarthTotem };
    in.on_target.push_back(Id::FlameShock);
    Drop(in.ready, Id::Stormstrike);
    in.self_auras.push_back({ Id::MaelstromWeaponAura, 5, 20000 });
    CHECK(Pick(in).spell == Id::EarthShock);
    Drop(in.ready, Id::EarthShock);
    CHECK(Pick(in).spell == Id::FireNova);
    Drop(in.ready, Id::FireNova);
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey shaman: Enhancement out of melee shocks a fresh target and waits otherwise", "[LazyKey]")
{
    Input in = EnhancementRaid();
    in.target_in_melee = false;
    in.target_distance = 15;
    CHECK(Pick(in).spell == Id::FlameShock);
    in.on_target.push_back(Id::FlameShock);
    CHECK(Pick(in).spell == 0);
    in.target_distance = 25;
    in.on_target.clear();
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey shaman: out of combat casters keep Water Shield and Flametongue, Enhancement Lightning Shield and Windfury", "[LazyKey]")
{
    Input ele = Elemental();
    ele.in_combat = false;
    ele.has_target = false;
    CHECK(Pick(ele).spell == Id::WaterShield);
    ele.on_self.push_back(Id::WaterShield);
    CHECK(Pick(ele).spell == Id::FlametongueWeapon);
    ele.weapon_imbued = true;
    CHECK(Pick(ele).spell == 0);

    Input enh = EnhancementRaid();
    enh.in_combat = false;
    enh.has_target = false;
    enh.known.push_back(Id::WaterShield);
    CHECK(Pick(enh).spell == Id::LightningShield);
    enh.on_self.push_back(Id::LightningShield);
    CHECK(Pick(enh).spell == Id::WindfuryWeapon);
}

TEST_CASE("LazyKey shaman: a healer heals first and, with nobody hurt, fights with its build's list", "[LazyKey]")
{
    Input in = ShamanOf({ Id::Stormstrike, Id::ShamanSwiftness, Id::WaterShield }, 0, 19, 32, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 60;
    in.hurt_count = 3;
    CHECK(Pick(in).spell == Id::ChainHeal);
    in.hurt_count = 0;
    in.healee_hp_pct = 100;
    in.on_target.push_back(Id::FlameShock);
    CHECK(Pick(in).spell == Id::Stormstrike);
}
