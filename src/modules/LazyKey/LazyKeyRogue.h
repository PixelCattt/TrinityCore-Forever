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

// LazyKey rules of the rogue (see LazyKeyRules.h): its spell ids, the spells the caller gathers facts for, and the rotation.
#pragma once

#include "LazyKeyCommon.h"

namespace LazyKey {

namespace Id {
constexpr uint32_t SinisterStrike = 1752, Eviscerate = 2098, SliceAndDice = 5171, Backstab = 53, Kick = 1766, Hemorrhage = 16511,
                   AdrenalineRush = 13750, BladeFlurry = 13877, ColdBlood = 14177, Riposte = 14251, GhostlyStrike = 14278,
                   Evasion = 5277, Ambush = 8676, CheapShot = 1833,
                   Garrote = 703, Rupture = 1943, Premeditation = 14183, Preparation = 14185, Opportunity = 14057,
                   // Forever-only
                   Mutilate = 399956,           // 60 energy, 2 combo points: the Assassination capstone
                   Shank = 1329549,             // 5 energy, 10 s cooldown, off-hand strike that gives 25 energy
                   Venom = 1329328,             // talent: Shank raises poison damage for 6 s (Combat Venom, Hemo Seal Fate, Assassination)
                   DeathMark = 1316709,         // finisher, 25 energy, 10 s cooldown: Deep Sub
                   BootKnife = 1329286,         // talent: Shank adds 2 combo points (Deep Sub)
                   GhostlyGarrote = 1329326,    // aura after Ghostly Strike: the next Garrote within 7 s needs no stealth
                   PuncturingWounds = 1224716,  // talent: Backstab crits (Combat Backstab, PvP)
                   FlawlessExecution = 1310711, // talent: Eviscerate costs 15 less
                   FlashOfSteel = 1329284;      // talent: Shank gives 15 more energy and has 2.5 s less cooldown
} // namespace Id

// Every spell (and proc aura) the rogue's rules look at: the caller fills known / ready / auras / cooldowns for these only.
inline std::vector<uint32_t> const& RogueSpells()
{
    using namespace Id;
    static std::vector<uint32_t> const spells = { SinisterStrike, Eviscerate, SliceAndDice, Backstab, Kick, Hemorrhage, AdrenalineRush,
        BladeFlurry, ColdBlood, GhostlyStrike, Evasion, CheapShot, Garrote, Rupture, Premeditation, Preparation, Opportunity,
        Mutilate, Shank, Venom, DeathMark, BootKnife, GhostlyGarrote, PuncturingWounds, FlawlessExecution, FlashOfSteel };
    return spells;
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
inline bool RogueOffGlobalCooldown(uint32_t id)
{
    using namespace Id;
    return id == ColdBlood || id == Evasion || id == Premeditation;
}

// While a channel of the player's runs: a spell worth cutting it for, or nothing.
inline Choice RogueWhileChanneling(Input const& in)
{
    (void)in;
    return Nothing("busy channelling");
}

// The builds of the Wowhead Forever talent-build guides (Forever has no hard specs: each plays its own list).
enum class RogueBuild : uint8_t { Assassination, CombatSword, CombatDagger, CombatVenom, DeepSub, HemoSealFate };

// Talent -> build (the talents a build takes and the others don't):
//   Death Mark 1316709 or Boot Knife 1329286                -> Deep Sub 12/8/31
//   Mutilate 399956                                          -> Assassination 31/19/1 (and the Mutilate PvP 31/8/12)
//   Hemorrhage 16511, more Assassination than Subtlety points -> Hemo Seal Fate 28/2/21; with more Subtlety points -> Deep Sub (levelling)
//   Blade Flurry 13877 or Adrenaline Rush 13750 with Puncturing Wounds 1224716 or Opportunity 14057 -> Combat Backstab 13/33/5
//   Blade Flurry with Venom 1329328 and no Adrenaline Rush   -> Combat Venom 21/30/0
//   Blade Flurry or Adrenaline Rush otherwise                -> Combat Sinister Strike 16/35/0
//   Puncturing Wounds + Opportunity + Preparation 14185      -> the PvP 16/14/21 dagger build: plays Combat Backstab
//   none of these (levelling): the tree with the most points, 1 Assassination, 2 Combat Sinister Strike, 3 Deep Sub.
inline RogueBuild RogueBuildOf(Input const& in)
{
    using namespace Id;
    if (Knows(in, DeathMark) || Knows(in, BootKnife)) return RogueBuild::DeepSub;
    if (Knows(in, Mutilate)) return RogueBuild::Assassination;
    if (Knows(in, Hemorrhage)) return Points(in, 1) > Points(in, 3) ? RogueBuild::HemoSealFate : RogueBuild::DeepSub;
    if (Knows(in, BladeFlurry) || Knows(in, AdrenalineRush))
    {
        if (Knows(in, PuncturingWounds) || Knows(in, Opportunity)) return RogueBuild::CombatDagger;
        if (Knows(in, Venom) && !Knows(in, AdrenalineRush)) return RogueBuild::CombatVenom;
        return RogueBuild::CombatSword;
    }
    if (Knows(in, PuncturingWounds) && Knows(in, Opportunity) && Knows(in, Preparation)) return RogueBuild::CombatDagger;
    switch (in.tree)
    {
        case 1: return RogueBuild::Assassination;
        case 3: return RogueBuild::DeepSub;
        default: return RogueBuild::CombatSword;
    }
}

// A target that lives long enough for a bleed or Slice and Dice to pay off (the guides' "alive for 6 seconds or longer").
inline bool RogueTargetLasts(Input const& in)
{
    return in.target_hp_pct >= 30 || ((in.target_boss || in.target_player || in.target_elite) && in.target_hp_pct > 5);
}
// A fight worth a long cooldown (Cold Blood, Blade Flurry).
inline bool RogueBigTarget(Input const& in) { return in.target_boss || in.target_player || in.target_elite; }
inline int EviscerateCost(Input const& in) { return Knows(in, Id::FlawlessExecution) ? 20 : 35; }
// Shank gives 25 energy (40 with Flash of Steel): only when none of it is lost at the 100 cap.
inline int ShankMaxEnergy(Input const& in) { return Knows(in, Id::FlashOfSteel) ? 60 : 75; }
// The aura is missing, or has less than `ms` left (an aura with no timing fact counts as up).
inline bool RogueDue(std::vector<uint32_t> const& on, std::vector<AuraFact> const& auras, uint32_t id, int ms)
{
    return !In(on, id) || (Find(auras, id) && LeftMs(auras, id) < ms);
}
// Slice and Dice missing or about to drop.
inline bool SliceAndDiceLow(Input const& in) { return RogueDue(in.on_self, in.self_auras, Id::SliceAndDice, 3000); }
// Slice and Dice safe for a few-point Eviscerate (or not known yet).
inline bool SliceAndDiceSafe(Input const& in) { return !Knows(in, Id::SliceAndDice) || !RogueDue(in.on_self, in.self_auras, Id::SliceAndDice, 6000); }
inline bool RuptureLow(Input const& in) { return RogueDue(in.on_target, in.target_auras, Id::Rupture, 2000); }
inline bool GarroteLow(Input const& in) { return RogueDue(in.on_target, in.target_auras, Id::Garrote, 2000); }

// Before every rogue list: the target checks, the interrupt and the life saver (utility the guides list first).
inline Choice RogueUtility(Input const& in)
{
    using namespace Id;
    if (in.target_casting && in.energy >= 25 && Can(in, Kick)) return Cast(Kick, At::Target, "interrupt: Kick");
    if (in.hp_pct <= 40 && in.target_on_me && Can(in, Evasion)) return Cast(Evasion, At::Self, "low health: Evasion");
    return Nothing("");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (the Mutilate PvP 31/8/12 rides along: fringe).
// Assassination 31/19/1 (Mutilate, Seal Fate, Relentless Strikes, Ruthlessness, Venom, Cold Blood). Opener: Garrote from behind,
// Mutilate from the front; then Slice and Dice at the fewest points, Shank on cooldown, Eviscerate from 3 points (Relentless Strikes)
// while Slice and Dice holds, Cold Blood on a 5-point Eviscerate, Mutilate. No AoE in this build.
inline Choice AssassinationDps(Input const& in)
{
    using namespace Id;
    if (in.stealthed && in.target_player && in.energy >= 60 && Can(in, CheapShot)) return Cast(CheapShot, At::Target, "stealth, a player: Cheap Shot");
    if (in.stealthed && in.target_behind && in.energy >= 50 && Can(in, Garrote)) return Cast(Garrote, At::Target, "stealth, behind: Garrote");
    if (in.stealthed && in.energy >= 60 && Can(in, Mutilate)) return Cast(Mutilate, At::Target, "stealth: Mutilate");
    if (Choice const c = RogueUtility(in); c.spell) return c;
    if (in.combo >= 1 && SliceAndDiceLow(in) && RogueTargetLasts(in) && in.energy >= 25 && Can(in, SliceAndDice))
        return Cast(SliceAndDice, At::Self, "Slice and Dice (fewest points)");
    if (in.in_combat && in.energy <= ShankMaxEnergy(in) && Can(in, Shank)) return Cast(Shank, At::Target, "Shank on cooldown");
    if (in.combo >= 5 && RogueBigTarget(in) && in.energy >= EviscerateCost(in) && Can(in, ColdBlood))
        return Cast(ColdBlood, At::Self, "5 points: Cold Blood");
    if (in.combo >= 5 && Can(in, Eviscerate))
        return in.energy >= EviscerateCost(in) ? Cast(Eviscerate, At::Target, "5 points: Eviscerate") : Nothing("pooling for Eviscerate");
    if (in.combo >= 3 && (SliceAndDiceSafe(in) || !RogueTargetLasts(in)) && in.energy >= EviscerateCost(in) && Can(in, Eviscerate))
        return Cast(Eviscerate, At::Target, "3+ points: Eviscerate (Relentless Strikes)");
    if (in.energy >= 60 && Can(in, Mutilate)) return Cast(Mutilate, At::Target, "builder: Mutilate");
    // Levelling, before Mutilate: Sinister Strike is the only builder.
    if (!Knows(in, Mutilate) && in.energy >= 45 && Can(in, SinisterStrike)) return Cast(SinisterStrike, At::Target, "builder: Sinister Strike");
    return Nothing("waiting for energy");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship.
// Combat Sinister Strike 16/35/0 (Adrenaline Rush, Blade Flurry, Cold Blood, Flawless Execution, Flash of Steel). Opener and
// cooldowns: Blade Flurry (20 % attack speed even on one target, cleave on two) with Adrenaline Rush; Slice and Dice; Shank;
// Cold Blood + Eviscerate at 5; Sinister Strike.
inline Choice CombatSwordDps(Input const& in)
{
    using namespace Id;
    if (in.stealthed && in.target_player && in.energy >= 60 && Can(in, CheapShot)) return Cast(CheapShot, At::Target, "stealth, a player: Cheap Shot");
    if (in.stealthed && in.target_behind && in.energy >= 50 && Can(in, Garrote)) return Cast(Garrote, At::Target, "stealth, behind: Garrote");
    if (Choice const c = RogueUtility(in); c.spell) return c;
    if (in.in_combat && (RogueBigTarget(in) || in.enemies_near_target >= 2) && in.energy >= 25 && Can(in, BladeFlurry))
        return Cast(BladeFlurry, At::Self, "Blade Flurry");
    if (in.in_combat && (in.target_boss || in.target_player) && (OnSelf(in, BladeFlurry) || !Can(in, BladeFlurry)) && Can(in, AdrenalineRush))
        return Cast(AdrenalineRush, At::Self, "boss: Adrenaline Rush with Blade Flurry");
    if (in.combo >= 1 && SliceAndDiceLow(in) && RogueTargetLasts(in) && in.energy >= 25 && Can(in, SliceAndDice))
        return Cast(SliceAndDice, At::Self, "Slice and Dice (fewest points)");
    if (in.in_combat && in.energy <= ShankMaxEnergy(in) && Can(in, Shank)) return Cast(Shank, At::Target, "Shank on cooldown");
    if (in.combo >= 5 && RogueBigTarget(in) && in.energy >= EviscerateCost(in) && Can(in, ColdBlood))
        return Cast(ColdBlood, At::Self, "5 points: Cold Blood");
    if (in.combo >= 5 && Can(in, Eviscerate))
        return in.energy >= EviscerateCost(in) ? Cast(Eviscerate, At::Target, "5 points: Eviscerate") : Nothing("pooling for Eviscerate");
    if (in.combo >= 3 && !RogueTargetLasts(in) && in.energy >= EviscerateCost(in) && Can(in, Eviscerate))
        return Cast(Eviscerate, At::Target, "dying target: Eviscerate");
    if (in.energy >= 45 && Can(in, SinisterStrike)) return Cast(SinisterStrike, At::Target, "builder: Sinister Strike");
    return Nothing("waiting for energy");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further (the PvP 16/14/21 rides along: fringe).
// Combat Backstab 13/33/5 (dagger main hand: Puncturing Wounds, Opportunity, Adrenaline Rush, Blade Flurry; no Cold Blood). Also the
// PvP 16/14/21 dagger build. As Combat Sinister Strike, but Eviscerate from 4 points and Backstab from behind.
inline Choice CombatDaggerDps(Input const& in)
{
    using namespace Id;
    if (in.stealthed && in.target_player && in.energy >= 60 && Can(in, CheapShot)) return Cast(CheapShot, At::Target, "stealth, a player: Cheap Shot");
    if (in.stealthed && in.target_behind && in.energy >= 50 && Can(in, Garrote)) return Cast(Garrote, At::Target, "stealth, behind: Garrote");
    if (Choice const c = RogueUtility(in); c.spell) return c;
    if (in.in_combat && (RogueBigTarget(in) || in.enemies_near_target >= 2) && in.energy >= 25 && Can(in, BladeFlurry))
        return Cast(BladeFlurry, At::Self, "Blade Flurry");
    if (in.in_combat && (in.target_boss || in.target_player) && (OnSelf(in, BladeFlurry) || !Can(in, BladeFlurry)) && Can(in, AdrenalineRush))
        return Cast(AdrenalineRush, At::Self, "boss: Adrenaline Rush with Blade Flurry");
    if (in.combo >= 1 && SliceAndDiceLow(in) && RogueTargetLasts(in) && in.energy >= 25 && Can(in, SliceAndDice))
        return Cast(SliceAndDice, At::Self, "Slice and Dice (fewest points)");
    if (in.in_combat && in.energy <= ShankMaxEnergy(in) && Can(in, Shank)) return Cast(Shank, At::Target, "Shank on cooldown");
    if (in.combo >= 5 && RogueBigTarget(in) && in.energy >= EviscerateCost(in) && Can(in, ColdBlood))
        return Cast(ColdBlood, At::Self, "5 points: Cold Blood");
    if (in.combo >= 4 && Can(in, Eviscerate))
        return in.energy >= EviscerateCost(in) ? Cast(Eviscerate, At::Target, "4+ points: Eviscerate") : Nothing("pooling for Eviscerate");
    if (in.combo >= 3 && !RogueTargetLasts(in) && in.energy >= EviscerateCost(in) && Can(in, Eviscerate))
        return Cast(Eviscerate, At::Target, "dying target: Eviscerate");
    if (in.target_behind && in.energy >= 60 && Can(in, Backstab)) return Cast(Backstab, At::Target, "builder, behind: Backstab");
    if (in.energy >= 45 && Can(in, SinisterStrike)) return Cast(SinisterStrike, At::Target, "builder, in front: Sinister Strike");
    return Nothing("waiting for energy");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further.
// Combat Venom 21/30/0 (Venom, Blade Flurry, Cold Blood; no Adrenaline Rush). Shank first among the spenders: with Venom it opens a
// 6 s poison window. Blade Flurry, Slice and Dice, Cold Blood + Eviscerate at 5, Sinister Strike.
inline Choice CombatVenomDps(Input const& in)
{
    using namespace Id;
    if (in.stealthed && in.target_player && in.energy >= 60 && Can(in, CheapShot)) return Cast(CheapShot, At::Target, "stealth, a player: Cheap Shot");
    if (in.stealthed && in.target_behind && in.energy >= 50 && Can(in, Garrote)) return Cast(Garrote, At::Target, "stealth, behind: Garrote");
    if (Choice const c = RogueUtility(in); c.spell) return c;
    if (in.in_combat && (RogueBigTarget(in) || in.enemies_near_target >= 2) && in.energy >= 25 && Can(in, BladeFlurry))
        return Cast(BladeFlurry, At::Self, "Blade Flurry");
    if (in.combo >= 1 && SliceAndDiceLow(in) && RogueTargetLasts(in) && in.energy >= 25 && Can(in, SliceAndDice))
        return Cast(SliceAndDice, At::Self, "Slice and Dice (fewest points)");
    if (in.in_combat && in.energy <= ShankMaxEnergy(in) && Can(in, Shank)) return Cast(Shank, At::Target, "Shank: Venom poison window");
    if (in.combo >= 5 && RogueBigTarget(in) && in.energy >= EviscerateCost(in) && Can(in, ColdBlood))
        return Cast(ColdBlood, At::Self, "5 points: Cold Blood");
    if (in.combo >= 5 && Can(in, Eviscerate))
        return in.energy >= EviscerateCost(in) ? Cast(Eviscerate, At::Target, "5 points: Eviscerate") : Nothing("pooling for Eviscerate");
    if (in.combo >= 3 && !RogueTargetLasts(in) && in.energy >= EviscerateCost(in) && Can(in, Eviscerate))
        return Cast(Eviscerate, At::Target, "dying target: Eviscerate");
    if (in.energy >= 45 && Can(in, SinisterStrike)) return Cast(SinisterStrike, At::Target, "builder: Sinister Strike");
    return Nothing("waiting for energy");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (Subtlety's one guide build; the spec itself is rare in PvE).
// Deep Sub 12/8/31 (Death Mark, Boot Knife, Ghostly Strike, Hemorrhage, Premeditation, Preparation): never Slice and Dice. Opener:
// Premeditation, Ghostly Strike + Garrote. Keep Garrote up through Ghostly Strike (its aura lets Garrote go out of stealth), Death Mark
// on cooldown at 4+ points above Rupture, Shank on cooldown (+2 points with Boot Knife), Hemorrhage to build.
inline Choice DeepSubDps(Input const& in)
{
    using namespace Id;
    if (in.stealthed && in.combo <= 3 && Can(in, Premeditation)) return Cast(Premeditation, At::Target, "stealth: Premeditation");
    if (in.stealthed && in.target_player && in.energy >= 60 && Can(in, CheapShot)) return Cast(CheapShot, At::Target, "stealth, a player: Cheap Shot");
    if ((in.stealthed || OnSelf(in, GhostlyGarrote)) && GarroteLow(in) && in.target_behind && in.energy >= 50 && Can(in, Garrote))
        return Cast(Garrote, At::Target, "Garrote (stealth or Ghostly Strike)");
    if (Choice const c = RogueUtility(in); c.spell) return c;
    // Garrote is kept up through Ghostly Strike: it lets the next Garrote go without stealth.
    if (GarroteLow(in) && RogueTargetLasts(in) && !OnSelf(in, GhostlyGarrote) && in.energy >= 40 && Can(in, GhostlyStrike))
        return Cast(GhostlyStrike, At::Target, "Garrote due: Ghostly Strike");
    if (in.combo >= 4 && in.energy >= 25 && Can(in, DeathMark)) return Cast(DeathMark, At::Target, "4+ points: Death Mark");
    if (in.combo >= 4 && RuptureLow(in) && RogueTargetLasts(in) && in.energy >= 25 && Can(in, Rupture))
        return Cast(Rupture, At::Target, "4+ points: Rupture");
    if (in.in_combat && in.combo <= 3 && in.energy <= ShankMaxEnergy(in) && Can(in, Shank)) return Cast(Shank, At::Target, "Shank (Boot Knife points)");
    // Five points with Rupture up and Death Mark not back soon (the guide is silent): Eviscerate rather than waste points.
    if (in.combo >= 5 && (!Knows(in, DeathMark) || CdLeft(in, DeathMark) > 3000) && (!RuptureLow(in) || !RogueTargetLasts(in))
        && in.energy >= EviscerateCost(in) && Can(in, Eviscerate))
        return Cast(Eviscerate, At::Target, "5 points, Rupture up: Eviscerate");
    if (in.combo >= 5) return Nothing("5 points: waiting for a finisher");
    if (in.energy >= 35 && Can(in, Hemorrhage)) return Cast(Hemorrhage, At::Target, "builder: Hemorrhage");
    // Levelling, before Hemorrhage.
    if (!Knows(in, Hemorrhage) && in.energy >= 45 && Can(in, SinisterStrike)) return Cast(SinisterStrike, At::Target, "builder: Sinister Strike");
    return Nothing("waiting for energy");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further.
// Hemo Seal Fate 28/2/21 (Hemorrhage, Ghostly Strike, Premeditation, Venom, Seal Fate, Relentless Strikes, Cold Blood). Opener:
// Premeditation, Garrote; then Slice and Dice at the fewest points, Garrote through Ghostly Strike, Rupture at 4+, Shank, Cold Blood +
// Eviscerate at 4+ (5 for Cold Blood), Hemorrhage.
inline Choice HemoSealFateDps(Input const& in)
{
    using namespace Id;
    if (in.stealthed && in.combo <= 3 && Can(in, Premeditation)) return Cast(Premeditation, At::Target, "stealth: Premeditation");
    if (in.stealthed && in.target_player && in.energy >= 60 && Can(in, CheapShot)) return Cast(CheapShot, At::Target, "stealth, a player: Cheap Shot");
    if ((in.stealthed || OnSelf(in, GhostlyGarrote)) && GarroteLow(in) && in.target_behind && in.energy >= 50 && Can(in, Garrote))
        return Cast(Garrote, At::Target, "Garrote (stealth or Ghostly Strike)");
    if (Choice const c = RogueUtility(in); c.spell) return c;
    if (in.combo >= 1 && SliceAndDiceLow(in) && RogueTargetLasts(in) && in.energy >= 25 && Can(in, SliceAndDice))
        return Cast(SliceAndDice, At::Self, "Slice and Dice (fewest points)");
    if (GarroteLow(in) && RogueTargetLasts(in) && !OnSelf(in, GhostlyGarrote) && in.energy >= 40 && Can(in, GhostlyStrike))
        return Cast(GhostlyStrike, At::Target, "Garrote due: Ghostly Strike");
    if (in.combo >= 4 && RuptureLow(in) && RogueTargetLasts(in) && in.energy >= 25 && Can(in, Rupture))
        return Cast(Rupture, At::Target, "4+ points: Rupture");
    if (in.in_combat && in.energy <= ShankMaxEnergy(in) && Can(in, Shank)) return Cast(Shank, At::Target, "Shank: Venom poison window");
    if (in.combo >= 5 && RogueBigTarget(in) && in.energy >= EviscerateCost(in) && Can(in, ColdBlood))
        return Cast(ColdBlood, At::Self, "5 points: Cold Blood");
    if (in.combo >= 4 && Can(in, Eviscerate))
        return in.energy >= EviscerateCost(in) ? Cast(Eviscerate, At::Target, "4+ points: Eviscerate") : Nothing("pooling for Eviscerate");
    if (in.combo >= 3 && !RogueTargetLasts(in) && in.energy >= EviscerateCost(in) && Can(in, Eviscerate))
        return Cast(Eviscerate, At::Target, "dying target: Eviscerate");
    if (in.energy >= 35 && Can(in, Hemorrhage)) return Cast(Hemorrhage, At::Target, "builder: Hemorrhage");
    if (!Knows(in, Hemorrhage) && in.energy >= 45 && Can(in, SinisterStrike)) return Cast(SinisterStrike, At::Target, "builder: Sinister Strike");
    return Nothing("waiting for energy");
}

inline Choice Rogue(Input const& in)
{
    if (!in.has_target) return Nothing("no target");
    if (!in.target_in_melee) return Nothing("target out of melee");
    switch (RogueBuildOf(in))
    {
        case RogueBuild::Assassination: return AssassinationDps(in);
        case RogueBuild::CombatDagger:  return CombatDaggerDps(in);
        case RogueBuild::CombatVenom:   return CombatVenomDps(in);
        case RogueBuild::DeepSub:       return DeepSubDps(in);
        case RogueBuild::HemoSealFate:  return HemoSealFateDps(in);
        default:                        return CombatSwordDps(in);
    }
}

} // namespace LazyKey
