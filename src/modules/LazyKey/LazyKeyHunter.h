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

// LazyKey rules of the hunter (see LazyKeyRules.h): its spell ids, the spells the caller gathers facts for, and the rotation.
//
// One priority list per build of the Wowhead Forever talent guides, chosen by the talents that build takes (HunterBuildOf):
//   Beast Mastery     31/20/0 (PvE), 31/16/4 (PvP)             Bestial Wrath
//   Marksmanship      7/39/5 (PvE), 0/40/11 (PvP, Lone Wolf)    Sniper Shot or Lone Wolf
//   Survival melee    16/10/25 (PvE), 22/0/29 (PvP)            Strider Kick without Lacerating Strikes
//   Survival weaving  0/20/31 (PvE)                            Lacerating Strikes
// Before a build's marker talent is learned (levelling) the tree with the most points decides: Beast Mastery, Marksmanship, or the
// Survival weaving list (it plays whichever range the player stands at, so it also serves a melee Survival hunter before Strider Kick).
//
// Spell data (the 71139 client's spell tables): Summon Hawk shares its 6 s cooldown with Arcane Shot, Aimed Shot shares its 6 s cooldown
// with Multi-Shot (2 s cast); Bestial Wrath, Rapid Fire and Raptor Strike are off the global cooldown; Rapid Fire hastes melee too;
// Sniper Shot is a 4 s cast with a 15 s cooldown; Strider Kick is instant, 8 s cooldown, and its 3 s speed buff is its own aura;
// Immolation Trap (rank 1) has no out-of-combat restriction in Forever.
#pragma once

#include "LazyKeyCommon.h"

