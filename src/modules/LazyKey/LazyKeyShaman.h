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

// LazyKey rules of the shaman (see LazyKeyRules.h): its spell ids, the spells the caller gathers facts for, and the rotation.
// Healing is LazyKeyHeal.h's (a Restoration shaman, or `.lazy heal`); with nobody hurt the healer fights with its build's list.
//
// One damage list per build of the Wowhead Forever talent guides, chosen by the talents that build takes (ShamanBuildOf):
//   Elemental      31/4/16 (raid and dungeon, Mana Tide), 32/11/8 (raid, Shamanistic Focus), 30/0/21 (PvP Ele/Resto hybrid):
//                  Lightning Mastery, Lightning Overload or Call of Thunder, no Stormstrike. The guide gives these one rotation;
//                  the builds differ in passives, Mana Tide and Water Shield, which the list uses when known.
//                  Also the PvP Stormcaller 33/18/0 (Elemental with Stormstrike): no list of its own (PvP is best effort).
//   Enhancement raid     17/34/0: Rage of the Farseer, Maelstrom Weapon 5/5 (Lightning Bolt at 5 stacks).
//   Enhancement dungeon  17/26/8, and the PvP 18/26/7 (Control) and 0/19/32 (Sustain): Stormstrike or Maelstrom Weapon without
//                  Rage of the Farseer and with 5+ Restoration points; Maelstrom 1/5 at most, so no stacked Lightning Bolt.
// Before the marker talents (levelling) the tree with the most points decides: Enhancement raid for the Enhancement tree,
// Elemental for the others (and before talents).
//
// Spell data (the 71139 client's spell tables): Lightning Mastery (16166, was Elemental Mastery) is off the global cooldown, 3 min,
// 15 s of Lightning Bolt 0.5 s faster and no Chain Lightning cooldown; Rage of the Farseer is off the global cooldown, 3 min, 25 s of
// 30 % attack speed; Fire Nova (408341) is a 10 s cooldown spell that bursts at the shaman's active fire totem; Flame and Earth Shock
// share a 6 s cooldown; Maelstrom Weapon stacks to 5 on aura 408505 (20 % less cast time and mana each at 5/5); Elemental Focus's
// Clearcasting is aura 16246 (next damage spell free).
#pragma once

#include "LazyKeyCommon.h"

