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

// LazyKey rules of the druid (see LazyKeyRules.h): its spell ids, the spells the caller gathers facts for, and the rotation.
#pragma once

#include "LazyKeyCommon.h"

namespace LazyKey {

namespace Id {
constexpr uint32_t Wrath = 5176, Moonfire = 8921, Rejuvenation = 774, HealingTouch = 5185, Regrowth = 8936, MarkOfTheWild = 1126,
                   Thorns = 467, BearForm = 5487, DireBearForm = 9634, CatForm = 768, Maul = 6807, Swipe = 779,
                   DemoralizingRoar = 99, Claw = 1082, Rake = 1822, Rip = 1079, FerociousBite = 22568, Shred = 5221,
                   FaerieFire = 770, FaerieFireFeral = 16857, InsectSwarm = 5570, Starfire = 2912, Enrage = 5229, Growl = 6795,
                   Bash = 5211, Swiftmend = 18562, DruidSwiftness = 17116, FrenziedRegeneration = 22842,
                   MoonkinForm = 24858, Innervate = 29166, NaturesGrace = 16880, Moonglow = 16845, LeaderOfThePack = 17007,
                   FeralFerocity = 16934,
                   // Forever-only
                   ShiftingPower = 1322605,     // cat: 55 % of base mana -> 40 energy, 8 s cooldown, on the global cooldown
                   Eclipse = 408248,            // talent: each Wrath stores 2 charges that speed up the next Starfires
                   EclipseCharges = 408255,     // the charges aura (up to 4, 15 s)
                   DruidClearcasting = 16870;   // Omen of Clarity's proc (Omen is baseline in Forever): the next spell or ability is free
} // namespace Id

// Every spell (and proc aura) the druid's rules look at: the caller fills known / ready / auras / cooldowns for these only.
inline std::vector<uint32_t> const& DruidSpells()
{
    using namespace Id;
    static std::vector<uint32_t> const spells = { Wrath, Moonfire, Rejuvenation, HealingTouch, Regrowth, MarkOfTheWild, Thorns, BearForm,
        DireBearForm, CatForm, Maul, Swipe, DemoralizingRoar, Claw, Rake, Rip, FerociousBite, Shred, FaerieFire, FaerieFireFeral,
        InsectSwarm, Starfire, Enrage, Growl, Bash, Swiftmend, DruidSwiftness, FrenziedRegeneration, MoonkinForm, Innervate,
        NaturesGrace, Moonglow, LeaderOfThePack, FeralFerocity, ShiftingPower, Eclipse, EclipseCharges, DruidClearcasting };
    return spells;
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
inline bool DruidOffGlobalCooldown(uint32_t id)
{
    using namespace Id;
    return id == Maul || id == DruidSwiftness || id == Enrage;
}

// While a channel of the player's runs: a spell worth cutting it for, or nothing.
inline Choice DruidWhileChanneling(Input const& in)
{
    (void)in;
    return Nothing("busy channelling");
}

// The damage builds of the Wowhead Forever guides. Feral: open world 9/33/9, pure cat 9/32/10, hybrid tank 9/32/10 and PvP 0/35/16
// all play the guide's one cat rotation (they differ in bear and utility talents: the tank comes from Bear Form or `.lazy tank`).
// Balance: PvE 31/0/13 and its flex variants 38/0/13 (crowd control), 35/0/16 (Dreamstate), PvP 33/0/18 all play the guide's one
// Wrath/Starfire rotation. Restoration fights with the caster spells when nobody needs a heal.
enum class DruidBuild : uint8_t { Feral, Balance, Restoration };

// Talent -> build (taken by one group of builds and by none of the other):
//   Moonkin Form 24858, Eclipse 408248, Insect Swarm 5570 (a Balance talent in Forever), Nature's Grace 16880, Moonglow 16845 -> Balance
//   Shifting Power 1322605, Leader of the Pack 17007, Ferocity 16934                                                         -> Feral
//   neither, or both (levelling): the tree with the most points (1 Balance, 2 Feral, 3 Restoration; none yet: Feral, as the spec).
inline DruidBuild DruidBuildOf(Input const& in)
{
    using namespace Id;
    bool const balance = Knows(in, MoonkinForm) || Knows(in, Eclipse) || Knows(in, InsectSwarm) || Knows(in, NaturesGrace) || Knows(in, Moonglow);
    bool const feral = Knows(in, ShiftingPower) || Knows(in, LeaderOfThePack) || Knows(in, FeralFerocity);
    if (balance && !feral) return DruidBuild::Balance;
    if (feral && !balance) return DruidBuild::Feral;
    switch (in.tree)
    {
        case 1: return DruidBuild::Balance;
        case 3: return DruidBuild::Restoration;
        default: return DruidBuild::Feral;
    }
}

// A target that lives long enough for a bleed or a dot to tick out (the guides' "alive for 6 seconds or longer").
inline bool DruidTargetLasts(Input const& in)
{
    // An elite at 25 % dies before a new bleed pays off in a group (live test 2026-12-06: Rake at 25 %); a boss or player lasts.
    return in.target_hp_pct >= 30 || ((in.target_boss || in.target_player) && in.target_hp_pct > 5);
}
// The player's bleed is missing from the target or has under a second left (one with no timing fact counts as up).
inline bool BleedDue(Input const& in, uint32_t id)
{
    return !OnTarget(in, id) || (Find(in.target_auras, id) && LeftMs(in.target_auras, id) < 1000);
}

// Bear Form: the tank (unchanged).
inline Choice DruidBear(Input const& in)
{
    using namespace Id;
    if (!in.has_target) return Nothing("no target");
    if (in.target_casting && in.rage >= 10 && Can(in, Bash)) return Cast(Bash, At::Target, "interrupt: Bash");
    if (in.in_combat && in.target_attacking && !in.target_on_me && Can(in, Growl)) return Cast(Growl, At::Target, "target on someone else: Growl");
    if (in.hp_pct <= 30 && Can(in, FrenziedRegeneration)) return Cast(FrenziedRegeneration, At::Self, "low: Frenzied Regeneration");
    if (in.in_combat && in.rage < 10 && in.hp_pct >= 50 && Can(in, Enrage)) return Cast(Enrage, At::Self, "low rage: Enrage");
    if (!in.target_in_melee) return Nothing("target out of melee");
    if (in.in_combat && !OnTarget(in, DemoralizingRoar) && in.rage >= 10 && Can(in, DemoralizingRoar))
        return Cast(DemoralizingRoar, At::Self, "Demoralizing Roar");
    if (in.attackers_close >= 2 && in.rage >= 20 && Can(in, Swipe)) return Cast(Swipe, At::Target, "two or more: Swipe");
    if (!OnTarget(in, FaerieFireFeral) && Can(in, FaerieFireFeral)) return Cast(FaerieFireFeral, At::Target, "Faerie Fire (Feral)");
    if (in.rage >= 15 && Can(in, Maul)) return Cast(Maul, At::Target, "Maul");
    return Nothing("waiting for rage");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (cat 9/32/10, 9/33/9 open world; the PvP 0/35/16 rides along: fringe).
// Feral cat DPS (every feral build): keep Rake and a 5-point Rip on a target that lasts, Shred (Claw in front) on Clearcasting,
// Ferocious Bite only on a dying target, Shifting Power when its 40 energy is not wasted, pool for Rip, Shred / Claw.
// Out of combat in caster form the buffs come first, then Cat Form. Before Cat Form (levelling below 20) the caster spells.
inline Choice FeralDps(Input const& in)
{
    using namespace Id;
    if (in.form != Form::Cat)
    {
        if (!in.in_combat && in.form == Form::None && !OnSelf(in, MarkOfTheWild) && Can(in, MarkOfTheWild))
            return Cast(MarkOfTheWild, At::Self, "out of combat: Mark of the Wild");
        if (!in.in_combat && in.form == Form::None && !OnSelf(in, Thorns) && Can(in, Thorns)) return Cast(Thorns, At::Self, "out of combat: Thorns");
        if (in.role != Role::Tank && Can(in, CatForm)) return Cast(CatForm, At::Self, "feral: Cat Form");
        if (Knows(in, CatForm)) return Nothing("waiting for Cat Form");
        // Levelling, no Cat Form yet.
        if (in.form == Form::None && in.hp_pct <= 40 && in.in_combat && !OnSelf(in, Rejuvenation) && Can(in, Rejuvenation))
            return Cast(Rejuvenation, At::Self, "hit: Rejuvenation on me");
        if (!in.has_target) return Nothing("no target");
        if (!in.target_in_range) return Nothing("target out of range");
        if (!OnTarget(in, Moonfire) && DruidTargetLasts(in) && Can(in, Moonfire)) return Cast(Moonfire, At::Target, "no Cat Form yet: Moonfire");
        if (Can(in, Wrath)) return Cast(Wrath, At::Target, "no Cat Form yet: Wrath");
        return Nothing("nothing ready");
    }
    if (!in.has_target) return Nothing("no target");
    if (!in.target_in_melee) return Nothing("target out of melee");
    bool const lasts = DruidTargetLasts(in);
    bool const clearcasting = OnSelf(in, DruidClearcasting);
    if (in.combo >= 4 && in.target_hp_pct <= (in.target_boss ? 3 : 15) && in.energy >= 35 && Can(in, FerociousBite))
        return Cast(FerociousBite, At::Target, "dying target: Ferocious Bite");
    if (lasts && BleedDue(in, Rake) && (in.energy >= 40 || clearcasting) && Can(in, Rake)) return Cast(Rake, At::Target, "Rake");
    if (in.combo >= 5 && lasts && BleedDue(in, Rip) && (in.energy >= 30 || clearcasting) && Can(in, Rip))
        return Cast(Rip, At::Target, "5 points: Rip");
    if (clearcasting && in.target_behind && Can(in, Shred)) return Cast(Shred, At::Target, "Clearcasting: Shred");
    if (clearcasting && Can(in, Claw)) return Cast(Claw, At::Target, "Clearcasting, in front: Claw");
    // Five points on a target not worth a Rip (trash): Bite instead of pooling.
    if (in.combo >= 5 && !lasts && in.energy >= 35 && Can(in, FerociousBite)) return Cast(FerociousBite, At::Target, "5 points, short fight: Ferocious Bite");
    // Levelling before Ferocious Bite: Rip is the only finisher.
    if (in.combo >= 5 && !Knows(in, FerociousBite) && !OnTarget(in, Rip) && in.energy >= 30 && Can(in, Rip)) return Cast(Rip, At::Target, "5 points: Rip");
    if (in.in_combat && in.energy <= 60 && in.mana_pct >= 30 && Can(in, ShiftingPower)) return Cast(ShiftingPower, At::Self, "Shifting Power (no energy wasted)");
    // Pool for the next Rip: points are full and Rip is up; spend only before the energy caps.
    if (in.combo >= 5 && in.energy < 90) return Nothing("5 points, Rip up: pooling energy");
    if (in.target_behind && in.energy >= 60 && Can(in, Shred)) return Cast(Shred, At::Target, "behind: Shred");
    if (in.energy >= 45 && Can(in, Claw)) return Cast(Claw, At::Target, "builder: Claw");
    return Nothing("waiting for energy");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (31/0/13 and its PvE flex builds; the PvP 33/0/18 rides along: fringe).
// Balance (every Balance build) and, when nobody needs a heal, Restoration. Never Cat Form. Moonkin Form for damage; Insect Swarm, then
// Moonfire (dropped first when mana is short) on a target that lasts; Starfire on Eclipse charges or Clearcasting; Wrath to bank Eclipse
// and as the low-mana spam. Innervate on self at 10 % mana. Before Eclipse (levelling): Starfire at good mana, Wrath when low.
inline Choice BalanceDps(Input const& in)
{
    using namespace Id;
    if (!in.in_combat && in.form == Form::None)
    {
        if (!OnSelf(in, MarkOfTheWild) && Can(in, MarkOfTheWild)) return Cast(MarkOfTheWild, At::Self, "out of combat: Mark of the Wild");
        if (!OnSelf(in, Thorns) && Can(in, Thorns)) return Cast(Thorns, At::Self, "out of combat: Thorns");
    }
    if (in.form == Form::None && in.hp_pct <= 40 && in.in_combat && !OnSelf(in, Rejuvenation) && Can(in, Rejuvenation))
        return Cast(Rejuvenation, At::Self, "hit: Rejuvenation on me");
    // Moonkin Form stops healing spells: only for a damage dealer.
    if (in.role == Role::Dps && in.form != Form::Moonkin && Can(in, MoonkinForm)) return Cast(MoonkinForm, At::Self, "balance: Moonkin Form");
    if (!in.has_target) return Nothing("no target");
    if (!in.target_in_range) return Nothing("target out of range");
    bool const lasts = DruidTargetLasts(in);
    if (in.in_combat && in.mana_pct <= 10 && Can(in, Innervate)) return Cast(Innervate, At::Self, "10 % mana: Innervate");
    // One druid's Faerie Fire is enough: none if anyone's (or a feral's) is on the target.
    if ((in.target_boss || in.target_player) && !Find(in.target_auras_any, FaerieFire) && !Find(in.target_auras_any, FaerieFireFeral)
        && Can(in, FaerieFire))
        return Cast(FaerieFire, At::Target, "Faerie Fire");
    if (lasts && !OnTarget(in, InsectSwarm) && Can(in, InsectSwarm)) return Cast(InsectSwarm, At::Target, "Insect Swarm");
    if (lasts && !OnTarget(in, Moonfire) && in.mana_pct >= 30 && Can(in, Moonfire)) return Cast(Moonfire, At::Target, "Moonfire");
    if (Stacks(in.self_auras, EclipseCharges) >= 1 && Can(in, Starfire)) return Cast(Starfire, At::Target, "Eclipse: Starfire");
    if (OnSelf(in, DruidClearcasting) && Can(in, Starfire)) return Cast(Starfire, At::Target, "Clearcasting: Starfire");
    if (!Knows(in, Eclipse) && in.mana_pct >= 40 && Can(in, Starfire)) return Cast(Starfire, At::Target, "no Eclipse yet: Starfire");
    if (Can(in, Wrath)) return Cast(Wrath, At::Target, "Wrath (banks Eclipse)");
    return Nothing("nothing ready");
}

inline Choice Druid(Input const& in)
{
    using namespace Id;
    // The form the role wants: a tank goes to Bear Form; in Bear Form the druid tanks.
    if (in.role == Role::Tank && in.form != Form::Bear)
        if (uint32_t const bear = FirstCan(in, { DireBearForm, BearForm }))
            return Cast(bear, At::Self, "tank: Bear Form");
    if (in.form == Form::Bear) return DruidBear(in);
    switch (DruidBuildOf(in))
    {
        case DruidBuild::Feral: return FeralDps(in);
        default:                return BalanceDps(in);
    }
}

} // namespace LazyKey