namespace LazyKey {

namespace Id {
constexpr uint32_t HuntersMark = 1130, SerpentSting = 1978, ArcaneShot = 3044, MultiShot = 2643, AimedShot = 19434,
                   RaptorStrike = 2973, MongooseBite = 1495, WingClip = 2974, RapidFire = 3045, BestialWrath = 19574,
                   AspectOfTheHawk = 13165, AspectOfTheMonkey = 13163, TrueshotAura = 19506;
// Forever spells and talents, and the vanilla ones the lists added.
constexpr uint32_t SummonHawk = 1293241, SniperShot = 1310687, StriderKick = 1317257, ImmolationTrap = 13795, Intimidation = 19577,
                   Counterattack = 19306, CallPet = 883, RevivePet = 982, MendPet = 136, AspectOfTheBeast = 13161;
// Build markers (talents).
constexpr uint32_t LoneWolf = 415370, LaceratingStrikes = 1310533, DeadlyAspects = 19552;
} // namespace Id

// Every spell (and proc aura) the hunter's rules look at: the caller fills known / ready / auras / cooldowns for these only.
inline std::vector<uint32_t> const& HunterSpells()
{
    using namespace Id;
    static std::vector<uint32_t> const spells = { AutoShot, HuntersMark, SerpentSting, ArcaneShot, MultiShot, AimedShot, RaptorStrike,
        MongooseBite, WingClip, RapidFire, BestialWrath, AspectOfTheHawk, AspectOfTheMonkey, TrueshotAura, SummonHawk, SniperShot,
        StriderKick, ImmolationTrap, Intimidation, Counterattack, CallPet, RevivePet, MendPet, AspectOfTheBeast, LoneWolf,
        LaceratingStrikes, DeadlyAspects };
    return spells;
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
inline bool HunterOffGlobalCooldown(uint32_t id)
{
    using namespace Id;
    return id == RaptorStrike || id == BestialWrath || id == RapidFire || id == AutoShot;
}

// While a channel of the player's runs: a spell worth cutting it for, or nothing.
inline Choice HunterWhileChanneling(Input const& in)
{
    (void)in;
    return Nothing("busy channelling");
}

enum class HunterBuild : uint8_t { BeastMastery, Marksmanship, SurvivalMelee, SurvivalWeave };

inline HunterBuild HunterBuildOf(Input const& in)
{
    using namespace Id;
    if (Knows(in, LaceratingStrikes)) return HunterBuild::SurvivalWeave;   // 0/20/31: the two-hander's Mongoose Bite bleed
    if (Knows(in, StriderKick)) return HunterBuild::SurvivalMelee;         // 16/10/25 and the 22/0/29 PvP build
    if (Knows(in, BestialWrath)) return HunterBuild::BeastMastery;         // 31/20/0, 31/16/4
    if (Knows(in, SniperShot) || Knows(in, LoneWolf)) return HunterBuild::Marksmanship; // 7/39/5, 0/40/11
    switch (in.tree)
    {
        case 1: return HunterBuild::BeastMastery;
        case 3: return HunterBuild::SurvivalWeave;
        default: return HunterBuild::Marksmanship;
    }
}

// Between melee reach and 8 yards neither shots nor melee strikes work (the guide's "minimum ranged range 8 yards").
inline bool HunterDeadZone(Input const& in) { return !in.target_in_melee && in.target_distance < 8; }
// Shots can be fired at the target now.
inline bool HunterCanShoot(Input const& in) { return !in.target_in_melee && in.target_in_range && !HunterDeadZone(in); }

// Aspect, Trueshot Aura and the pet: the same for every build, only the aspect differs.
inline Choice HunterUpkeep(Input const& in, HunterBuild build)
{
    using namespace Id;
    // Melee Survival holds Aspect of the Beast once Deadly Aspects makes its swings proc haste, Monkey before that (dodges feed
    // Mongoose Bite); every other build Aspect of the Hawk.
    uint32_t aspect = Knows(in, AspectOfTheHawk) ? AspectOfTheHawk : AspectOfTheMonkey;
    if (build == HunterBuild::SurvivalMelee)
        aspect = Knows(in, DeadlyAspects) && Knows(in, AspectOfTheBeast) ? AspectOfTheBeast : Knows(in, AspectOfTheMonkey) ? AspectOfTheMonkey : AspectOfTheHawk;
    bool const any_aspect = OnSelf(in, AspectOfTheHawk) || OnSelf(in, AspectOfTheMonkey) || OnSelf(in, AspectOfTheBeast);
    if (!any_aspect && Can(in, aspect)) return Cast(aspect, At::Self, "no aspect: the build's aspect");
    if (!in.in_combat && !OnSelf(in, aspect) && Can(in, aspect)) return Cast(aspect, At::Self, "out of combat: the build's aspect");
    if (!in.in_combat && !OnSelf(in, TrueshotAura) && Can(in, TrueshotAura)) return Cast(TrueshotAura, At::Self, "out of combat: Trueshot Aura");
    // The pet, unless Lone Wolf wants none. Call Pet is refused for a dead pet, then Revive Pet comes next.
    if (!in.in_combat && !in.has_pet && !Knows(in, LoneWolf))
    {
        if (Can(in, CallPet)) return Cast(CallPet, At::Self, "out of combat: Call Pet");
        if (Can(in, RevivePet)) return Cast(RevivePet, At::Self, "out of combat: Revive Pet");
    }
    if (!in.in_combat && in.has_pet && in.pet_hp_pct < 70 && Can(in, MendPet)) return Cast(MendPet, At::Self, "out of combat: Mend Pet");
    return Nothing("");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (its PvP 31/16/4 rides along: fringe).
// Beast Mastery (31/20/0, 31/16/4; marker Bestial Wrath). Guide: Mark > Serpent Sting > Summon Hawk (Arcane Shot instead every
// third time) > Aimed Shot; Bestial Wrath and Rapid Fire whenever up; Intimidation a tiny gain; Multi-Shot for packs.
// Summon Hawk while fewer than two hawks are out and the target will live to be dive-bombed more than once.
inline bool HawkWanted(Input const& in)
{
    return in.hawks < 2 && (in.target_hp_pct >= 10 || in.target_boss || in.target_player);
}

inline Choice HunterBeastMastery(Input const& in)
{
    using namespace Id;
    if (HunterCanShoot(in) && !in.auto_shooting && Can(in, AutoShot)) return Cast(AutoShot, At::Target, "Auto Shot");
    if (!OnTarget(in, HuntersMark) && LongFight(in) && Can(in, HuntersMark)) return Cast(HuntersMark, At::Target, "Hunter's Mark");
    if (in.in_combat && in.has_pet && LongFight(in) && Can(in, BestialWrath)) return Cast(BestialWrath, At::Self, "Bestial Wrath whenever up");
    if (in.in_combat && LongFight(in) && Can(in, RapidFire)) return Cast(RapidFire, At::Self, "Rapid Fire whenever up");
    if (in.target_in_melee)
    {
        if (Can(in, SummonHawk)) return Cast(SummonHawk, At::Target, "melee: Summon Hawk (no minimum range)");
        if (Usable(in, MongooseBite) && Can(in, MongooseBite)) return Cast(MongooseBite, At::Target, "melee: Mongoose Bite");
        if (Can(in, RaptorStrike)) return Cast(RaptorStrike, At::Target, "melee: Raptor Strike");
        if (in.target_on_me && !OnTarget(in, WingClip) && Can(in, WingClip)) return Cast(WingClip, At::Target, "melee: Wing Clip");
        return Nothing("melee swings");
    }
    if (!in.target_in_range) return Nothing("target out of range");
    if (HunterDeadZone(in))
        return Can(in, SummonHawk) ? Cast(SummonHawk, At::Target, "dead zone: Summon Hawk") : Nothing("dead zone: too close to shoot");
    if (in.enemies_near_target >= 2 && Can(in, MultiShot)) return Cast(MultiShot, At::Target, "pack: Multi-Shot");
    if (!OnTarget(in, SerpentSting) && in.target_hp_pct >= 30 && in.mana_pct >= 15 && Can(in, SerpentSting)) return Cast(SerpentSting, At::Target, "Serpent Sting");
    // Two hawks out (each lasts 18 s, a third replaces the oldest) or a dying target: Arcane Shot takes the shared cooldown, which
    // is the guide's "Arcane Shot instead every third time".
    if (in.mana_pct >= 20 && HawkWanted(in) && Can(in, SummonHawk)) return Cast(SummonHawk, At::Target, "Summon Hawk");
    if (in.mana_pct >= 20 && Can(in, ArcaneShot)) return Cast(ArcaneShot, At::Target, in.hawks >= 2 ? "two hawks out: Arcane Shot" : "Arcane Shot");      // shares Summon Hawk's cooldown
    if (!in.moving && in.mana_pct >= 30 && Can(in, AimedShot)) return Cast(AimedShot, At::Target, "Aimed Shot");
    if (in.in_combat && in.has_pet && Can(in, Intimidation)) return Cast(Intimidation, At::Target, "Intimidation (a small gain)");
    return Nothing("Auto Shot does the rest");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (its PvP 0/40/11 rides along: fringe).
// Marksmanship (7/39/5, 0/40/11 Lone Wolf; markers Sniper Shot, Lone Wolf). Guide: Mark > Serpent Sting > Arcane Shot > Aimed Shot >
// Sniper Shot; Rapid Fire whenever up; Multi-Shot for packs.
inline Choice HunterMarksmanship(Input const& in)
{
    using namespace Id;
    if (HunterCanShoot(in) && !in.auto_shooting && Can(in, AutoShot)) return Cast(AutoShot, At::Target, "Auto Shot");
    if (!OnTarget(in, HuntersMark) && LongFight(in) && Can(in, HuntersMark)) return Cast(HuntersMark, At::Target, "Hunter's Mark");
    if (in.in_combat && LongFight(in) && Can(in, RapidFire)) return Cast(RapidFire, At::Self, "Rapid Fire whenever up");
    if (in.target_in_melee)
    {
        if (Usable(in, MongooseBite) && Can(in, MongooseBite)) return Cast(MongooseBite, At::Target, "melee: Mongoose Bite");
        if (Can(in, RaptorStrike)) return Cast(RaptorStrike, At::Target, "melee: Raptor Strike");
        if (in.target_on_me && !OnTarget(in, WingClip) && Can(in, WingClip)) return Cast(WingClip, At::Target, "melee: Wing Clip");
        return Nothing("melee swings");
    }
    if (!in.target_in_range) return Nothing("target out of range");
    if (HunterDeadZone(in)) return Nothing("dead zone: too close to shoot");
    if (in.enemies_near_target >= 2 && Can(in, MultiShot)) return Cast(MultiShot, At::Target, "pack: Multi-Shot");
    if (!OnTarget(in, SerpentSting) && in.target_hp_pct >= 30 && in.mana_pct >= 15 && Can(in, SerpentSting)) return Cast(SerpentSting, At::Target, "Serpent Sting");
    if (in.mana_pct >= 20 && Can(in, ArcaneShot)) return Cast(ArcaneShot, At::Target, "Arcane Shot");
    if (!in.moving && in.mana_pct >= 30 && Can(in, AimedShot)) return Cast(AimedShot, At::Target, "Aimed Shot");
    // Very mana-hungry (guide): only with mana to spare.
    if (!in.moving && in.mana_pct >= 40 && Can(in, SniperShot)) return Cast(SniperShot, At::Target, "Sniper Shot");
    return Nothing("Auto Shot does the rest");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further (its PvP 22/0/29 rides along: fringe).
// Survival, full melee (16/10/25, PvP 22/0/29; marker Strider Kick without Lacerating Strikes). Guide: Mark > Raptor Strike always
// queued > Mongoose Bite > Immolation Trap > Strider Kick > Summon Hawk; Rapid Fire whenever up (it hastes melee too). The run-out
// for Serpent Sting under Strider Kick's buff is the player's: at range the list stings, then waits for the player to close in.
inline Choice HunterSurvivalMelee(Input const& in)
{
    using namespace Id;
    if (HunterCanShoot(in) && !in.auto_shooting && Can(in, AutoShot)) return Cast(AutoShot, At::Target, "Auto Shot");
    if (!OnTarget(in, HuntersMark) && LongFight(in) && Can(in, HuntersMark)) return Cast(HuntersMark, At::Target, "Hunter's Mark");
    if (in.in_combat && LongFight(in) && Can(in, RapidFire)) return Cast(RapidFire, At::Self, "Rapid Fire whenever up");
    if (in.target_in_melee)
    {
        if (Can(in, RaptorStrike)) return Cast(RaptorStrike, At::Target, "Raptor Strike queued");
        if (Usable(in, MongooseBite) && Can(in, MongooseBite)) return Cast(MongooseBite, At::Target, "Mongoose Bite");
        if (Usable(in, Counterattack) && Can(in, Counterattack)) return Cast(Counterattack, At::Target, "parried: Counterattack");
        if (Can(in, ImmolationTrap)) return Cast(ImmolationTrap, At::Self, "Immolation Trap at your feet");
        if (Can(in, StriderKick)) return Cast(StriderKick, At::Target, "Strider Kick");
        if (Can(in, SummonHawk)) return Cast(SummonHawk, At::Target, "Summon Hawk");
        return Nothing("melee swings");
    }
    if (!in.target_in_range) return Nothing("target out of range");
    if (HunterDeadZone(in))
        return Can(in, SummonHawk) ? Cast(SummonHawk, At::Target, "closing in: Summon Hawk") : Nothing("closing in to melee");
    // Out of melee (a pull, or the run-out under Strider Kick's buff): Serpent Sting when it is missing.
    if (!OnTarget(in, SerpentSting) && in.target_hp_pct >= 30 && in.mana_pct >= 15 && Can(in, SerpentSting)) return Cast(SerpentSting, At::Target, "at range: Serpent Sting");
    if (HawkWanted(in) && Can(in, SummonHawk)) return Cast(SummonHawk, At::Target, "at range: Summon Hawk");
    return Nothing("close in to melee");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further.
// Survival weaving (0/20/31; marker Lacerating Strikes; also the Survival tree before its marker talents). The player runs in and out;
// the list plays the side the player stands on. Guide, ranged: Mark > Aimed Shot > Serpent Sting when missing > Arcane Shot >
// Multi-Shot (max weaving); melee: Raptor Strike queued > Mongoose Bite > Immolation Trap > Wing Clip.
inline Choice HunterSurvivalWeave(Input const& in)
{
    using namespace Id;
    if (HunterCanShoot(in) && !in.auto_shooting && Can(in, AutoShot)) return Cast(AutoShot, At::Target, "Auto Shot");
    if (!OnTarget(in, HuntersMark) && LongFight(in) && Can(in, HuntersMark)) return Cast(HuntersMark, At::Target, "Hunter's Mark");
    if (in.in_combat && LongFight(in) && Can(in, RapidFire)) return Cast(RapidFire, At::Self, "Rapid Fire whenever up");
    if (in.target_in_melee)
    {
        if (Can(in, RaptorStrike)) return Cast(RaptorStrike, At::Target, "weave melee: Raptor Strike queued");
        if (Usable(in, MongooseBite) && Can(in, MongooseBite)) return Cast(MongooseBite, At::Target, "weave melee: Mongoose Bite");
        if (Can(in, ImmolationTrap)) return Cast(ImmolationTrap, At::Self, "weave melee: Immolation Trap");
        if (!OnTarget(in, WingClip) && Can(in, WingClip)) return Cast(WingClip, At::Target, "weave melee: Wing Clip");
        return Nothing("melee swings: run out");
    }
    if (!in.target_in_range) return Nothing("target out of range");
    if (HunterDeadZone(in)) return Nothing("dead zone: step in or out");
    if (in.enemies_near_target >= 2 && Can(in, MultiShot)) return Cast(MultiShot, At::Target, "pack: Multi-Shot");
    if (!in.moving && in.mana_pct >= 30 && Can(in, AimedShot)) return Cast(AimedShot, At::Target, "weave ranged: Aimed Shot");
    if (!OnTarget(in, SerpentSting) && in.target_hp_pct >= 30 && in.mana_pct >= 15 && Can(in, SerpentSting)) return Cast(SerpentSting, At::Target, "weave ranged: Serpent Sting");
    if (in.mana_pct >= 20 && Can(in, ArcaneShot)) return Cast(ArcaneShot, At::Target, "weave ranged: Arcane Shot");
    // Shares Aimed Shot's cooldown: the shot while moving, or the max-weaving filler.
    if (in.mana_pct >= 30 && Can(in, MultiShot)) return Cast(MultiShot, At::Target, "weave ranged: Multi-Shot");
    return Nothing("let Auto Shot finish, then run in");
}

inline Choice Hunter(Input const& in)
{
    HunterBuild const build = HunterBuildOf(in);
    if (Choice const upkeep = HunterUpkeep(in, build); upkeep.spell)
        return upkeep;
    if (!in.has_target) return Nothing("no target");
    switch (build)
    {
        case HunterBuild::BeastMastery: return HunterBeastMastery(in);
        case HunterBuild::SurvivalMelee: return HunterSurvivalMelee(in);
        case HunterBuild::SurvivalWeave: return HunterSurvivalWeave(in);
        default: return HunterMarksmanship(in);
    }
}

} // namespace LazyKey
