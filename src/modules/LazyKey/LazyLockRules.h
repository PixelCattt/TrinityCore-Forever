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


// One-button warlock ("lazy lock"): the decision, on plain numbers.
//
// A press of the key gives the single next spell to cast on the player's target, from what the warlock knows, what is ready, what
// is already on the target and the resources. LazyLockPress.cpp gathers those facts from the live Player and casts the answer; this
// header holds no game objects, so the order of the rules is unit-tested (tests/game/LazyLockRules.cpp, LazyLockSpecRules.cpp).
//
// Forever has no hard specs: the warlock plays the BUILD its talents make (Wowhead Forever's talent-build guides), chosen by the
// talents that build takes and the others don't (BuildOf), the tree with the most points only for a build the guides don't list.
// Each build has its own priority list (WrackDps, ShadowBoltAfflictionDps, DemoFireDps, DemoShadowDps, DestructionDps,
// LevelingDps); a spell not learned yet is skipped, never replaced by another build's.
//
// Every build shares the frame around its list, first rule that applies wins:
//   1. busy       a cast going: nothing, except a Wrack channel clipped for a due DoT or a Shadow Trance proc, and a Hellfire
//                 channel cut by Death Coil when health runs low
//   2. emergency  Death Coil <=30% hp; an enemy hitting the warlock in melee range: Death Coil, then Howl of Terror on two or more,
//                 then Fear (outside dungeons and raids, or on a player; never a boss); Life Tap <=25% mana while healthy
//   3. upkeep     with no enemy selected: Demon Armor; out of combat the build's demon (summoned, sacrificed, or the kept one; never a
//                 summon that would undo Demonic Sacrifice); Soul Link with a demon out
//   4. the build's list (Forever: a target carries one Bane of ours AND one Curse of ours; trinkets, racial and Amplify Curse cost
//                 no global cooldown: the caller casts them and picks again in the same press)
//   5. tail       Life Tap while moving; the wand when nothing else (each list has Drain Soul on a dying mob out of dungeons
//                 when shards are low before its filler)
// `blocked` lets the caller take a spell out of the choice for a while (it failed for want of a shard, mana, ...): the rest
// of the list moves up instead of the key repeating the same refused cast.
#pragma once

#include <array>
#include <cstdint>
#include <initializer_list>

namespace LazyLock {

enum Cast : uint8_t
{
    None = 0,
    DemonArmor,        // Demon Skin below its level
    SummonImp,
    SummonVoidwalker,
    SummonSayaad,      // Forever's Succubus
    DemonicSacrifice,
    SoulLink,
    DeathCoil,
    DrainLife,
    LifeTap,
    ShadowBoltTrance,  // the Nightfall instant bolt
    Racial,            // Blood Fury / Berserking / Eureka!
    AmplifyCurse,
    CurseOfTongues,
    CurseOfElements,
    CurseOfRecklessness,
    BaneOfAgony,       // Forever: Curse of Agony / Doom are Banes, one per warlock on a target, beside one Curse
    BaneOfDoom,
    Corruption,
    Immolate,
    SiphonLife,
    Wrack,             // Forever Affliction channel: our Corruption, Siphon Life and Bane of Agony tick twice as fast during it
    Conflagrate,
    Shadowburn,
    SoulFire,
    SearingPain,
    Incinerate,        // Forever Destruction filler
    Hellfire,
    DrainSoul,
    ShadowBolt,
    Wand,
    Fear,
    HowlOfTerror,
    Trinket1,          // on-use trinket in the top trinket slot
    Trinket2,
    Count
};
static_assert(Count <= 64, "the masks are 64 bits");

// Talents that tell the builds apart (passives: not castable, only known). The castable talents (Wrack, Demonic Sacrifice, Soul Link,
// Incinerate, Conflagrate, Shadowburn, Siphon Life, Amplify Curse) are read from `known`.
enum Talent : uint8_t
{
    ShadowMastery = 0,   // 18271: Affliction 25 points, both Affliction raid builds
    DemonicPact,         // 425464: Demonology 30 points, both Demonology builds
    ImprovedImp,         // 18694: the Imp builds (Demonology Fire, Destruction Imp)
    ImprovedSayaad,      // 18754: Demonology Shadow
    ImprovedShadowBolt,  // 17793: Demonology Shadow, SM Ruin
    Aftermath,           // 18119: Demonology Fire, Destruction
    ShadowAndFlame,      // 426316: Destruction (5/5: Shadowburn refunds its shard, Conflagrate keeps Immolate)
    DemonicBrand,        // 1293695: Searing Pain brands the target
    DemonicEnergies,     // 1225214: Life Tap fills the demon's mana
    TalentCount
};

enum class Pet : uint8_t { None, Imp, Voidwalker, Sayaad, Felhunter, Other };

enum class Build : uint8_t { Leveling, Wrack, ShadowBoltAffliction, DemoFire, DemoShadow, Destruction };

constexpr uint64_t Bit(Cast s) { return uint64_t(1) << s; }
constexpr uint32_t TBit(Talent t) { return 1u << t; }

struct Input
{
    uint64_t known = 0;          // Bit(spell): in the spellbook (any rank)
    uint64_t ready = 0;          // Bit(spell): off cooldown and global cooldown
    uint64_t on_target = 0;      // Bit(spell): this warlock's own aura of it is on the target
    uint64_t on_target_any = 0;  // Bit(spell): anyone's aura of it is on the target (another warlock's curse)
    uint64_t blocked = 0;        // Bit(spell): refused lately (no shard, no mana, ...): leave it out
    uint32_t talents = 0;        // TBit(talent): learned
    std::array<int, Count> target_left_ms = {};  // ms our aura of the spell has left on the target (0 = not there or unknown)
    std::array<int, 3> points = {};              // talent points per tree (Affliction, Demonology, Destruction)

