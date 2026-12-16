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

// The facts and helpers every LazyKey class rotation shares (LazyKeyRules.h has the overview).
#pragma once

#include <algorithm>
#include <array>
#include <cstdint>
#include <initializer_list>
#include <utility>
#include <vector>

namespace LazyKey {

enum class Role : uint8_t { Dps, Tank, Heal };
enum class Form : uint8_t { None, Bear, Cat, Moonkin, Battle, Defensive, Berserker, Shadow, Stealth };
enum class At : uint8_t { Target, Self, Healee };

// Vanilla classes (ChrClasses ids).
constexpr uint8_t kWarrior = 1, kPaladin = 2, kHunter = 3, kRogue = 4, kPriest = 5, kShaman = 7, kMage = 8, kDruid = 11;

// Creature types (CreatureType, SharedDefines.h).
constexpr uint8_t kBeast = 1, kDragonkin = 2, kDemon = 3, kElemental = 4, kGiant = 5, kUndead = 6, kHumanoid = 7, kCritter = 8,
                  kMechanical = 9;

namespace Id {
constexpr uint32_t Shoot = 5019, AutoShot = 75, WeakenedSoul = 6788;
} // namespace Id

// An aura of one of the class's spells: its stacks (1 for an aura that does not stack) and the time it has left (ms, -1 = no end).
struct AuraFact
{
    uint32_t id = 0;
    int stacks = 0;
    int left_ms = 0;
};

struct Input
{
    std::vector<uint32_t> known;        // in the spellbook (any rank)
    std::vector<uint32_t> ready;        // off cooldown and global cooldown
    std::vector<uint32_t> blocked;      // refused lately (no mana, wrong state, ...): leave it out
    std::vector<uint32_t> on_target;    // this player's aura of the spell is on the target (dots, debuffs)
    std::vector<uint32_t> on_self;      // the aura is on the player (buffs, seals, shields; Weakened Soul from anyone)
    std::vector<uint32_t> on_healee;    // on the heal target: this player's HoTs, Weakened Soul from anyone
    std::vector<AuraFact> self_auras;   // auras of the spells on the player, from anyone: stacks and time left (procs, buffs)
    std::vector<AuraFact> target_auras; // this player's auras of the spells on the target (dots: refresh timing, stacks)
    std::vector<AuraFact> target_auras_any; // the spells' auras on the target from anyone (Sunder Armor, shouts, curses)
    std::vector<std::pair<uint32_t, int>> cd_left;  // cooldown left (ms) of the spells that are on cooldown
    std::vector<uint32_t> usable;       // reactive condition met (Overpower, Execute, Revenge...), or no condition at all
    std::vector<uint32_t> totems;       // the player's own totems that are up (rank 1 id of the spell that made them)
    std::array<int, 3> points = {};     // talent points spent in tree 1, 2, 3

    uint8_t cls = 0;
    Role role = Role::Dps;
    Form form = Form::None;
    int tree = 0;                       // talent tree 1-3 of the player's spec, 0 = unknown

    bool casting = false;               // a cast or channel is going
    uint32_t channeling = 0;            // the spell (rank 1 id, of the class's list) being channelled, 0 = none
    int cast_left_ms = 0;               // time left of the cast or channel
    bool moving = false;
    int swing_left_ms = 0;              // time to the next main-hand swing
    bool offhand_imbued = false;        // a temporary enchant on the off hand (poisons)
    int pet_hp_pct = 0;                 // 0 when there is no living pet
    bool in_combat = false;
    bool has_target = false;            // a living enemy is selected
    bool target_in_melee = false;       // within melee reach
    bool target_in_range = true;        // within spell range (30y)
    bool target_behind = false;         // the player stands behind the target
    bool target_casting = false;        // the target is casting or channelling
    bool target_boss = false;
    bool target_player = false;
    bool target_on_me = false;          // the target attacks the player
    bool target_undead_or_demon = false;
    bool target_elite = false;          // elite or rare elite: a fight long enough for a debuff opener
    bool crusader_judged = false;       // the player's Judgement of the Crusader is on the target
    int hawks = 0;                      // hunter: this player's Summon Hawk hawks alive (Forever: at most 2 at once)
    int echo_stacks = 0;                // paladin Unsealed Wrath: stored Echoes of Command on the player
    bool target_attacking = false;      // the target attacks someone (a tank's taunt check)
    bool stealthed = false;
    bool auto_shooting = false;         // Auto Shot / wand on auto-repeat
    bool on_gcd = false;                // a known spell of the list waits for the global cooldown (and nothing else)
    bool wand = false;                  // a wand in the ranged slot
    bool has_pet = false;
    bool weapon_imbued = false;         // a temporary enchant on the main hand (shaman imbues)

