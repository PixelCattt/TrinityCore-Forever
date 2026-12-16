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

// LazyKey rules of the warrior (see LazyKeyRules.h): its spell ids, the spells the caller gathers facts for, and the rotation.
#pragma once

#include "LazyKeyCommon.h"

namespace LazyKey {

namespace Id {
constexpr uint32_t HeroicStrike = 78, Rend = 772, Charge = 100, ThunderClap = 6343, Overpower = 7384, Revenge = 6572,
                   SunderArmor = 7386, ShieldBlock = 2565, Execute = 5308, Bloodthirst = 23881, MortalStrike = 12294, Whirlwind = 1680,
                   Cleave = 845, ShieldSlam = 23922, DemoralizingShout = 1160, BattleShout = 6673, Bloodrage = 2687, Taunt = 355,
                   ShieldBash = 72, Pummel = 6552, SweepingStrikes = 12292, LastStand = 12975, BattleStance = 2457,
                   DefensiveStance = 71, BerserkerStance = 2458, Slam = 1464, Hamstring = 1715, Intercept = 20252,
                   DeathWish = 12328, Recklessness = 1719,
                   // Forever
                   SpearingStrike = 1310222,   // Arms talent: 15 rage, 20 s cd, more damage to Giants and Dragonkin
                   RecklessSwings = 1329555,   // Fury talent: 15 s cd, costs health, the next swings generate extra rage
                   OverpowerProc = 1282733,    // Bloodthrill: a main-hand hit on a Rended target lets Overpower be used (5 s)
                   // Talents the builds are told apart by (passive: only `known` is read)
                   Weaponmaster = 1290261, Bloodthrill = 1289682, ImprovedSlam = 12862, ImprovedHeroicStrike = 12282,
                   ImprovedHamstring = 12289, Flurry = 12319, ImprovedWhirlwind = 1310315, DualWieldSpecialization = 23584,
                   TwoHandedWeaponSpecialization = 12163, GoreDrinker = 1323967;
} // namespace Id

// Every spell (and proc aura) the warrior's rules look at: the caller fills known / ready / auras / cooldowns for these only.
inline std::vector<uint32_t> const& WarriorSpells()
{
    using namespace Id;
    static std::vector<uint32_t> const spells = { HeroicStrike, Rend, Charge, ThunderClap, Overpower, Revenge, SunderArmor, ShieldBlock,
        Execute, Bloodthirst, MortalStrike, Whirlwind, Cleave, ShieldSlam, DemoralizingShout, BattleShout, Bloodrage, Taunt, ShieldBash,
        Pummel, SweepingStrikes, LastStand, BattleStance, DefensiveStance, BerserkerStance, Slam, Hamstring, Intercept, DeathWish,
        Recklessness, SpearingStrike, RecklessSwings, OverpowerProc, Weaponmaster, Bloodthrill, ImprovedSlam, ImprovedHeroicStrike,
        ImprovedHamstring, Flurry, ImprovedWhirlwind, DualWieldSpecialization, TwoHandedWeaponSpecialization, GoreDrinker };
    return spells;
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
// gcd 0 in the client's spell data: Charge, Intercept, Bloodrage, Sweeping Strikes, Last Stand, the stances.
inline bool WarriorOffGlobalCooldown(uint32_t id)
{
    using namespace Id;
    return id == HeroicStrike || id == Cleave || id == Bloodrage || id == LastStand || id == SweepingStrikes || id == Charge
        || id == Intercept || id == BattleStance || id == BerserkerStance;
}

// While a channel of the player's runs: a spell worth cutting it for, or nothing.
inline Choice WarriorWhileChanneling(Input const& in)
{
    (void)in;
    return Nothing("busy channelling");
}

// The damage builds of Wowhead Forever's warrior guides (Arms and Fury talent builds). Forever has no hard specs: a build is told
// apart by the talents it takes and the others do not.
//   Arms markers (no Fury build takes them): Mortal Strike, Sweeping Strikes, Spearing Strike, Weaponmaster, Bloodthrill, Improved Slam.
//   Fury markers (no Arms build takes them): Bloodthirst, Death Wish, Flurry, Reckless Swings, Improved Whirlwind,
//                                            Dual Wield Specialization.
//   Arms PvE 32/17/2       Arms markers + Improved Heroic Strike                -> ArmsRaidDps
//   Arms Leveling 35/16/0  Arms markers without it (any Arms build before it, and the PvP 35/16/0)  -> ArmsLevelingDps
//   Fury raid 17/34/0, Fury dungeon 17/34/0 (dual wield), 2H Fury 20/31/0      -> FuryDps (the guide gives these one list)
//   PvP builds have no list of their own (best effort): Arms PvP plays the levelling list (same points), Fury PvP the Fury list.
// Both kinds of marker, or none (a fresh character, a build the guides don't list): the tree with the most points, Fury for tree 2,
// the Arms levelling list otherwise (its first lines are what a warrior has before any talent: Rend, Heroic Strike).
enum class WarriorBuild : uint8_t { ArmsRaid, ArmsLeveling, Fury };

inline WarriorBuild WarriorBuildOf(Input const& in)
{
    using namespace Id;
    bool const arms = Knows(in, MortalStrike) || Knows(in, SweepingStrikes) || Knows(in, SpearingStrike) || Knows(in, Weaponmaster)
        || Knows(in, Bloodthrill) || Knows(in, ImprovedSlam);
    bool const fury = Knows(in, Bloodthirst) || Knows(in, DeathWish) || Knows(in, Flurry) || Knows(in, RecklessSwings)
        || Knows(in, ImprovedWhirlwind) || Knows(in, DualWieldSpecialization);
    bool const fury_side = fury && !arms ? true : arms && !fury ? false : in.tree == 2;
    if (fury_side)
        return WarriorBuild::Fury;
    if (Knows(in, ImprovedHeroicStrike)) return WarriorBuild::ArmsRaid;
    return WarriorBuild::ArmsLeveling;
}

inline bool WarriorFuryBuild(WarriorBuild b) { return b == WarriorBuild::Fury; }

// Overpower can be used: the target dodged (the spell's aura state), or a Bloodthrill proc.
inline bool OverpowerUp(Input const& in) { return Usable(in, Id::Overpower) || OnSelf(in, Id::OverpowerProc); }

// Rend bleeds everything but elementals and mechanicals (a refusal on another immune target blocks it for a few seconds).
inline bool Bleeds(Input const& in) { return in.creature_type != kElemental && in.creature_type != kMechanical; }

// Arms "don't rage-starve Mortal Strike": a filler on the global cooldown keeps 30 rage when Mortal Strike is (nearly) ready.
inline int ArmsKeep(Input const& in) { return Knows(in, Id::MortalStrike) && CdLeft(in, Id::MortalStrike) <= 1500 ? 30 : 0; }

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship.
// Arms PvE (Wowhead Forever, raid build 32/17/2): Rend kept up, Mortal Strike, Overpower, Execute woven in below 20 %, Spearing Strike
// before Slam on Giants and Dragonkin (its bonus) and after it otherwise, Slam (15 s cooldown in Forever), five Sunders and the
// lone warrior's debuffs on a boss, Heroic Strike only above 40 rage and never in the execute phase. Two or more enemies by the
// target: Sweeping Strikes (pooled for: Cleave stops 5 s before it returns), Cleave above 45 rage, Whirlwind.
inline Choice ArmsRaidDps(Input const& in)
{
    using namespace Id;
    bool const execute = in.target_hp_pct <= 20;
    bool const aoe = in.enemies_near_target >= 2;
    bool const boss = in.target_boss || in.target_elite;
    int const keep = ArmsKeep(in);
    if (in.target_boss && (execute || (aoe && OnSelf(in, SweepingStrikes))) && Can(in, Recklessness)) return Cast(Recklessness, At::Self, "boss, execute or sweep window: Recklessness");
    if (!OnSelf(in, BattleShout) && in.rage >= 10 && Can(in, BattleShout)) return Cast(BattleShout, At::Self, "Battle Shout");
    if (!OnTarget(in, Rend) && Bleeds(in) && (in.target_hp_pct >= 30 || boss) && in.rage >= 10 && Can(in, Rend)) return Cast(Rend, At::Target, "always maintain Rend");
    if (aoe && in.rage >= (keep ? 60 : 35) && Can(in, SweepingStrikes)) return Cast(SweepingStrikes, At::Self, "two or more: Sweeping Strikes");
    if (in.rage >= 30 && Can(in, MortalStrike)) return Cast(MortalStrike, At::Target, "Mortal Strike");
    if (OverpowerUp(in) && in.rage >= 5 && Can(in, Overpower)) return Cast(Overpower, At::Target, "Overpower");
    if (execute && in.rage >= 15 && Can(in, Execute)) return Cast(Execute, At::Target, "execute range: Execute");
    if (aoe && in.rage > 45 && (!Knows(in, SweepingStrikes) || CdLeft(in, SweepingStrikes) > 5000) && Can(in, Cleave))
        return Cast(Cleave, At::Target, "two or more, sweep not due: Cleave");
    // Whirlwind is a Berserker Stance strike and Arms fights in Battle Stance (no stance dancing): only if already in Berserker.
    if (aoe && in.form == Form::Berserker && in.rage >= 25 + keep && Can(in, Whirlwind)) return Cast(Whirlwind, At::Self, "two or more: Whirlwind");
    if ((in.creature_type == kGiant || in.creature_type == kDragonkin) && in.rage >= 15 + keep && Can(in, SpearingStrike))
        return Cast(SpearingStrike, At::Target, "Giant / Dragonkin: Spearing Strike before Slam");
    if (!execute && !in.moving && in.rage >= 15 + keep && Can(in, Slam)) return Cast(Slam, At::Target, "Slam");
    if (in.rage >= 15 + keep && Can(in, SpearingStrike)) return Cast(SpearingStrike, At::Target, "Spearing Strike");
    if (boss && Stacks(in.target_auras_any, SunderArmor) < 5 && in.rage >= 15 + keep && Can(in, SunderArmor)) return Cast(SunderArmor, At::Target, "boss: five Sunders");
    if (!aoe && !execute && in.rage > 40 && Can(in, HeroicStrike)) return Cast(HeroicStrike, At::Target, "above 40 rage: Heroic Strike");
    if (in.target_boss && !Find(in.target_auras_any, ThunderClap) && in.rage >= 20 + keep && Can(in, ThunderClap)) return Cast(ThunderClap, At::Self, "boss: Thunder Clap");
    if (in.target_boss && !Find(in.target_auras_any, DemoralizingShout) && in.rage >= 10 + keep && Can(in, DemoralizingShout))
        return Cast(DemoralizingShout, At::Self, "boss: Demoralizing Shout");
    return Nothing("waiting for rage");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (every Arms character levels through it).
// Arms levelling (35/16/0, and every Arms character before Improved Heroic Strike, and Arms PvP): Rend on what will live,
// Mortal Strike, Overpower, Execute, Slam. Heroic Strike stops rage coming in, so the guide puts it "very far down": only near the
// cap once a strike is known (before that it is the only damage button). Sweeping Strikes and Cleave for packs. Bloodrage is left
// out (the build skips Improved Bloodrage: health is worth more than its rage while questing).
inline Choice ArmsLevelingDps(Input const& in)
{
    using namespace Id;
    bool const execute = in.target_hp_pct <= 20;
    bool const aoe = in.enemies_near_target >= 2;
    int const keep = ArmsKeep(in);
    bool const strike_known = Knows(in, MortalStrike) || Knows(in, Slam);
    if (!OnSelf(in, BattleShout) && in.rage >= 10 && Can(in, BattleShout)) return Cast(BattleShout, At::Self, "Battle Shout");
    if (!OnTarget(in, Rend) && Bleeds(in) && in.target_hp_pct >= 40 && in.rage >= 10 && Can(in, Rend)) return Cast(Rend, At::Target, "Rend");
    if (aoe && in.rage >= (keep ? 60 : 35) && Can(in, SweepingStrikes)) return Cast(SweepingStrikes, At::Self, "two or more: Sweeping Strikes");
    if (in.rage >= 30 && Can(in, MortalStrike)) return Cast(MortalStrike, At::Target, "Mortal Strike");
    if (OverpowerUp(in) && in.rage >= 5 && Can(in, Overpower)) return Cast(Overpower, At::Target, "Overpower");
    if (execute && in.rage >= 15 && Can(in, Execute)) return Cast(Execute, At::Target, "execute range: Execute");
    if (aoe && in.rage > 45 && (!Knows(in, SweepingStrikes) || CdLeft(in, SweepingStrikes) > 5000) && Can(in, Cleave))
        return Cast(Cleave, At::Target, "two or more: Cleave");
    if (!execute && !in.moving && in.rage >= 15 + keep && Can(in, Slam)) return Cast(Slam, At::Target, "Slam");
    if (in.rage >= 15 + keep && Can(in, SpearingStrike)) return Cast(SpearingStrike, At::Target, "Spearing Strike");
    if (in.rage >= (strike_known ? 80 : 15) && Can(in, HeroicStrike)) return Cast(HeroicStrike, At::Target, strike_known ? "rage capping: Heroic Strike" : "Heroic Strike");
    return Nothing("waiting for rage");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship.
// Fury (Wowhead Forever: raid and dungeon 17/34/0 dual wield, 2H Fury 20/31/0; one list for all three), in Berserker Stance, no
// stance dancing: Battle Shout, Sunder only when the party is already sundering, Execute, Whirlwind, Bloodthirst, Overpower below
// 40 rage (only while still in Battle Stance), Heroic Strike above 65, Hamstring above 85 (Flurry and weapon procs). Two or more
// by the target: Whirlwind first, Overpower below 30, Cleave above 60 instead of Heroic Strike. Death Wish in a boss's execute or
// cleave phase, Recklessness with it. Reckless Swings (a talent every build takes, not in the rotation text) when rage runs dry.
inline Choice FuryDps(Input const& in)
{
    using namespace Id;
    bool const execute = in.target_hp_pct <= 20;
    bool const aoe = in.enemies_near_target >= 2;
    bool const strike_known = Knows(in, Bloodthirst) || Knows(in, Whirlwind);
    int const sunders = Stacks(in.target_auras_any, SunderArmor);
    if (in.target_boss && (execute || aoe) && in.rage >= 10 && Can(in, DeathWish)) return Cast(DeathWish, At::Self, "boss, execute or cleave phase: Death Wish");
    if (in.target_boss && OnSelf(in, DeathWish) && Can(in, Recklessness)) return Cast(Recklessness, At::Self, "with Death Wish: Recklessness");
    if (!OnSelf(in, BattleShout) && in.rage >= 10 && Can(in, BattleShout)) return Cast(BattleShout, At::Self, "Battle Shout");
    if ((in.target_boss || in.target_elite) && sunders >= 1 && (sunders < 5 || LeftMs(in.target_auras_any, SunderArmor) < 5000) && in.rage >= 15 &&
        Can(in, SunderArmor))
        return Cast(SunderArmor, At::Target, "the party sunders: keep Sunder Armor");
    if (aoe && in.rage >= 25 && Can(in, Whirlwind)) return Cast(Whirlwind, At::Self, "two or more: Whirlwind");
    if (execute && in.rage >= 15 && Can(in, Execute)) return Cast(Execute, At::Target, "execute range: Execute");
    if (in.rage >= 25 && Can(in, Whirlwind)) return Cast(Whirlwind, At::Self, "Whirlwind");
    if (in.rage >= 30 && Can(in, Bloodthirst)) return Cast(Bloodthirst, At::Target, "Bloodthirst");
    if (in.rage < 30 && in.hp_pct >= 50 && Can(in, RecklessSwings)) return Cast(RecklessSwings, At::Self, "low rage: Reckless Swings");
    if (in.form != Form::Berserker && OverpowerUp(in) && in.rage >= 5 && in.rage < (aoe ? 30 : 40) && Can(in, Overpower))
        return Cast(Overpower, At::Target, "Overpower below 40 rage");
    if (in.form == Form::Battle && !Knows(in, BerserkerStance) && !OnTarget(in, Rend) && Bleeds(in) && in.target_hp_pct >= 40 && in.rage >= 10 &&
        Can(in, Rend))
        return Cast(Rend, At::Target, "before Berserker Stance: Rend");
    if (aoe && in.rage > 60 && Can(in, Cleave)) return Cast(Cleave, At::Target, "two or more, above 60 rage: Cleave");
    if (!aoe && in.rage > (strike_known ? 65 : 15) && Can(in, HeroicStrike)) return Cast(HeroicStrike, At::Target, "rage dump: Heroic Strike");
    if (in.rage > 85 && Can(in, Hamstring)) return Cast(Hamstring, At::Target, "above 85 rage: Hamstring for procs");
    return Nothing("waiting for rage");
}

inline Choice Warrior(Input const& in)
{
    using namespace Id;
    bool const tank = in.role == Role::Tank;
    WarriorBuild const build = WarriorBuildOf(in);
    bool const fury = !tank && WarriorFuryBuild(build);
    if (tank && in.form != Form::Defensive && Can(in, DefensiveStance)) return Cast(DefensiveStance, At::Self, "tank: Defensive Stance");
    // Damage stance: Berserker for Fury once in the fight (Charge opens from Battle Stance), Battle for Arms. Not with rage to lose.
    if (fury && in.form != Form::Berserker && in.in_combat && in.rage <= 25 && Can(in, BerserkerStance))
        return Cast(BerserkerStance, At::Self, "Fury: Berserker Stance");
    if (!tank && !fury && (in.form == Form::Defensive || in.form == Form::Berserker) && in.rage <= 25 && Can(in, BattleStance))
        return Cast(BattleStance, At::Self, "damage: Battle Stance");
    if (!tank && fury && in.form == Form::Defensive && !Knows(in, BerserkerStance) && in.rage <= 25 && Can(in, BattleStance))
        return Cast(BattleStance, At::Self, "damage: Battle Stance");
    if (!in.has_target)
    {
        if (!OnSelf(in, BattleShout) && in.rage >= 10 && Can(in, BattleShout)) return Cast(BattleShout, At::Self, "no target: Battle Shout");
        return Nothing("no target");
    }
    if (!in.in_combat && !in.target_in_melee && in.form == Form::Battle && Can(in, Charge)) return Cast(Charge, At::Target, "opener: Charge");
    if (!tank && !in.in_combat && !in.target_in_melee && in.form == Form::Berserker && in.rage >= 10 && Can(in, Intercept))
        return Cast(Intercept, At::Target, "opener: Intercept");
    if (in.target_casting && in.target_in_melee)
    {
        if (Can(in, ShieldBash)) return Cast(ShieldBash, At::Target, "interrupt: Shield Bash");
        if (Can(in, Pummel)) return Cast(Pummel, At::Target, "interrupt: Pummel");
    }
    if (in.in_combat && in.rage < 20 && in.hp_pct >= 40 && (tank || build != WarriorBuild::ArmsLeveling) && Can(in, Bloodrage))
        return Cast(Bloodrage, At::Self, "low rage: Bloodrage");
    if (!in.target_in_melee) return Nothing("target out of melee");

    if (tank)
    {
        if (in.hp_pct <= 25 && Can(in, LastStand)) return Cast(LastStand, At::Self, "tank low: Last Stand");
        if (in.in_combat && in.target_attacking && !in.target_on_me && Can(in, Taunt)) return Cast(Taunt, At::Target, "target on someone else: Taunt");
        if (in.target_on_me && in.rage >= 10 && Can(in, ShieldBlock)) return Cast(ShieldBlock, At::Self, "tanking: Shield Block");
        if (Can(in, Revenge)) return Cast(Revenge, At::Target, "Revenge");
        if (in.rage >= 20 && Can(in, ShieldSlam)) return Cast(ShieldSlam, At::Target, "Shield Slam");
        if (in.rage >= 30 && Can(in, Bloodthirst)) return Cast(Bloodthirst, At::Target, "Bloodthirst");
        if (in.attackers_close >= 2 && in.rage >= 20 && Can(in, ThunderClap)) return Cast(ThunderClap, At::Self, "two or more on me: Thunder Clap");
        if (!OnTarget(in, DemoralizingShout) && in.rage >= 10 && in.in_combat && Can(in, DemoralizingShout))
            return Cast(DemoralizingShout, At::Self, "Demoralizing Shout");
        if (in.rage >= 50 && Can(in, HeroicStrike)) return Cast(HeroicStrike, At::Target, "rage to spare: Heroic Strike");
        if (in.rage >= 15 && Can(in, SunderArmor)) return Cast(SunderArmor, At::Target, "threat: Sunder Armor");
        return Nothing("tank: waiting for rage");
    }

    switch (build)
    {
        case WarriorBuild::ArmsRaid:     return ArmsRaidDps(in);
        case WarriorBuild::Fury:         return FuryDps(in);
        case WarriorBuild::ArmsLeveling:
        default:                         return ArmsLevelingDps(in);
    }
}

} // namespace LazyKey