namespace LazyKey {

namespace Id {
constexpr uint32_t LightningBolt = 403, EarthShock = 8042, FlameShock = 8050, LightningShield = 324, RockbiterWeapon = 8017,
                   FlametongueWeapon = 8024, WindfuryWeapon = 8232, HealingWave = 331, LesserHealingWave = 8004, ChainHeal = 1064,
                   ChainLightning = 421, Stormstrike = 17364, LightningMastery = 16166, ShamanSwiftness = 16188;
constexpr uint32_t ElementalMastery = LightningMastery;   // vanilla's name of the talent
// Totems and Forever spells.
constexpr uint32_t SearingTotem = 3599, MagmaTotem = 8190, StrengthOfEarthTotem = 8075, ManaTideTotem = 16190, FireNova = 408341,
                   WaterShield = 408510, RageOfTheFarseer = 425336;
// Proc auras.
constexpr uint32_t MaelstromWeaponAura = 408505, ShamanClearcasting = 16246;
// Build markers (talents).
constexpr uint32_t MaelstromWeapon = 408498, LightningOverload = 408438, CallOfThunder = 16120;
} // namespace Id

// Every spell (and proc aura) the shaman's rules look at: the caller fills known / ready / auras / cooldowns for these only.
inline std::vector<uint32_t> const& ShamanSpells()
{
    using namespace Id;
    static std::vector<uint32_t> const spells = { LightningBolt, EarthShock, FlameShock, LightningShield, RockbiterWeapon,
        FlametongueWeapon, WindfuryWeapon, HealingWave, LesserHealingWave, ChainHeal, ChainLightning, Stormstrike, LightningMastery,
        ShamanSwiftness, SearingTotem, MagmaTotem, StrengthOfEarthTotem, ManaTideTotem, FireNova, WaterShield, RageOfTheFarseer,
        MaelstromWeaponAura, ShamanClearcasting, MaelstromWeapon, LightningOverload, CallOfThunder };
    return spells;
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
inline bool ShamanOffGlobalCooldown(uint32_t id)
{
    using namespace Id;
    return id == LightningMastery || id == ShamanSwiftness || id == RageOfTheFarseer;
}

// While a channel of the player's runs: a spell worth cutting it for, or nothing.
inline Choice ShamanWhileChanneling(Input const& in)
{
    (void)in;
    return Nothing("busy channelling");
}

enum class ShamanBuild : uint8_t { Elemental, EnhancementRaid, EnhancementDungeon };

inline ShamanBuild ShamanBuildOf(Input const& in)
{
    using namespace Id;
    bool const elemental = Knows(in, LightningMastery) || Knows(in, LightningOverload) || Knows(in, CallOfThunder);
    if (elemental) return ShamanBuild::Elemental;                                      // 31/4/16, 32/11/8, 30/0/21, 33/18/0
    if (Knows(in, RageOfTheFarseer)) return ShamanBuild::EnhancementRaid;              // 17/34/0
    if (Knows(in, Stormstrike) || Knows(in, MaelstromWeapon))
        return Points(in, 3) >= 5 ? ShamanBuild::EnhancementDungeon : ShamanBuild::EnhancementRaid; // 17/26/8, 18/26/7, 0/19/32
    return in.tree == 2 ? ShamanBuild::EnhancementRaid : ShamanBuild::Elemental;
}

// The build fights in melee (its swing is part of the rotation).
inline bool ShamanMeleeBuild(Input const& in)
{
    ShamanBuild const build = ShamanBuildOf(in);
    return build == ShamanBuild::EnhancementRaid || build == ShamanBuild::EnhancementDungeon;
}

inline bool ShamanFireTotemUp(Input const& in) { return TotemUp(in, Id::SearingTotem) || TotemUp(in, Id::MagmaTotem); }

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (31/4/16, 32/11/8; the PvP hybrid 30/0/21 rides along: fringe).
// Elemental (see the build table above). Guide, single target: totems > Flame Shock kept up > Lightning Mastery > Chain Lightning
// while Lightning Mastery is not up (optional, mana permitting) > Lightning Bolt. AoE: Magma Totem > Lightning Mastery > Chain
// Lightning on cooldown > Fire Nova on cooldown > Flame Shock > Lightning Bolt. Party buff totems need the group's make-up: left out.
inline Choice ShamanElemental(Input const& in)
{
    using namespace Id;
    if (in.target_casting && in.target_distance <= 20 && Can(in, EarthShock)) return Cast(EarthShock, At::Target, "interrupt: Earth Shock");
    if (!in.target_in_range) return Nothing("target out of range");
    bool const fire_totem = ShamanFireTotemUp(in);
    bool const aoe = in.enemies_near_target >= 2;
    if (in.in_combat && !fire_totem && in.enemies_close >= 3 && Can(in, MagmaTotem)) return Cast(MagmaTotem, At::Self, "pack around you: Magma Totem");
    // Searing Totem at the shaman's feet reaches 20 yards.
    if (in.in_combat && !fire_totem && LongFight(in) && in.target_distance <= 20 && Can(in, SearingTotem)) return Cast(SearingTotem, At::Self, "Searing Totem");
    if (in.in_combat && in.mana_pct <= 40 && Can(in, ManaTideTotem)) return Cast(ManaTideTotem, At::Self, "low mana: Mana Tide Totem");
    if (aoe && in.in_combat && Can(in, LightningMastery)) return Cast(LightningMastery, At::Self, "pack: Lightning Mastery");
    if (aoe && in.mana_pct >= 20 && Can(in, ChainLightning)) return Cast(ChainLightning, At::Target, "pack: Chain Lightning");
    if (aoe && fire_totem && in.enemies_close >= 2 && in.mana_pct >= 20 && Can(in, FireNova)) return Cast(FireNova, At::Self, "pack: Fire Nova");
    if (!OnTarget(in, FlameShock) && (in.target_hp_pct >= 30 || in.target_boss) && in.mana_pct >= 20 && Can(in, FlameShock))
        return Cast(FlameShock, At::Target, "Flame Shock kept up");
    // After totems and Flame Shock, so the window is spent casting (guide).
    if (in.in_combat && LongFight(in) && Can(in, LightningMastery)) return Cast(LightningMastery, At::Self, "Lightning Mastery");
    if (!OnSelf(in, LightningMastery) && (OnSelf(in, ShamanClearcasting) || in.mana_pct >= 50) && Can(in, ChainLightning))
        return Cast(ChainLightning, At::Target, "Chain Lightning outside Lightning Mastery");
    if (Can(in, LightningBolt)) return Cast(LightningBolt, At::Target, "Lightning Bolt");
    return Nothing("nothing ready");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship.
// Enhancement raid (17/34/0; Rage of the Farseer, Maelstrom Weapon 5/5). Guide, single target: Magma Totem > Flame Shock > Stormstrike >
// Lightning Bolt at 5 Maelstrom stacks > Earth Shock > Fire Nova with mana to spare. AoE: Magma Totem > Fire Nova on cooldown >
// Flame Shock > Stormstrike > Lightning Bolt at 5 > Earth Shock. Rage of the Farseer with the fight's big moments: bosses and players.
inline Choice ShamanEnhancementRaid(Input const& in)
{
    using namespace Id;
    if (in.target_casting && in.target_distance <= 20 && Can(in, EarthShock)) return Cast(EarthShock, At::Target, "interrupt: Earth Shock");
    if (!in.target_in_melee)
    {
        if (!OnTarget(in, FlameShock) && in.target_distance <= 20 && Can(in, FlameShock)) return Cast(FlameShock, At::Target, "closing in: Flame Shock");
        return Nothing("target out of melee");
    }
    bool const fire_totem = ShamanFireTotemUp(in);
    bool const aoe = in.enemies_close >= 2;
    uint32_t const fire = Knows(in, MagmaTotem) ? MagmaTotem : SearingTotem;
    if (in.in_combat && (in.target_boss || in.target_player || (in.target_elite && LongFight(in))) && Can(in, RageOfTheFarseer))
        return Cast(RageOfTheFarseer, At::Self, "Rage of the Farseer");
    if (in.in_combat && !fire_totem && (aoe || LongFight(in)) && Can(in, fire)) return Cast(fire, At::Self, "fire totem kept up");
    if (aoe && fire_totem && in.mana_pct >= 20 && Can(in, FireNova)) return Cast(FireNova, At::Self, "pack: Fire Nova");
    if (!OnTarget(in, FlameShock) && (in.target_hp_pct >= 30 || in.target_boss) && Can(in, FlameShock)) return Cast(FlameShock, At::Target, "Flame Shock kept up");
    if (Can(in, Stormstrike)) return Cast(Stormstrike, At::Target, "Stormstrike");
    if (Stacks(in.self_auras, MaelstromWeaponAura) >= 5 && Can(in, LightningBolt)) return Cast(LightningBolt, At::Target, "5 Maelstrom stacks: Lightning Bolt");
    if (in.in_combat && !TotemUp(in, StrengthOfEarthTotem) && (in.target_boss || in.target_elite) && Can(in, StrengthOfEarthTotem))
        return Cast(StrengthOfEarthTotem, At::Self, "Strength of Earth Totem");
    if (in.mana_pct >= 20 && Can(in, EarthShock)) return Cast(EarthShock, At::Target, "Earth Shock");
    if (fire_totem && in.mana_pct >= 50 && Can(in, FireNova)) return Cast(FireNova, At::Self, "mana to spare: Fire Nova");
    return Nothing("melee swings");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further (17/26/8; the PvP 18/26/7 and 0/19/32 ride along: fringe).
// Enhancement dungeon (17/26/8; also the PvP 18/26/7 and 0/19/32): the raid list without Rage of the Farseer and without the stacked
// Lightning Bolt (guide: neither sees use at Maelstrom 1/5); Fire Nova and Magma Totem carry the pulls.
inline Choice ShamanEnhancementDungeon(Input const& in)
{
    using namespace Id;
    if (in.target_casting && in.target_distance <= 20 && Can(in, EarthShock)) return Cast(EarthShock, At::Target, "interrupt: Earth Shock");
    if (!in.target_in_melee)
    {
        if (!OnTarget(in, FlameShock) && in.target_distance <= 20 && Can(in, FlameShock)) return Cast(FlameShock, At::Target, "closing in: Flame Shock");
        return Nothing("target out of melee");
    }
    bool const fire_totem = ShamanFireTotemUp(in);
    bool const aoe = in.enemies_close >= 2;
    uint32_t const fire = Knows(in, MagmaTotem) ? MagmaTotem : SearingTotem;
    if (in.in_combat && !fire_totem && (aoe || LongFight(in)) && Can(in, fire)) return Cast(fire, At::Self, "fire totem kept up");
    if (aoe && fire_totem && in.mana_pct >= 20 && Can(in, FireNova)) return Cast(FireNova, At::Self, "pack: Fire Nova");
    if (!OnTarget(in, FlameShock) && (in.target_hp_pct >= 30 || in.target_boss) && Can(in, FlameShock)) return Cast(FlameShock, At::Target, "Flame Shock kept up");
    if (Can(in, Stormstrike)) return Cast(Stormstrike, At::Target, "Stormstrike");
    if (in.in_combat && !TotemUp(in, StrengthOfEarthTotem) && (in.target_boss || in.target_elite) && Can(in, StrengthOfEarthTotem))
        return Cast(StrengthOfEarthTotem, At::Self, "Strength of Earth Totem");
    if (in.mana_pct >= 20 && Can(in, EarthShock)) return Cast(EarthShock, At::Target, "Earth Shock");
    if (fire_totem && in.mana_pct >= 50 && Can(in, FireNova)) return Cast(FireNova, At::Self, "mana to spare: Fire Nova");
    return Nothing("melee swings");
}

inline Choice Shaman(Input const& in)
{
    using namespace Id;
    ShamanBuild const build = ShamanBuildOf(in);
    bool const melee = build == ShamanBuild::EnhancementRaid || build == ShamanBuild::EnhancementDungeon;
    if (!in.in_combat)
    {
        // Casters keep Water Shield when they have it (mana; guide: not worth upkeep in combat), melee Lightning Shield.
        uint32_t const shield = !melee && Knows(in, WaterShield) ? WaterShield : LightningShield;
        if (!OnSelf(in, shield) && Can(in, shield)) return Cast(shield, At::Self, "out of combat: shield");
        if (!in.weapon_imbued)
            if (uint32_t const imbue = melee ? FirstCan(in, { WindfuryWeapon, FlametongueWeapon, RockbiterWeapon })
                                             : FirstCan(in, { FlametongueWeapon, RockbiterWeapon, WindfuryWeapon }))
                return Cast(imbue, At::Self, "out of combat: weapon imbue");
    }
    if (!in.has_target) return Nothing("no target");
    switch (build)
    {
        case ShamanBuild::EnhancementRaid: return ShamanEnhancementRaid(in);
        case ShamanBuild::EnhancementDungeon: return ShamanEnhancementDungeon(in);
        default: return ShamanElemental(in);
    }
}

} // namespace LazyKey