    bool casting = false;        // a cast or channel is going
    bool channeling_wrack = false;
    bool channeling_hellfire = false;
    bool gcd = false;            // the global cooldown is running (the next press picks again)
    bool in_combat = false;
    bool in_group = false;
    bool moving = false;         // only instants
    bool has_target = false;     // a living enemy is selected
    bool target_caster = false;  // the target has a mana pool (Curse of Tongues slows its casts)
    bool target_boss = false;
    bool target_elite = false;
    bool target_in_range = true; // within cast range (30y)
    bool has_pet = false;
    Pet pet = Pet::None;         // the living demon out
    int pet_mana_pct = 100;
    bool armor_up = false;
    bool trance = false;         // Shadow Trance proc on the warlock
    bool decimation = false;     // Decimation proc on the warlock (Soul Fire faster, no shard)
    bool sacrificed = false;     // a Demonic Sacrifice buff is on the warlock (summoning cancels it, unless Demonic Pact and another demon)
    bool soul_link_up = false;
    bool brand_up = false;       // our Demonic Brand is on the target
    bool wand_equipped = false;
    bool wand_shooting = false;  // the wand is already on auto-repeat
    bool target_player = false;  // the target is a player (PvP)
    bool target_close = false;   // the target is in melee range (8y) and attacking the warlock
    bool target_feared = false;  // the target is already feared or horrified
    bool fear_safe = true;       // a feared mob running off is fine here (outside dungeons and raids)
    int attackers_close = 0;     // enemies attacking the warlock within Howl of Terror's 10y

