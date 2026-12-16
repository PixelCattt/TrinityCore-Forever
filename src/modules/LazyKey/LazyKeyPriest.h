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

// LazyKey rules of the priest (see LazyKeyRules.h): its spell ids, the spells the caller gathers facts for, and the rotation.
#pragma once

#include "LazyKeyCommon.h"

namespace LazyKey {

namespace Id {
constexpr uint32_t Smite = 585, ShadowWordPain = 589, MindBlast = 8092, PowerWordShield = 17, Renew = 139, LesserHeal = 2050,
                   Heal = 2054, FlashHeal = 2061, GreaterHeal = 2060, MindFlay = 15407, Shadowform = 15473, InnerFire = 588,
                   PowerWordFortitude = 1243, VampiricEmbrace = 15286, HolyFire = 14914, PrayerOfHealing = 596, PsychicScream = 8122,
                   Silence = 15487, DevouringPlague = 2944,
                   // Forever: instant, 18 s cooldown; if the target lives the priest takes 30 % of her maximum health.
                   ShadowWordDeath = 1309595,
                   // Shadow talents that mark the build before Shadowform / Mind Flay (levelling).
                   SpiritTap = 15270, ShadowWeaving = 15257, Darkness = 15259, ShadowFocus = 15260, ImprovedShadowWordPain = 15275,
                   ImprovedMindBlast = 15273, Blackout = 15326;
} // namespace Id

// Every spell (and proc aura) the priest's rules look at: the caller fills known / ready / auras / cooldowns for these only.
inline std::vector<uint32_t> const& PriestSpells()
{
    using namespace Id;
    static std::vector<uint32_t> const spells = { Shoot, Smite, ShadowWordPain, MindBlast, PowerWordShield, Renew, LesserHeal, Heal,
        FlashHeal, GreaterHeal, MindFlay, Shadowform, InnerFire, PowerWordFortitude, VampiricEmbrace, HolyFire, PrayerOfHealing,
        PsychicScream, Silence, DevouringPlague, ShadowWordDeath, SpiritTap, ShadowWeaving, Darkness, ShadowFocus,
        ImprovedShadowWordPain, ImprovedMindBlast, Blackout };
    return spells;
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
inline bool PriestOffGlobalCooldown(uint32_t id)
{
    (void)id;
    return false;
}

// While a channel of the player's runs: a spell worth cutting it for, or nothing.
inline Choice PriestWhileChanneling(Input const& in)
{
    (void)in;
    return Nothing("busy channelling");
}

// ------------------------------------------------------------------------------------------------------------ builds
// The Wowhead Forever Shadow builds (raid 15/3/33, dungeon 13/0/38, PvP 16/3/32) play one list; they differ only in passive talents.
// Shadow build: Shadowform 15473, Mind Flay 15407 or Vampiric Embrace 15286 known, in Shadowform, or a Shadow talent of the early
// tiers (Spirit Tap, Shadow Weaving, Darkness, Shadow Focus, Improved Shadow Word: Pain, Improved Mind Blast, Blackout), or Shadow
// the deepest tree. Anything else (Holy / Discipline, or no talents yet) fights with the Smite list.
inline bool PriestShadowBuild(Input const& in)
{
    using namespace Id;
    if (in.form == Form::Shadow || in.tree == 3) return true;
    for (uint32_t id : { Shadowform, MindFlay, VampiricEmbrace, SpiritTap, ShadowWeaving, Darkness, ShadowFocus, ImprovedShadowWordPain,
                         ImprovedMindBlast, Blackout })
        if (Knows(in, id)) return true;
    return false;
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship (the PvP 16/3/32 rides along: fringe).
// Shadow (guide): opener pre-casts Mind Blast; then keep Shadow Word: Pain > keep Devouring Plague (24 s, its 24 s cooldown) > Mind
// Blast on cooldown > Shadow Word: Death on cooldown > keep Vampiric Embrace > Mind Flay, fully channelled (never clipped: Improved
// Mind Flay ramps). AoE plays the same list on the main target (dotting other targets needs target switching). No Holy spells.
inline Choice PriestShadow(Input const& in)
{
    using namespace Id;
    if (!in.in_combat && Can(in, MindBlast)) return Cast(MindBlast, At::Target, "opener: Mind Blast");
    if (!OnTarget(in, ShadowWordPain) && (in.target_hp_pct >= 25 || in.target_boss) && Can(in, ShadowWordPain))
        return Cast(ShadowWordPain, At::Target, "keep Shadow Word: Pain");
    if (!OnTarget(in, DevouringPlague) && (LongFight(in) || in.target_elite) && Can(in, DevouringPlague))
        return Cast(DevouringPlague, At::Target, "keep Devouring Plague");
    if (Can(in, MindBlast)) return Cast(MindBlast, At::Target, "Mind Blast on cooldown");
    // The backlash (30 % of maximum health when the target lives) must not kill: only above 40 % health.
    if (in.hp_pct > 40 && Can(in, ShadowWordDeath)) return Cast(ShadowWordDeath, At::Target, "Shadow Word: Death on cooldown");
    if (!OnTarget(in, VampiricEmbrace) && LongFight(in) && Can(in, VampiricEmbrace)) return Cast(VampiricEmbrace, At::Target, "keep Vampiric Embrace");
    if (in.mana_pct >= 15 && Can(in, MindFlay)) return Cast(MindFlay, At::Target, "Mind Flay");
    return Nothing("nothing ready");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further (a priest without Shadow talents: levelling, healers fighting).
// Holy / Discipline / no talents yet fighting (no Wowhead DPS guide): Shadow Word: Pain, Mind Blast, Holy Fire, Smite.
inline Choice PriestSmite(Input const& in)
{
    using namespace Id;
    if (!OnTarget(in, ShadowWordPain) && (in.target_hp_pct >= 25 || in.target_boss) && Can(in, ShadowWordPain))
        return Cast(ShadowWordPain, At::Target, "Shadow Word: Pain");
    if (in.mana_pct >= 20 && Can(in, MindBlast)) return Cast(MindBlast, At::Target, "Mind Blast");
    if (!OnTarget(in, HolyFire) && in.mana_pct >= 30 && Can(in, HolyFire)) return Cast(HolyFire, At::Target, "Holy Fire");
    if (Can(in, Smite)) return Cast(Smite, At::Target, "Smite");
    return Nothing("nothing ready");
}

inline Choice Priest(Input const& in)
{
    using namespace Id;
    bool const shadow = in.form == Form::Shadow;
    // Forever's Shadowform only bars healing spells: the buffs can be renewed in the form.
    if (!in.in_combat)
    {
        if (!OnSelf(in, PowerWordFortitude) && Can(in, PowerWordFortitude)) return Cast(PowerWordFortitude, At::Self, "out of combat: Fortitude");
        if (!OnSelf(in, InnerFire) && Can(in, InnerFire)) return Cast(InnerFire, At::Self, "out of combat: Inner Fire");
    }
    if (in.role == Role::Dps && !shadow && Can(in, Shadowform)) return Cast(Shadowform, At::Self, "Shadowform");
    if (in.hp_pct <= 50 && in.target_on_me && !OnSelf(in, PowerWordShield) && !OnSelf(in, WeakenedSoul) && Can(in, PowerWordShield))
        return Cast(PowerWordShield, At::Self, "hit: Power Word: Shield");
    if (!in.has_target) return Nothing("no target");
    if (!in.target_in_range) return Nothing("target out of range");
    if (in.target_casting && Can(in, Silence)) return Cast(Silence, At::Target, "interrupt: Silence");
    if (in.attackers_close >= 2 && in.hp_pct <= 40 && !in.target_boss && Can(in, PsychicScream))
        return Cast(PsychicScream, At::Self, "surrounded: Psychic Scream");
    if (in.wand && !in.auto_shooting && in.mana_pct < 10 && Can(in, Shoot)) return Cast(Shoot, At::Target, "out of mana: wand");
    Choice const c = PriestShadowBuild(in) ? PriestShadow(in) : PriestSmite(in);
    if (c.spell) return c;
    // Not in a global cooldown's gap: the wand started there held up the next Mind Flay by ~3 s (desktop test 2026-12-05).
    if (in.on_gcd) return Nothing("global cooldown");
    if (in.wand && !in.auto_shooting && Can(in, Shoot)) return Cast(Shoot, At::Target, "wand");
    return c;
}

} // namespace LazyKey
