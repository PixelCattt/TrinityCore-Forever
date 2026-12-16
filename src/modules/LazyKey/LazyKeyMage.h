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

// LazyKey rules of the mage (see LazyKeyRules.h): its spell ids, the spells the caller gathers facts for, and the rotation.
#pragma once

#include "LazyKeyCommon.h"

namespace LazyKey {

namespace Id {
constexpr uint32_t Fireball = 133, Frostbolt = 116, ArcaneMissiles = 5143, FireBlast = 2136, ArcaneExplosion = 1449, FrostNova = 122,
                   ArcaneIntellect = 1459, FrostArmor = 168, IceArmor = 7302, MageArmor = 6117, Combustion = 11129,
                   ArcanePower = 12042, PresenceOfMind = 12043, IceBarrier = 11426, Counterspell = 2139,
                   Pyroblast = 11366, Scorch = 2948, Evocation = 12051, ConeOfCold = 120, ColdSnap = 12472, BlastWave = 11113,
                   // Forever spells: Arcane Blast (1.5 s, 15 % base mana, the talent's spell), Arcane Wrath (3.5 s cast,
                   // 6 s cooldown), Ice Lance (instant, 8 s cooldown), Frostfire Bolt (3 s cast, a trainer/book spell, no talent).
                   ArcaneBlast = 1239700, ArcaneWrath = 1326079, IceLance = 1312002, FrostfireBolt = 1237313,
                   // Talents that mark a build (passive, known only through the talent).
                   HeatingUpTalent = 400624, MissileBarrageTalent = 400588, FingersOfFrostTalent = 400647, ImprovedScorch = 11095,
                   WintersChillTalent = 11180,
                   // Auras: procs and buffs on the mage, debuffs on the target.
                   HeatingUp = 400625,          // on self, 3 stacks, 20 s: each stack takes 25 % off Pyroblast's 6 s cast (3 = 1.5 s)
                   ArcaneBlastBuff = 400573,    // on self, 4 stacks, 18 s from the FIRST stack (later casts do not refresh it)
                   MissileBarrage = 400589,     // on self, 15 s: the next Arcane Missiles is faster and cheaper
                   MissileBarrageAlt = 467409,  // the same proc's second aura row
                   FingersOfFrost = 400670,     // on self, 2 stacks, 15 s: the next two spells hit as if the target were frozen
                   FingersOfFrostAlt = 400669,  // the same proc's frozen-state aura (charges)
                   FrigidPower = 1326891,       // on self, 60 s, from casting Ice Barrier: +15 % Frost damage
                   FireVulnerability = 22959,   // on target, ours, 5 stacks, 30 s (Improved Scorch)
                   WintersChill = 12579;        // on target, ours, 5 stacks, 15 s: empowers the next Cone of Cold
} // namespace Id

// Every spell (and proc aura) the mage's rules look at: the caller fills known / ready / auras / cooldowns for these only.
inline std::vector<uint32_t> const& MageSpells()
{
    using namespace Id;
    static std::vector<uint32_t> const spells = { Shoot, Fireball, Frostbolt, ArcaneMissiles, FireBlast, ArcaneExplosion, FrostNova,
        ArcaneIntellect, FrostArmor, IceArmor, MageArmor, Combustion, ArcanePower, PresenceOfMind, IceBarrier, Counterspell,
        Pyroblast, Scorch, Evocation, ConeOfCold, ColdSnap, BlastWave, ArcaneBlast, ArcaneWrath, IceLance, FrostfireBolt,
        HeatingUpTalent, MissileBarrageTalent, FingersOfFrostTalent, ImprovedScorch, WintersChillTalent,
        HeatingUp, ArcaneBlastBuff, MissileBarrage, MissileBarrageAlt, FingersOfFrost, FingersOfFrostAlt, FrigidPower,
        FireVulnerability, WintersChill };
    return spells;
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
inline bool MageOffGlobalCooldown(uint32_t id)
{
    using namespace Id;
    return id == PresenceOfMind || id == ArcanePower || id == Combustion || id == ColdSnap || id == Counterspell;
}

// While a channel of the player's runs: a spell worth cutting it for, or nothing.
inline Choice MageWhileChanneling(Input const& in)
{
    (void)in;
    return Nothing("busy channelling");
}

// ------------------------------------------------------------------------------------------------------------ builds
// Forever has no hard specs: the build is read from the talents it takes (Wowhead Forever's talent-build guides), the deepest tree
// only when no marker is known yet (levelling).
//   ArcaneFire   32/16/3 (also the 32/19/0 PvP build): Arcane Power or Arcane Wrath, with Pyroblast / Heating Up
//   FullArcane   35/13/3 (fire-immune bosses): Arcane Power or Arcane Wrath, no Pyroblast / Heating Up
//   Experimental 29/19/3 Arcane Fire: Pyroblast / Heating Up + Improved Scorch + Arcane Blast, no Arcane Power / Wrath / Combustion,
//                more Arcane than Fire points
//   DeepFire     16/32/3 (also the 21/28/2 PvP build): Combustion, or Pyroblast / Heating Up with Fire the deeper tree
//   Frostfire    0/29/22: Fingers of Frost / Ice Lance / Winter's Chill together with Pyroblast / Heating Up
//   Frost        18/0/33 raid, dungeon and AoE farm, 0/3/48 solo, 17/0/34 PvP: Fingers of Frost / Ice Lance / Winter's Chill, no Pyroblast
enum class MageBuild : uint8_t { ArcaneFire, FullArcane, Experimental, DeepFire, Frostfire, Frost };

inline MageBuild MageBuildOf(Input const& in)
{
    using namespace Id;
    bool const frost = Knows(in, FingersOfFrostTalent) || Knows(in, IceLance) || Knows(in, WintersChillTalent);
    bool const fire = Knows(in, Pyroblast) || Knows(in, HeatingUpTalent);
    if (frost) return fire ? MageBuild::Frostfire : MageBuild::Frost;
    if (Knows(in, ArcanePower) || Knows(in, ArcaneWrath)) return fire ? MageBuild::ArcaneFire : MageBuild::FullArcane;
    if (Knows(in, Combustion)) return MageBuild::DeepFire;
    if (fire)
    {
        if (Points(in, 1) <= Points(in, 2)) return MageBuild::DeepFire;
        return Knows(in, ImprovedScorch) && Knows(in, ArcaneBlast) ? MageBuild::Experimental : MageBuild::ArcaneFire;
    }
    switch (in.tree)
    {
        case 1: return MageBuild::ArcaneFire;
        case 3: return MageBuild::Frost;
        default: return MageBuild::DeepFire;   // Fire tree, or no talents yet: Fireball and Fire Blast are the first spells
    }
}

// A fight worth a long cooldown (Arcane Power, Combustion, Cold Snap, Evocation in combat): a boss, a player or an elite.
inline bool MageBigFight(Input const& in) { return in.target_boss || in.target_player || in.target_elite; }

// Fingers of Frost charges left (either of the proc's two auras).
inline int MageFingers(Input const& in)
{
    return std::max(Stacks(in.self_auras, Id::FingersOfFrost), Stacks(in.self_auras, Id::FingersOfFrostAlt));
}
inline bool MageMissileBarrage(Input const& in) { return OnSelf(in, Id::MissileBarrage) || OnSelf(in, Id::MissileBarrageAlt); }
inline int MageHeatingUp(Input const& in) { return Stacks(in.self_auras, Id::HeatingUp); }
inline int MageArcaneBlastStacks(Input const& in) { return Stacks(in.self_auras, Id::ArcaneBlastBuff); }

// Improved Scorch upkeep (Deep Fire, Frostfire): stack Fire Vulnerability to 5 on a fight that lasts, refresh it under 4 s left.
// Without the talent Scorch leaves no debuff, so the rule needs the talent.
inline bool MageScorchUpkeep(Input const& in)
{
    using namespace Id;
    if (!Knows(in, ImprovedScorch)) return false;
    int const stacks = Stacks(in.target_auras, FireVulnerability);
    if (stacks > 0 && LeftMs(in.target_auras, FireVulnerability) < 4000) return true;
    return stacks < 5 && (MageBigFight(in) || in.target_hp_pct >= 50);
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (the PvP 32/19/0 rides along: fringe).
// --------------------------------------------------------------------------------------------------------- Arcane Fire
// Guide: Pyroblast at 3 Heating Up > Fire Blast > Arcane Missiles on Missile Barrage > Arcane Blast to 4 > Arcane Wrath > Scorch.
// Arcane Power once Arcane Blast is at 4 on a big fight; Presence of Mind makes the 3.5 s Arcane Wrath instant.
inline Choice MageArcaneFire(Input const& in)
{
    using namespace Id;
    int const ab = MageArcaneBlastStacks(in);
    if (in.in_combat && MageBigFight(in) && ab >= 4 && Can(in, ArcanePower)) return Cast(ArcanePower, At::Self, "Arcane Blast at 4: Arcane Power");
    if (MageHeatingUp(in) >= 3 && Can(in, Pyroblast)) return Cast(Pyroblast, At::Target, "3 Heating Up: Pyroblast");
    if (Can(in, FireBlast)) return Cast(FireBlast, At::Target, "Fire Blast on cooldown");
    if (MageMissileBarrage(in) && Can(in, ArcaneMissiles)) return Cast(ArcaneMissiles, At::Target, "Missile Barrage: Arcane Missiles");
    if (in.mana_pct <= 10 && in.in_combat && MageBigFight(in) && Can(in, Evocation)) return Cast(Evocation, At::Self, "out of mana: Evocation");
    // Arcane Blast to 4 stacks; short on mana only the first stack (its cost rises with every stack).
    if (ab < 4 && (ab == 0 || in.mana_pct >= 25) && Can(in, ArcaneBlast)) return Cast(ArcaneBlast, At::Target, "Arcane Blast (under 4 stacks)");
    if (in.in_combat && MageBigFight(in) && Can(in, ArcaneWrath) && Can(in, PresenceOfMind)) return Cast(PresenceOfMind, At::Self, "Presence of Mind for Arcane Wrath");
    if (Can(in, ArcaneWrath)) return Cast(ArcaneWrath, At::Target, "Arcane Wrath");
    if (Can(in, Scorch)) return Cast(Scorch, At::Target, "Scorch");
    if (!Knows(in, ArcaneBlast) && Can(in, ArcaneMissiles)) return Cast(ArcaneMissiles, At::Target, "levelling: Arcane Missiles");
    return Nothing("nothing ready");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further.
// --------------------------------------------------------------------------------------------------------- Full Arcane
// Guide (fire-immune bosses): Arcane Missiles on Missile Barrage > Arcane Wrath > Arcane Blast. With mana to spare Arcane Blast always
// (the heavy-mana list); under half mana Arcane Blast only to 4 stacks, then hard-cast Arcane Missiles (the less-mana list).
// Arcane Power at 4 Arcane Blast stacks. No Fire spells.
inline Choice MageFullArcane(Input const& in)
{
    using namespace Id;
    int const ab = MageArcaneBlastStacks(in);
    if (in.in_combat && MageBigFight(in) && ab >= 4 && Can(in, ArcanePower)) return Cast(ArcanePower, At::Self, "Arcane Blast at 4: Arcane Power");
    if (MageMissileBarrage(in) && Can(in, ArcaneMissiles)) return Cast(ArcaneMissiles, At::Target, "Missile Barrage: Arcane Missiles");
    if (in.mana_pct <= 10 && in.in_combat && MageBigFight(in) && Can(in, Evocation)) return Cast(Evocation, At::Self, "out of mana: Evocation");
    if (in.in_combat && MageBigFight(in) && Can(in, ArcaneWrath) && Can(in, PresenceOfMind)) return Cast(PresenceOfMind, At::Self, "Presence of Mind for Arcane Wrath");
    if (Can(in, ArcaneWrath)) return Cast(ArcaneWrath, At::Target, "Arcane Wrath");
    if (in.mana_pct >= 50 && Can(in, ArcaneBlast)) return Cast(ArcaneBlast, At::Target, "mana to spare: Arcane Blast");
    if (ab < 4 && Can(in, ArcaneBlast)) return Cast(ArcaneBlast, At::Target, "Arcane Blast (under 4 stacks)");
    if (Can(in, ArcaneMissiles)) return Cast(ArcaneMissiles, At::Target, "Arcane Missiles");
    return Nothing("nothing ready");
}

// Support: fringe: PvP or experimental; kept only because the guides list it, never tuned, never complicates a main list.
// ------------------------------------------------------------------------------------------------ Experimental Arcane Fire
// Guide: Scorch when Improved Scorch has under 4 s left (not stacked to 5 on purpose) > Pyroblast at 3 Heating Up > Fire Blast >
// Arcane Missiles on Missile Barrage > Arcane Blast to 4 > Scorch.
inline Choice MageExperimental(Input const& in)
{
    using namespace Id;
    int const ab = MageArcaneBlastStacks(in);
    if (Knows(in, ImprovedScorch) && LeftMs(in.target_auras, FireVulnerability) < 4000 && Can(in, Scorch))
        return Cast(Scorch, At::Target, "Improved Scorch under 4 s: Scorch");
    if (MageHeatingUp(in) >= 3 && Can(in, Pyroblast)) return Cast(Pyroblast, At::Target, "3 Heating Up: Pyroblast");
    if (Can(in, FireBlast)) return Cast(FireBlast, At::Target, "Fire Blast on cooldown");
    if (MageMissileBarrage(in) && Can(in, ArcaneMissiles)) return Cast(ArcaneMissiles, At::Target, "Missile Barrage: Arcane Missiles");
    if (in.mana_pct <= 10 && in.in_combat && MageBigFight(in) && Can(in, Evocation)) return Cast(Evocation, At::Self, "out of mana: Evocation");
    if (ab < 4 && (ab == 0 || in.mana_pct >= 25) && Can(in, ArcaneBlast)) return Cast(ArcaneBlast, At::Target, "Arcane Blast (under 4 stacks)");
    if (Can(in, Scorch)) return Cast(Scorch, At::Target, "Scorch");
    return Nothing("nothing ready");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (the PvP 21/28/2 rides along: fringe).
// ------------------------------------------------------------------------------------------------------------ Deep Fire
// Guide ("theoretical best"): pre-cast Pyroblast > Scorch to 5 / refresh > Arcane Blast kept at 1 stack (12 % of Intellect as spell
// damage) > Pyroblast at 3 Heating Up > Fire Blast > Arcane Missiles on Missile Barrage > Fireball, or Scorch when Fire Blast is
// under 3 s from ready. Combustion with Scorch at 5 and Heating Up pre-stacked.
inline Choice MageDeepFire(Input const& in)
{
    using namespace Id;
    if (!in.in_combat && !in.moving && Can(in, Pyroblast)) return Cast(Pyroblast, At::Target, "pull: Pyroblast");
    if (MageScorchUpkeep(in) && Can(in, Scorch)) return Cast(Scorch, At::Target, "Improved Scorch to 5 / refresh: Scorch");
    if (!OnSelf(in, ArcaneBlastBuff) && Can(in, ArcaneBlast)) return Cast(ArcaneBlast, At::Target, "Arcane Blast buff gone: one stack");
    if (in.in_combat && MageBigFight(in) && MageHeatingUp(in) >= 2 && (!Knows(in, ImprovedScorch) || Stacks(in.target_auras, FireVulnerability) >= 5)
        && Can(in, Combustion))
        return Cast(Combustion, At::Self, "Scorch at 5, Heating Up stacked: Combustion");
    if (MageHeatingUp(in) >= 3 && Can(in, Pyroblast)) return Cast(Pyroblast, At::Target, "3 Heating Up: Pyroblast");
    if (Can(in, FireBlast)) return Cast(FireBlast, At::Target, "Fire Blast on cooldown");
    if (MageMissileBarrage(in) && Can(in, ArcaneMissiles)) return Cast(ArcaneMissiles, At::Target, "Missile Barrage: Arcane Missiles");
    if (in.mana_pct <= 10 && in.in_combat && MageBigFight(in) && Can(in, Evocation)) return Cast(Evocation, At::Self, "out of mana: Evocation");
    int const fire_blast_cd = CdLeft(in, FireBlast);
    if (Knows(in, FireBlast) && fire_blast_cd > 0 && fire_blast_cd < 3000 && Can(in, Scorch)) return Cast(Scorch, At::Target, "Fire Blast nearly ready: Scorch");
    if (Can(in, Fireball)) return Cast(Fireball, At::Target, "Fireball");
    if (Can(in, Scorch)) return Cast(Scorch, At::Target, "Scorch");
    return Nothing("nothing ready");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further.
// ------------------------------------------------------------------------------------------------------------ Frostfire
// Guide: pre-cast Pyroblast > Scorch to 5 / refresh > Pyroblast at 3 Heating Up (always, on any Fingers of Frost charge) > on a fresh
// Fingers of Frost proc (2 charges) Frostfire Bolt > the last charge goes to the queued instant: Fire Blast, or Ice Lance when Fire
// Blast is on cooldown (one button cannot batch it into the bolt; the press after the bolt still sees the last charge) > Fire Blast >
// Frostfire Bolt.
inline Choice MageFrostfire(Input const& in)
{
    using namespace Id;
    int const fingers = MageFingers(in);
    uint32_t const bolt = Knows(in, FrostfireBolt) ? FrostfireBolt : Fireball;   // before the bolt is learned
    if (!in.in_combat && !in.moving && Can(in, Pyroblast)) return Cast(Pyroblast, At::Target, "pull: Pyroblast");
    if (MageScorchUpkeep(in) && Can(in, Scorch)) return Cast(Scorch, At::Target, "Improved Scorch to 5 / refresh: Scorch");
    if (MageHeatingUp(in) >= 3 && Can(in, Pyroblast)) return Cast(Pyroblast, At::Target, "3 Heating Up: Pyroblast");
    if (fingers >= 2 && Can(in, bolt)) return Cast(bolt, At::Target, "Fingers of Frost: Frostfire Bolt");
    if (fingers == 1 && Can(in, FireBlast)) return Cast(FireBlast, At::Target, "last Fingers of Frost charge: Fire Blast");
    if (fingers == 1 && Can(in, IceLance)) return Cast(IceLance, At::Target, "last Fingers of Frost charge: Ice Lance");
    if (Can(in, FireBlast)) return Cast(FireBlast, At::Target, "Fire Blast on cooldown");
    if (in.mana_pct <= 10 && in.in_combat && MageBigFight(in) && Can(in, Evocation)) return Cast(Evocation, At::Self, "out of mana: Evocation");
    if (Can(in, bolt)) return Cast(bolt, At::Target, "Frostfire Bolt");
    return Nothing("nothing ready");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (18/0/33; 0/3/48 solo farming is a variant, the PvP 17/0/34 fringe).
// ---------------------------------------------------------------------------------------------------------------- Frost
// Guide (1-2 targets): Cold Snap when Cone of Cold has over 7 s left > Cone of Cold at 5 Winter's Chill > the last Fingers of Frost
// charge to Ice Lance (the guide queues it behind a Frostbolt; the press after the bolt still sees the charge) > Ice Barrier to keep
// Frigid Power and the shield > Frostbolt. 3+ targets: Cold Snap (Cone of Cold over 5 s, a charge up) > Cone of Cold on a charge >
// Ice Lance on a charge > Ice Barrier when it fell off > Arcane Explosion when they are on me (Blizzard needs placement), else
// Frostbolt. Evocation only when dry ("if you have to use Evocation in combat, you've lost the game"). Never Fire Blast.
// Cone of Cold needs the target within 10 yards (the facing is not known: a cast the server refuses is left out next press).
inline Choice MageFrost(Input const& in)
{
    using namespace Id;
    int const fingers = MageFingers(in);
    bool const cone_reach = in.target_distance <= 10;
    bool const keep_barrier = !OnSelf(in, IceBarrier) || LeftMs(in.self_auras, FrigidPower) < 5000;
    if (in.enemies_near_target >= 3)
    {
        if (in.in_combat && fingers >= 1 && cone_reach && CdLeft(in, ConeOfCold) > 5000 && Can(in, ColdSnap)) return Cast(ColdSnap, At::Self, "AoE: Cold Snap for Cone of Cold");
        if (fingers >= 1 && cone_reach && Can(in, ConeOfCold)) return Cast(ConeOfCold, At::Target, "AoE, Fingers of Frost: Cone of Cold");
        if (fingers >= 1 && Can(in, IceLance)) return Cast(IceLance, At::Target, "AoE, Fingers of Frost: Ice Lance");
        if (!OnSelf(in, IceBarrier) && Can(in, IceBarrier)) return Cast(IceBarrier, At::Self, "AoE: Ice Barrier fell off");
        if (in.enemies_close >= 3 && in.mana_pct >= 30 && Can(in, ArcaneExplosion)) return Cast(ArcaneExplosion, At::Self, "AoE around me: Arcane Explosion");
    }
    if (in.mana_pct <= 5 && in.in_combat && MageBigFight(in) && Can(in, Evocation)) return Cast(Evocation, At::Self, "dry: Evocation");
    if (in.in_combat && MageBigFight(in) && CdLeft(in, ConeOfCold) > 7000 && Can(in, ColdSnap)) return Cast(ColdSnap, At::Self, "Cone of Cold over 7 s: Cold Snap");
    if (Stacks(in.target_auras, WintersChill) >= 5 && cone_reach && Can(in, ConeOfCold)) return Cast(ConeOfCold, At::Target, "5 Winter's Chill: Cone of Cold");
    if (fingers == 1 && Can(in, IceLance)) return Cast(IceLance, At::Target, "last Fingers of Frost charge: Ice Lance");
    if (keep_barrier && Can(in, IceBarrier)) return Cast(IceBarrier, At::Self, "keep Frigid Power: Ice Barrier");
    if (in.moving && Can(in, IceLance)) return Cast(IceLance, At::Target, "moving: Ice Lance");
    if (Can(in, Frostbolt)) return Cast(Frostbolt, At::Target, "Frostbolt");
    return Nothing("nothing ready");
}

inline Choice Mage(Input const& in)
{
    using namespace Id;
    MageBuild const build = MageBuildOf(in);
    if (!in.in_combat)
    {
        if (!OnSelf(in, ArcaneIntellect) && Can(in, ArcaneIntellect)) return Cast(ArcaneIntellect, At::Self, "out of combat: Arcane Intellect");
        bool const armor_up = OnSelf(in, IceArmor) || OnSelf(in, FrostArmor) || OnSelf(in, MageArmor);
        if (!armor_up)
            if (uint32_t const armor = FirstCan(in, { IceArmor, FrostArmor, MageArmor }))
                return Cast(armor, At::Self, "out of combat: armor");
        // Frost pre-pull: Ice Barrier for Frigid Power before the Frostbolt.
        if (build == MageBuild::Frost && in.has_target && !OnSelf(in, FrigidPower) && Can(in, IceBarrier))
            return Cast(IceBarrier, At::Self, "pull: Ice Barrier for Frigid Power");
        // Downtime: Evocation refills mana between pulls (8 min cooldown).
        if (!in.has_target && in.mana_pct < 50 && Can(in, Evocation)) return Cast(Evocation, At::Self, "downtime: Evocation");
    }
    if (in.target_on_me && in.target_in_melee && Can(in, FrostNova)) return Cast(FrostNova, At::Self, "enemy in melee: Frost Nova");
    if (in.hp_pct <= 40 && in.in_combat && !OnSelf(in, IceBarrier) && Can(in, IceBarrier)) return Cast(IceBarrier, At::Self, "hit: Ice Barrier");
    if (!in.has_target) return Nothing("no target");
    if (in.target_casting && Can(in, Counterspell)) return Cast(Counterspell, At::Target, "interrupt: Counterspell");
    // AoE centred on the mage, so the fighting enemies within 8 yards of the mage count (Fire guide: Blast Wave if talented, then
    // Arcane Explosion; Arcane guide: Arcane Explosion). Frost has its own AoE order in its list.
    if (build != MageBuild::Frost)
    {
        if (in.enemies_close >= 2 && Can(in, BlastWave)) return Cast(BlastWave, At::Self, "enemies around me: Blast Wave");
        if (in.enemies_close >= 3 && in.mana_pct >= 30 && Can(in, ArcaneExplosion))
            return Cast(ArcaneExplosion, At::Self, "three or more around me: Arcane Explosion");
    }
    if (!in.target_in_range) return Nothing("target out of range");
    if (in.wand && !in.auto_shooting && in.mana_pct < 10 && !(in.in_combat && MageBigFight(in) && Can(in, Evocation)) && Can(in, Shoot))
        return Cast(Shoot, At::Target, "out of mana: wand");
    Choice c;
    switch (build)
    {
        case MageBuild::ArcaneFire:   c = MageArcaneFire(in); break;
        case MageBuild::FullArcane:   c = MageFullArcane(in); break;
        case MageBuild::Experimental: c = MageExperimental(in); break;
        case MageBuild::DeepFire:     c = MageDeepFire(in); break;
        case MageBuild::Frostfire:    c = MageFrostfire(in); break;
        case MageBuild::Frost:        c = MageFrost(in); break;
    }
    if (c.spell) return c;
    // Not in a global cooldown's gap: the wand started there held up the next Mind Flay by ~3 s (desktop test 2026-12-05).
    if (in.on_gcd) return Nothing("global cooldown");
    if (in.wand && !in.auto_shooting && Can(in, Shoot)) return Cast(Shoot, At::Target, "wand");
    return c;
}

} // namespace LazyKey