    int hp_pct = 100;
    int mana_pct = 100;
    int target_hp_pct = 100;
    int soul_shards = 0;
};

// A spell with a cast time or a channel: not while moving.
constexpr bool HasCastTime(Cast s)
{
    switch (s)
    {
        case SummonImp: case SummonVoidwalker: case SummonSayaad: case DrainLife: case Immolate: case Wrack: case SoulFire:
        case SearingPain: case Incinerate: case Hellfire: case DrainSoul: case ShadowBolt: case Fear:
            return true;
        default:
            return false;
    }
}

inline bool Knows(Input const& in, Cast s) { return (in.known & Bit(s)) != 0; }
inline bool Has(Input const& in, Talent t) { return (in.talents & TBit(t)) != 0; }
inline bool Can(Input const& in, Cast s)
{
    return Knows(in, s) && (in.ready & Bit(s)) && !(in.blocked & Bit(s)) && !(in.moving && HasCastTime(s));
}
inline bool Up(Input const& in, Cast s) { return (in.on_target & Bit(s)) != 0; }
inline bool UpAny(Input const& in, Cast s) { return (in.on_target_any & Bit(s)) != 0; }
// Our aura of it is missing, or will be gone before the next cast is done (`ms`: a global cooldown, or the cast time).
inline bool Due(Input const& in, Cast s, int ms = 1500)
{
    return !Up(in, s) || (in.target_left_ms[s] > 0 && in.target_left_ms[s] <= ms);
}

// Do not sink dots into a mob that is about to die (bosses always get them).
inline bool DotWorthwhile(Input const& in)
{
    return in.mana_pct >= 10 && (in.target_boss || in.target_hp_pct >= 35);
}

// Costs no global cooldown: cast it and pick again in the same press.
constexpr bool OffGlobalCooldown(Cast s) { return s == Racial || s == AmplifyCurse || s == Trinket1 || s == Trinket2; }

// A fight worth a cooldown: a boss, a player, or a target still above half health.
inline bool LongFight(Input const& in) { return in.target_boss || in.target_player || in.target_hp_pct >= 50; }

// The tree with the most points (1-3), 0 with none spent; the first on a tie.
inline int TreeOf(Input const& in)
{
    int best = 0;
    for (int t = 0; t < 3; ++t)
        if (in.points[t] > 0 && (best == 0 || in.points[t] > in.points[best - 1]))
            best = t + 1;
    return best;
}

// The build, by the talents only it takes (Wowhead Forever talent-build guides, 2026-12):
//   Wrack known                                  -> Wrack (35/11/5)
//   Incinerate or Shadow and Flame known         -> Destruction (Sayaad 14/4/33, Imp 14/6/31, Sacrifice 7/11/33, dungeon; PvP 0/16/35)
//   Demonic Pact + (Improved Imp or Aftermath)   -> Demonology Fire (2/31/18, also the dungeon build)
//   Demonic Pact otherwise                       -> Demonology Shadow (2/31/18 with Improved Sayaad / Improved Shadow Bolt; the PvP
//                                                   Pact builds 20/31/0, 7/33/11 play its Shadow Bolt list)
//   Shadow Mastery known                         -> Shadow Bolt Affliction ("SM Ruin" 30/0/21 and its dungeon variant)
//   (the PvP Soul Link builds 0/21/30 and 16/24/11 have no list of their own, PvP being best effort: they go by the deepest tree)
//   none of these: by the deepest tree (1 SM Ruin list, 2 Demonology by Improved Imp, 3 Destruction), no points at all: Leveling.
inline Build BuildOf(Input const& in)
{
    if (Knows(in, Wrack)) return Build::Wrack;
    if (Knows(in, Incinerate) || Has(in, ShadowAndFlame)) return Build::Destruction;
    if (Has(in, DemonicPact)) return Has(in, ImprovedImp) || Has(in, Aftermath) ? Build::DemoFire : Build::DemoShadow;
    if (Has(in, ShadowMastery)) return Build::ShadowBoltAffliction;
    switch (TreeOf(in))
    {
        case 1: return Build::ShadowBoltAffliction;
        case 2: return Has(in, ImprovedImp) ? Build::DemoFire : Build::DemoShadow;
        case 3: return Build::Destruction;
        default: return Build::Leveling;
    }
}

// The demon a build keeps out, and the one it sacrifices first (None: no sacrifice).
struct PetPlan
{
    Cast keep = None;
    Cast sacrifice = None;
};

inline Cast FirstKnown(Input const& in, Cast a, Cast b, Cast c)
{
    for (Cast s : { a, b, c })
        if (s != None && Knows(in, s)) return s;
    return None;
}

inline PetPlan PetPlanOf(Input const& in, Build b)
{
    bool const sacrifice = Knows(in, DemonicSacrifice);
    bool const pact = Has(in, DemonicPact);
    switch (b)
    {
        // Wrack: sacrifice the Imp (Forever: +15 % Shadow) and play with no demon.
        case Build::Wrack:
            return sacrifice ? PetPlan{ None, SummonImp } : PetPlan{ FirstKnown(in, SummonImp, None, None), None };
        // SM Ruin keeps the Sayaad out.
        case Build::ShadowBoltAffliction:
            return { FirstKnown(in, SummonSayaad, SummonVoidwalker, SummonImp), None };
        // Fire: the Sayaad sacrificed, the Imp out (Demonic Pact keeps the buff). Before Pact: just the Imp.
        case Build::DemoFire:
            return { FirstKnown(in, SummonImp, None, None), sacrifice && pact ? SummonSayaad : None };
        // Shadow: the Imp sacrificed, the Sayaad out.
        case Build::DemoShadow:
            return { FirstKnown(in, SummonSayaad, SummonVoidwalker, SummonImp), sacrifice && pact ? SummonImp : None };
        // Destruction: the Imp build (Improved Imp), the Sacrifice build (the Sayaad sacrificed, no demon), else the Sayaad.
        case Build::Destruction:
            if (Has(in, ImprovedImp)) return { FirstKnown(in, SummonImp, None, None), None };
            if (sacrifice && !pact) return { None, SummonSayaad };
            return { FirstKnown(in, SummonSayaad, SummonVoidwalker, SummonImp), None };
        // Levelling: the Voidwalker takes the hits.
        case Build::Leveling:
        default:
            return { FirstKnown(in, SummonVoidwalker, SummonImp, None), None };
    }
}

constexpr Pet PetOf(Cast summon)
{
    return summon == SummonImp ? Pet::Imp : summon == SummonVoidwalker ? Pet::Voidwalker : summon == SummonSayaad ? Pet::Sayaad : Pet::None;
}

struct Picked
{
    Cast cast = None;
    char const* why = "";
};
inline Picked P(Cast c, char const* why) { return { c, why }; }

// --- Steps the build lists share (each one line of a list) ------------------------------------------------------------------------

// The Bane: Doom on a boss with a minute or more left (no fight-time fact: a boss above 25 %), never on a player; else Amplify
// Curse + Agony. `agony_only`: the Wrack build (Wrack speeds up Agony, not Doom).
inline Picked BaneStep(Input const& in, bool agony_only)
{
    if (!DotWorthwhile(in)) return {};
    if (Up(in, BaneOfDoom)) return {};
    bool const doom = !agony_only && in.target_boss && !in.target_player && in.target_hp_pct > 25 && Can(in, BaneOfDoom);
    if (doom) return P(BaneOfDoom, "Bane of Doom: boss, a minute or more left");
    if (!Due(in, BaneOfAgony)) return {};
    if (Can(in, AmplifyCurse) && Can(in, BaneOfAgony)) return P(AmplifyCurse, "before Bane of Agony");
    if (Can(in, BaneOfAgony)) return P(BaneOfAgony, "Bane of Agony missing");
    return {};
}

// The Curse (beside the Bane): Tongues on a casting mob when solo; in a group or on a boss, elite or player the raid curse, Curse
// of the Elements (it also raises our own damage), Recklessness when another warlock's Elements is already there. Never another
// warlock's same curse, never over one of ours.
inline Picked CurseStep(Input const& in)
{
    if (!DotWorthwhile(in)) return {};
    if (Up(in, CurseOfTongues) || Up(in, CurseOfElements) || Up(in, CurseOfRecklessness)) return {};
    if (in.target_caster && !in.in_group && !in.target_boss && !UpAny(in, CurseOfTongues) && Can(in, CurseOfTongues))
        return P(CurseOfTongues, "caster: Curse of Tongues");
    if (!(in.in_group || in.target_boss || in.target_elite || in.target_player)) return {};
    if (!UpAny(in, CurseOfElements) && Can(in, CurseOfElements)) return P(CurseOfElements, "curse missing: Elements");
    if (UpAny(in, CurseOfElements) && !UpAny(in, CurseOfRecklessness) && Can(in, CurseOfRecklessness))
        return P(CurseOfRecklessness, "Elements is another's: Recklessness");
    return {};
}

inline Picked DotStep(Input const& in, Cast s, int ms, char const* why)
{
    if (DotWorthwhile(in) && Due(in, s, ms) && Can(in, s)) return P(s, why);
    return {};
}

// Trinkets, then the racial, on a fight that will last; once the DoTs are up (each list puts this line after them).
inline Picked CooldownStep(Input const& in)
{
    if (!in.in_combat || !LongFight(in)) return {};
    if (Can(in, Trinket1)) return P(Trinket1, "long fight: trinket 1");
    if (Can(in, Trinket2)) return P(Trinket2, "long fight: trinket 2");
    if (in.mana_pct >= 30 && Can(in, Racial)) return P(Racial, "long fight: racial");
    return {};
}

// Demonic Energies: Life Tap also fills the Imp's mana; tap when it runs dry.
inline Picked ImpManaStep(Input const& in)
{
    if (Has(in, DemonicEnergies) && in.pet == Pet::Imp && in.pet_mana_pct < 25 && in.mana_pct < 95 && in.hp_pct >= 50 && Can(in, LifeTap))
        return P(LifeTap, "Imp out of mana: Life Tap");
    return {};
}

// Solo, three or more on the warlock and health to spare: Hellfire (never in a group: self damage, pulls mobs off the tank).
inline Picked HellfireStep(Input const& in)
{
    if (!in.in_group && in.attackers_close >= 3 && in.hp_pct >= 60 && in.mana_pct >= 20 && Can(in, Hellfire))
        return P(Hellfire, "solo, three in melee: Hellfire");
    return {};
}

inline Picked TranceStep(Input const& in)
{
    if (in.trance && in.mana_pct >= 8 && Can(in, ShadowBoltTrance)) return P(ShadowBoltTrance, "Shadow Trance proc");
    return {};
}

// Vanilla Shadowburn: a finisher in the last 20 %, keeping one shard.
inline Picked ShadowburnFinisherStep(Input const& in)
{
    if (in.mana_pct >= 10 && in.target_hp_pct <= 20 && in.soul_shards >= 2 && Can(in, Shadowburn)) return P(Shadowburn, "execute");
    return {};
}

// Solo convenience (not in the guides): Drain Soul on a dying ordinary mob out of dungeons, for the shards.
inline Picked DrainSoulStep(Input const& in)
{
    if (!in.target_boss && in.fear_safe && in.target_hp_pct <= 25 && in.soul_shards < 6 && in.mana_pct >= 10 && Can(in, DrainSoul))
        return P(DrainSoul, "dying mob, shards low");
    return {};
}

#define LAZYLOCK_STEP(expr) do { Picked const p_ = (expr); if (p_.cast != None) return p_; } while (0)
#define LAZYLOCK_RULE(cond, spell, why) do { if (cond) return P(spell, why); } while (0)

// --- The build lists -----------------------------------------------------------------------------------------------------------

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship.
// Wrack (35/11/5): markers Wrack 1316697 (and Soul Siphon, Pandemic, Malevolence, Demonic Sacrifice of the Imp).
// Bane of Agony (Amplify first), Curse, Corruption, Siphon Life, Trance bolt, cooldowns, Life Tap <40 % before a new Wrack, Wrack.
// No hard-cast Shadow Bolt, no Immolate (Fire: Soul Siphon doesn't count it), no Doom (Wrack doesn't speed it up).
inline Picked WrackDps(Input const& in)
{
    LAZYLOCK_STEP(BaneStep(in, true));
    LAZYLOCK_STEP(CurseStep(in));
    LAZYLOCK_STEP(DotStep(in, Corruption, 1500, "Corruption missing"));
    LAZYLOCK_STEP(DotStep(in, SiphonLife, 1500, "Siphon Life missing"));
    LAZYLOCK_STEP(TranceStep(in));
    LAZYLOCK_STEP(CooldownStep(in));
    LAZYLOCK_STEP(HellfireStep(in));
    // No mana comes back while channelling: tap at ~40 % between two Wracks, while healthy.
    LAZYLOCK_RULE(in.mana_pct < 40 && in.hp_pct >= 50 && Can(in, LifeTap), LifeTap, "mana <40% before Wrack");
    LAZYLOCK_STEP(DrainSoulStep(in));
    LAZYLOCK_RULE(in.mana_pct >= 5 && Can(in, Wrack), Wrack, "filler: Wrack");
    return {};
}

// While channelling Wrack: stop it when something higher is due (it ticks every second, so a clip costs little).
inline Picked WrackClip(Input const& in)
{
    if (BuildOf(in) != Build::Wrack) return P(None, "busy channelling");
    if (DotWorthwhile(in) && Due(in, BaneOfAgony) && Can(in, BaneOfAgony))
        return P(Can(in, AmplifyCurse) ? AmplifyCurse : BaneOfAgony, "Wrack clipped: Bane of Agony due");
    if (DotWorthwhile(in) && Due(in, Corruption) && Can(in, Corruption)) return P(Corruption, "Wrack clipped: Corruption due");
    if (DotWorthwhile(in) && Due(in, SiphonLife) && Can(in, SiphonLife)) return P(SiphonLife, "Wrack clipped: Siphon Life due");
    if (in.trance && Can(in, ShadowBoltTrance)) return P(ShadowBoltTrance, "Wrack clipped: Shadow Trance");
    return P(None, "channelling Wrack");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (SM Ruin 30/0/21 and its dungeon build).
// Shadow Bolt Affliction, "SM Ruin" (30/0/21; dungeon: + Shadowburn): markers Shadow Mastery 18271 without Wrack / Pact.
// Trance bolt at once, Bane (Doom on a boss, else Amplify + Agony), Curse, Corruption, Siphon Life, Immolate, cooldowns,
// Shadowburn (dungeon build: finisher or on the move), Shadow Bolt.
inline Picked ShadowBoltAfflictionDps(Input const& in)
{
    LAZYLOCK_STEP(TranceStep(in));
    LAZYLOCK_STEP(BaneStep(in, false));
    LAZYLOCK_STEP(CurseStep(in));
    LAZYLOCK_STEP(DotStep(in, Corruption, 1500, "Corruption missing"));
    LAZYLOCK_STEP(DotStep(in, SiphonLife, 1500, "Siphon Life missing"));
    LAZYLOCK_STEP(DotStep(in, Immolate, 2000, "Immolate missing"));
    LAZYLOCK_STEP(CooldownStep(in));
    LAZYLOCK_STEP(HellfireStep(in));
    LAZYLOCK_RULE(in.moving && in.mana_pct >= 10 && in.soul_shards >= 2 && Can(in, Shadowburn), Shadowburn, "moving: Shadowburn");
    LAZYLOCK_STEP(ShadowburnFinisherStep(in));
    LAZYLOCK_STEP(DrainSoulStep(in));
    LAZYLOCK_RULE(in.mana_pct >= 5 && Can(in, ShadowBolt), ShadowBolt, "filler: Shadow Bolt");
    return {};
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship.
// Demonology Fire (2/31/18, dungeon too): markers Demonic Pact 425464 + Improved Imp 18694 / Aftermath 18119.
// Searing Pain for Demonic Brand, Bane, Curse, Immolate, Soul Fire under Decimation, Corruption, cooldowns, Life Tap for the Imp,
// Searing Pain. No Shadow Bolt.
inline Picked DemoFireDps(Input const& in)
{
    LAZYLOCK_RULE(Has(in, DemonicBrand) && !in.brand_up && in.mana_pct >= 5 && Can(in, SearingPain), SearingPain, "Demonic Brand missing");
    LAZYLOCK_STEP(BaneStep(in, false));
    LAZYLOCK_STEP(CurseStep(in));
    LAZYLOCK_STEP(DotStep(in, Immolate, 2000, "Immolate missing"));
    // Decimation (Searing Pain below 35 %): a faster Soul Fire with no shard.
    LAZYLOCK_RULE(in.decimation && in.mana_pct >= 10 && Can(in, SoulFire), SoulFire, "Decimation: Soul Fire");
    LAZYLOCK_STEP(DotStep(in, Corruption, 2000, "Corruption missing"));
    LAZYLOCK_STEP(CooldownStep(in));
    LAZYLOCK_STEP(ImpManaStep(in));
    LAZYLOCK_STEP(HellfireStep(in));
    LAZYLOCK_STEP(DrainSoulStep(in));
    LAZYLOCK_RULE(in.mana_pct >= 5 && Can(in, SearingPain), SearingPain, "filler: Searing Pain");
    return {};
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further (the PvP Pact builds 20/31/0, 7/33/11 ride along: fringe).
// Demonology Shadow (2/31/18): markers Demonic Pact 425464 without Improved Imp / Aftermath (Improved Sayaad 18754, Improved
// Shadow Bolt 17793). Bane, Curse, Searing Pain for Demonic Brand, Immolate, Corruption, Trance bolt, cooldowns, Shadow Bolt
// (Decimation boosts it below 35 %; no Soul Fire).
inline Picked DemoShadowDps(Input const& in)
{
    LAZYLOCK_STEP(BaneStep(in, false));
    LAZYLOCK_STEP(CurseStep(in));
    LAZYLOCK_RULE(Has(in, DemonicBrand) && !in.brand_up && in.mana_pct >= 5 && Can(in, SearingPain), SearingPain, "Demonic Brand missing");
    LAZYLOCK_STEP(DotStep(in, Immolate, 2000, "Immolate missing"));
    LAZYLOCK_STEP(DotStep(in, Corruption, 2000, "Corruption missing"));
    LAZYLOCK_STEP(TranceStep(in));
    LAZYLOCK_STEP(CooldownStep(in));
    LAZYLOCK_STEP(HellfireStep(in));
    LAZYLOCK_STEP(DrainSoulStep(in));
    LAZYLOCK_RULE(in.mana_pct >= 5 && Can(in, ShadowBolt), ShadowBolt, "filler: Shadow Bolt");
    return {};
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (14/4/33 and its PvE variants; the PvP 0/16/35 rides along: fringe).
// Destruction (Sayaad 14/4/33, Imp 14/6/31, Demonic Sacrifice 7/11/33, dungeon): markers Incinerate 412758 / Shadow and Flame 426316.
// Bane, Curse, Immolate, Corruption, cooldowns, Conflagrate on Immolate, Shadowburn on cooldown (Shadow and Flame refunds the shard;
// without it the vanilla finisher), Life Tap for the Imp, Incinerate (Shadow Bolt only until Incinerate is learned).
inline Picked DestructionDps(Input const& in)
{
    LAZYLOCK_STEP(BaneStep(in, false));
    LAZYLOCK_STEP(CurseStep(in));
    LAZYLOCK_STEP(DotStep(in, Immolate, 2000, "Immolate missing"));
    LAZYLOCK_STEP(DotStep(in, Corruption, 1500, "Corruption missing"));
    LAZYLOCK_STEP(CooldownStep(in));
    LAZYLOCK_RULE(in.mana_pct >= 10 && Up(in, Immolate) && Can(in, Conflagrate), Conflagrate, "Immolate up: Conflagrate");
    LAZYLOCK_RULE(Has(in, ShadowAndFlame) && in.mana_pct >= 10 && in.soul_shards >= 1 && Can(in, Shadowburn), Shadowburn,
                  "Shadow and Flame: Shadowburn on cooldown");
    LAZYLOCK_STEP(ShadowburnFinisherStep(in));
    LAZYLOCK_STEP(ImpManaStep(in));
    LAZYLOCK_STEP(HellfireStep(in));
    LAZYLOCK_STEP(DrainSoulStep(in));
    LAZYLOCK_RULE(in.mana_pct >= 5 && Can(in, Incinerate), Incinerate, "filler: Incinerate");
    LAZYLOCK_RULE(!Knows(in, Incinerate) && in.mana_pct >= 5 && Can(in, ShadowBolt), ShadowBolt, "filler: Shadow Bolt (no Incinerate yet)");
    return {};
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (every warlock levels through it).
// Leveling (no talent points yet): the vanilla list. Trance bolt, Bane of Agony, Curse, Corruption, Immolate, Siphon Life,
// cooldowns, Conflagrate, Shadowburn finisher, Shadow Bolt.
inline Picked LevelingDps(Input const& in)
{
    LAZYLOCK_STEP(TranceStep(in));
    LAZYLOCK_STEP(BaneStep(in, true));
    LAZYLOCK_STEP(CurseStep(in));
    LAZYLOCK_STEP(DotStep(in, Corruption, 1500, "Corruption missing"));
    LAZYLOCK_STEP(DotStep(in, Immolate, 2000, "Immolate missing"));
    LAZYLOCK_STEP(DotStep(in, SiphonLife, 1500, "Siphon Life missing"));
    LAZYLOCK_STEP(CooldownStep(in));
    LAZYLOCK_STEP(HellfireStep(in));
    LAZYLOCK_RULE(in.mana_pct >= 10 && Up(in, Immolate) && Can(in, Conflagrate), Conflagrate, "Immolate up: Conflagrate");
    LAZYLOCK_STEP(ShadowburnFinisherStep(in));
    LAZYLOCK_STEP(DrainSoulStep(in));
    LAZYLOCK_RULE(in.mana_pct >= 5 && Can(in, ShadowBolt), ShadowBolt, "filler: Shadow Bolt");
    return {};
}

inline Picked BuildDps(Input const& in, Build b)
{
    switch (b)
    {
        case Build::Wrack: return WrackDps(in);
        case Build::ShadowBoltAffliction: return ShadowBoltAfflictionDps(in);
        case Build::DemoFire: return DemoFireDps(in);
        case Build::DemoShadow: return DemoShadowDps(in);
        case Build::Destruction: return DestructionDps(in);
        default: return LevelingDps(in);
    }
}

// Out of combat, no enemy selected: the build's demon. Sacrifice first (summon the demon to sacrifice, then sacrifice it), then the
// kept demon, only into an empty slot, and never a summon that would cancel the sacrifice (any demon without Demonic Pact).
inline Picked PetStep(Input const& in, Build b)
{
    PetPlan const plan = PetPlanOf(in, b);
    if (plan.sacrifice != None && Knows(in, DemonicSacrifice) && !in.sacrificed)
    {
        if (in.pet == PetOf(plan.sacrifice) && Can(in, DemonicSacrifice)) return P(DemonicSacrifice, "Demonic Sacrifice");
        if (in.pet != PetOf(plan.sacrifice) && Can(in, plan.sacrifice)) return P(plan.sacrifice, "demon to sacrifice");
        // Can't get the demon to sacrifice (no shard): the kept one below.
    }
    bool const may_summon = !in.sacrificed || Has(in, DemonicPact);
    if (plan.keep != None && !in.has_pet && may_summon && Can(in, plan.keep)) return P(plan.keep, "no demon");
    return {};
}

#undef LAZYLOCK_STEP
#undef LAZYLOCK_RULE

// The next spell, and in `why` (when given) the rule that chose it, for the press log.
inline Cast Pick(Input const& in, char const** why = nullptr)
{
    auto pick = [&](Cast c, char const* reason) { if (why) *why = reason; return c; };
    auto picked = [&](Picked p) { if (why) *why = p.why; return p.cast; };
    if (why) *why = "";

    if (in.casting)
    {
        if (in.channeling_wrack && in.has_target) return picked(WrackClip(in));
        // Hellfire burns the warlock too: cut it with Death Coil (instant) when health runs low.
        if (in.channeling_hellfire && in.hp_pct <= 40 && in.has_target && Can(in, DeathCoil)) return pick(DeathCoil, "Hellfire: health <=40%");
        return pick(None, "busy casting");
    }
    if (in.gcd)
        return pick(None, "global cooldown");

    Build const build = BuildOf(in);

    // Emergencies.
    if (in.hp_pct <= 30 && in.in_combat && in.has_target && in.target_in_range && Can(in, DeathCoil)) return pick(DeathCoil, "health <=30%");

    // An enemy on the warlock in melee range: horrify it, then fear it, so the next presses cast from range.
    if (in.in_combat && in.has_target && in.target_close && !in.target_feared)
    {
        bool const fear_ok = !in.target_boss && (in.fear_safe || in.target_player);
        if (Can(in, DeathCoil)) return pick(DeathCoil, "enemy in melee: Death Coil");
        if (fear_ok && in.attackers_close >= 2 && Can(in, HowlOfTerror)) return pick(HowlOfTerror, "two or more in melee: Howl of Terror");
        if (fear_ok && Can(in, Fear)) return pick(Fear, "enemy in melee: Fear");
    }

    if (in.mana_pct <= 25 && in.hp_pct >= 50 && Can(in, LifeTap)) return pick(LifeTap, "mana <=25%, health ok");

    // Upkeep only with no enemy selected: a press at an enemy always fights.
    if (!in.has_target)
    {
        if (!in.armor_up && Can(in, DemonArmor)) return pick(DemonArmor, "armor down");
        if (!in.in_combat)
            if (Picked const p = PetStep(in, build); p.cast != None) return picked(p);
        if (in.has_pet && !in.soul_link_up && Can(in, SoulLink)) return pick(SoulLink, "Soul Link down");
        return pick(None, "no target");
    }
    if (!in.target_in_range) return pick(None, "target out of range");

    if (in.hp_pct <= 35 && in.in_combat && in.mana_pct >= 10 && Can(in, DrainLife)) return pick(DrainLife, "health <=35%");

    if (Picked const p = BuildDps(in, build); p.cast != None) return picked(p);

    // Tail: mana on the move, the wand.
    if (in.moving && in.mana_pct < 80 && in.hp_pct >= 60 && Can(in, LifeTap)) return pick(LifeTap, "moving: Life Tap");
    if (in.wand_equipped && !in.wand_shooting && !in.moving && Can(in, Wand)) return pick(Wand, "out of mana: wand");
    return pick(None, in.wand_shooting ? "wand already shooting" : "nothing castable");
}

} // namespace LazyLock