    int level = 60;
    int hp_pct = 100;
    int mana_pct = 100;
    int rage = 0;
    int energy = 100;
    int combo = 0;
    int target_hp_pct = 100;
    int attackers_close = 0;            // enemies attacking the player within 8 yards
    int enemies_close = 0;              // fighting enemies within 8 yards, whoever they attack (Consecration)
    int enemies_near_target = 0;        // fighting enemies within 8 yards of the target, the target included (cleaves, chains, AoE)
    uint8_t creature_type = 0;          // the target's creature type (kBeast...), 0 for a player or unknown
    int target_distance = 0;            // yards to the target

    // Healing: the most hurt friendly player in reach (the player included).
    bool has_healee = false;
    bool healee_is_self = false;
    int healee_hp_pct = 100;
    int hurt_count = 0;                 // group members in reach below 75 %
};

struct Choice
{
    uint32_t spell = 0;                 // 0 = nothing this press
    At at = At::Target;
    char const* why = "";
    bool cancel_form = false;           // leave the shapeshift form first (a druid healing out of a form)
};

inline bool In(std::vector<uint32_t> const& v, uint32_t id) { return std::find(v.begin(), v.end(), id) != v.end(); }
inline bool Knows(Input const& in, uint32_t id) { return In(in.known, id); }
inline bool Can(Input const& in, uint32_t id) { return Knows(in, id) && In(in.ready, id) && !In(in.blocked, id); }
inline bool OnTarget(Input const& in, uint32_t id) { return In(in.on_target, id); }
inline bool OnSelf(Input const& in, uint32_t id) { return In(in.on_self, id); }

// A fight worth a cooldown or a long dot: a boss, a player, or a target still above half health.
inline bool LongFight(Input const& in) { return in.target_boss || in.target_player || in.target_hp_pct >= 50; }

inline Choice Cast(uint32_t id, At at, char const* why) { Choice c; c.spell = id; c.at = at; c.why = why; return c; }
inline Choice Nothing(char const* why) { Choice c; c.why = why; return c; }

// The first of `ids` that can be cast now, or 0.
inline uint32_t FirstCan(Input const& in, std::initializer_list<uint32_t> ids)
{
    for (uint32_t id : ids)
        if (Can(in, id)) return id;
    return 0;
}

inline AuraFact const* Find(std::vector<AuraFact> const& v, uint32_t id)
{
    for (AuraFact const& a : v)
        if (a.id == id) return &a;
    return nullptr;
}
// Stacks of the aura (0 = not there).
inline int Stacks(std::vector<AuraFact> const& v, uint32_t id) { AuraFact const* a = Find(v, id); return a ? a->stacks : 0; }
// Time the aura has left in ms (0 = not there, a large number for one with no end).
inline int LeftMs(std::vector<AuraFact> const& v, uint32_t id) { AuraFact const* a = Find(v, id); return !a ? 0 : a->left_ms < 0 ? 1 << 30 : a->left_ms; }
// Cooldown left in ms (0 = ready, or not tracked).
inline int CdLeft(Input const& in, uint32_t id)
{
    for (auto const& [s, ms] : in.cd_left)
        if (s == id) return ms;
    return 0;
}
// A reactive spell's condition holds (Overpower after a dodge, Execute below 20 %, Revenge after a block...). Spells with no such
// condition are always usable.
inline bool Usable(Input const& in, uint32_t id) { return In(in.usable, id); }
// The player's own totem of this spell (rank 1 id) is up.
inline bool TotemUp(Input const& in, uint32_t id) { return In(in.totems, id); }
// Talent points in tree 1-3.
inline int Points(Input const& in, int tree) { return tree >= 1 && tree <= 3 ? in.points[tree - 1] : 0; }

} // namespace LazyKey
