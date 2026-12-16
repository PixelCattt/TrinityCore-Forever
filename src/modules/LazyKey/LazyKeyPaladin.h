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

// LazyKey rules of the paladin (see LazyKeyRules.h): its spell ids, the spells the caller gathers facts for, and the rotation.
#pragma once

#include "LazyKeyCommon.h"

namespace LazyKey {

namespace Id {
constexpr uint32_t SealOfRighteousness = 21084, SealOfCommand = 20375, SealOfTheCrusader = 21082, Judgement = 20271,
                   HolyLight = 635, FlashOfLight = 19750, HolyShock = 20473, Consecration = 26573, HolyShield = 20925, Exorcism = 879,
                   HammerOfWrath = 24275, HammerOfJustice = 853, BlessingOfMight = 19740, BlessingOfWisdom = 19742,
                   DevotionAura = 465, RetributionAura = 7294, RighteousFury = 25780, DivineShield = 642, LayOnHands = 633,
                   HolyStrike = 678, UnsealedWrath = 1310735, EchoOfCommand = 1311703,
                   DivineFavor = 20216,          // off the global cooldown, 2 min: the next Holy Shock crits (its aura is on the player)
                   // Talents the builds are told apart by (passive: only `known` is read). Forever's Holy Shock talent (1311606) has
                   // the name of the vanilla spell, so it is known as HolyShock.
                   ConsecratedGround = 1310905, OathOfLight = 1328548;
} // namespace Id

// Every spell (and proc aura) the paladin's rules look at: the caller fills known / ready / auras / cooldowns for these only.
inline std::vector<uint32_t> const& PaladinSpells()
{
    using namespace Id;
    static std::vector<uint32_t> const spells = { SealOfRighteousness, SealOfCommand, SealOfTheCrusader, Judgement, HolyLight,
        FlashOfLight, HolyShock, Consecration, HolyShield, Exorcism, HammerOfWrath, HammerOfJustice, BlessingOfMight, BlessingOfWisdom,
        DevotionAura, RetributionAura, RighteousFury, DivineShield, LayOnHands, HolyStrike, UnsealedWrath, DivineFavor, ConsecratedGround,
        OathOfLight };
    return spells;
}

// Cast without the global cooldown (or on the next swing): the caller casts it and picks again in the same press.
// gcd 0 in the client's spell data: Judgement, Divine Favor.
inline bool PaladinOffGlobalCooldown(uint32_t id)
{
    using namespace Id;
    return id == Judgement || id == DivineFavor;
}

// While a channel of the player's runs: a spell worth cutting it for, or nothing.
inline Choice PaladinWhileChanneling(Input const& in)
{
    (void)in;
    return Nothing("busy channelling");
}

// The damage builds of Wowhead Forever's Retribution guides. Forever has no hard specs: a build is told apart by its talents.
//   Unsealed Wrath 12/8/31 (PvE, dungeon and PvP: the same talents bar Benediction / Deflection)   Unsealed Wrath   -> UnsealedWrathDps
//   Shockadin PvE 23/0/28                                       Holy Shock or Divine Favor + Consecrated Ground  -> ShockadinDps
//   Shockadin PvP 21/0/30 (no Consecrated Ground): no list of its own (PvP is best effort), it plays ShockadinDps
// Unsealed Wrath and Holy Shock never fit one build; with neither (levelling, a build the guides don't list) the tree with the most
// points decides: Holy (1) plays the Shockadin list without its talents (Righteousness, no Command), else the Unsealed Wrath list
// (Righteousness until Seal of Command is talented, the guide's levelling advice).
enum class PaladinBuild : uint8_t { UnsealedWrath, Shockadin };

inline PaladinBuild PaladinBuildOf(Input const& in)
{
    using namespace Id;
    if (Knows(in, UnsealedWrath)) return PaladinBuild::UnsealedWrath;
    if (Knows(in, HolyShock) || Knows(in, DivineFavor) || Knows(in, ConsecratedGround) || Knows(in, OathOfLight))
        return PaladinBuild::Shockadin;
    return in.tree == 1 ? PaladinBuild::Shockadin : PaladinBuild::UnsealedWrath;
}

// The opener on a target that will last (elite, boss, player), both builds: Seal of the Crusader, judged, before the damage seal.
inline bool PaladinOpener(Input const& in)
{
    using namespace Id;
    bool const lasting = in.target_boss || in.target_player || in.target_elite;
    return lasting && !in.crusader_judged && Knows(in, SealOfTheCrusader) && Knows(in, Judgement) && in.target_hp_pct >= 35;
}

inline Choice PaladinOpenerStep(Input const& in)
{
    using namespace Id;
    bool const crusader_up = OnSelf(in, SealOfTheCrusader);
    if (crusader_up && in.target_in_melee && Can(in, Judgement)) return Cast(Judgement, At::Target, "opener: judge the Crusader");
    if (!crusader_up && In(in.ready, Judgement) && Can(in, SealOfTheCrusader))
        return Cast(SealOfTheCrusader, At::Self, "opener on a lasting target: Seal of the Crusader");
    return Nothing("");
}

// Support: main: the PvE build players actually play; tested and tuned first, a failure blocks a ship.
// Unsealed Wrath build (guide order): the opener; Seal of Command kept up (Righteousness before it is talented); Judgement on
// cooldown (Forever: it does not consume the seal); Consecration "if mana permits" with three or more around; Hammer of Wrath below
// 20 %; Holy Strike on cooldown (Sacred Arbiter refreshes the Judgements); at three Echoes of Command (any when the target is nearly
// dead) Seal of Righteousness for the one swing that spends them, then Command again; Exorcism on undead and demons. The swap
// comes after Judgement and Holy Strike, so Judgement judges Command. Holy Wrath and other hard casts are left out (swing reset).
inline Choice UnsealedWrathDps(Input const& in)
{
    using namespace Id;
    bool const engaged = in.in_combat || in.target_in_melee;
    bool const opener = PaladinOpener(in);
    if (opener)
        if (Choice const c = PaladinOpenerStep(in); c.spell)
            return c;
    bool const crusader_wanted = opener && OnSelf(in, SealOfTheCrusader);   // kept until it is judged
    uint32_t const primary = Knows(in, SealOfCommand) ? SealOfCommand : SealOfRighteousness;
    bool const spending = primary == SealOfCommand && Knows(in, UnsealedWrath) && OnSelf(in, SealOfRighteousness) && in.echo_stacks >= 1;
    bool const seal_up = OnSelf(in, SealOfRighteousness) || OnSelf(in, SealOfCommand) || OnSelf(in, SealOfTheCrusader);
    if (!OnSelf(in, primary) && !spending && !crusader_wanted && Can(in, primary))
        return Cast(primary, At::Self, seal_up ? "back to the damage seal" : "no seal: seal");
    if (seal_up && !crusader_wanted && in.target_in_melee && engaged && Can(in, Judgement)) return Cast(Judgement, At::Target, "Judgement on cooldown");
    if (in.in_combat && in.enemies_close >= 3 && in.mana_pct >= 30 && Can(in, Consecration)) return Cast(Consecration, At::Self, "three or more around me: Consecration");
    if (in.target_hp_pct <= 20 && Can(in, HammerOfWrath)) return Cast(HammerOfWrath, At::Target, "execute range: Hammer of Wrath");
    if (in.target_in_melee && engaged && Can(in, HolyStrike)) return Cast(HolyStrike, At::Target, "Holy Strike on cooldown");
    if (primary == SealOfCommand && Knows(in, UnsealedWrath) && OnSelf(in, SealOfCommand) &&
        (in.echo_stacks >= 3 || (in.echo_stacks >= 1 && in.target_hp_pct <= 20)) && (in.target_hp_pct >= 5 || in.target_boss)
        && Can(in, SealOfRighteousness))   // not on a target dead before the swing (live test 2026-12-06: at 2 %)
        return Cast(SealOfRighteousness, At::Self, "3 Echoes of Command: Seal of Righteousness to spend them");
    if (in.target_undead_or_demon && engaged && Can(in, Exorcism)) return Cast(Exorcism, At::Target, "undead / demon: Exorcism");
    return Nothing("melee swings");
}

// Support: variant: another PvE build of the guides; tested, fixed when broken, not tuned further.
// Shockadin PvE (23/0/28, guide: the same list single target and AoE): the opener; Seal of Righteousness always; Judgement on
// cooldown; Consecration on cooldown under the enemies (Consecrated Ground), mana permitting; Holy Strike; Divine Favor, then Holy
// Shock (reaches out of melee); Hammer of Wrath below 20 % right after a swing (3/5 Champion of the Light leaves it a cast that
// resets the swing); Exorcism on undead and demons.
inline Choice ShockadinDps(Input const& in)
{
    using namespace Id;
    bool const engaged = in.in_combat || in.target_in_melee;
    bool const opener = PaladinOpener(in);
    if (opener)
        if (Choice const c = PaladinOpenerStep(in); c.spell)
            return c;
    bool const crusader_wanted = opener && OnSelf(in, SealOfTheCrusader);
    bool const seal_up = OnSelf(in, SealOfRighteousness) || OnSelf(in, SealOfCommand) || OnSelf(in, SealOfTheCrusader);
    if (!OnSelf(in, SealOfRighteousness) && !crusader_wanted && Can(in, SealOfRighteousness))
        return Cast(SealOfRighteousness, At::Self, seal_up ? "back to Seal of Righteousness" : "no seal: Seal of Righteousness");
    if (seal_up && !crusader_wanted && in.target_in_melee && engaged && Can(in, Judgement)) return Cast(Judgement, At::Target, "Judgement on cooldown");
    if (in.in_combat && in.target_in_melee && in.enemies_close >= 1 && in.mana_pct >= 30 && Can(in, Consecration))
        return Cast(Consecration, At::Self, "Consecrated Ground: Consecration on cooldown");
    if (in.target_in_melee && engaged && Can(in, HolyStrike)) return Cast(HolyStrike, At::Target, "Holy Strike on cooldown");
    if (engaged && in.target_in_range && !OnSelf(in, DivineFavor) && Can(in, HolyShock) && Can(in, DivineFavor))
        return Cast(DivineFavor, At::Self, "Divine Favor for the Holy Shock");
    if (engaged && in.target_in_range && Can(in, HolyShock)) return Cast(HolyShock, At::Target, "Holy Shock on cooldown");
    if (in.target_hp_pct <= 20 && in.swing_left_ms >= 1000 && Can(in, HammerOfWrath)) return Cast(HammerOfWrath, At::Target, "execute range, just swung: Hammer of Wrath");
    if (in.target_undead_or_demon && engaged && Can(in, Exorcism)) return Cast(Exorcism, At::Target, "undead / demon: Exorcism");
    return Nothing("melee swings");
}

// The protection tank (unchanged): Righteousness, Judgement, Holy Shield, Consecration on anything around, Hammer of Wrath, Holy
// Strike, Exorcism.
inline Choice PaladinTank(Input const& in)
{
    using namespace Id;
    bool const seal_up = OnSelf(in, SealOfRighteousness) || OnSelf(in, SealOfCommand) || OnSelf(in, SealOfTheCrusader);
    bool const engaged = in.in_combat || in.target_in_melee;
    if (!OnSelf(in, SealOfRighteousness) && Can(in, SealOfRighteousness))
        return Cast(SealOfRighteousness, At::Self, seal_up ? "back to the damage seal" : "no seal: seal");
    if (seal_up && in.target_in_melee && engaged && Can(in, Judgement)) return Cast(Judgement, At::Target, "Judgement on cooldown");
    if (in.in_combat && !OnSelf(in, HolyShield) && Can(in, HolyShield)) return Cast(HolyShield, At::Self, "tank: Holy Shield");
    if (in.in_combat && in.enemies_close >= 1 && in.mana_pct >= 30 && Can(in, Consecration)) return Cast(Consecration, At::Self, "enemies around me: Consecration");
    if (in.target_hp_pct <= 20 && Can(in, HammerOfWrath)) return Cast(HammerOfWrath, At::Target, "execute range: Hammer of Wrath");
    if (in.target_in_melee && engaged && Can(in, HolyStrike)) return Cast(HolyStrike, At::Target, "Holy Strike on cooldown");
    if (in.target_undead_or_demon && engaged && Can(in, Exorcism)) return Cast(Exorcism, At::Target, "undead / demon: Exorcism");
    return Nothing("melee swings");
}

inline Choice Paladin(Input const& in)
{
    using namespace Id;
    bool const tank = in.role == Role::Tank;
    if (in.hp_pct <= 15 && Can(in, LayOnHands)) return Cast(LayOnHands, At::Self, "dying: Lay on Hands");
    if (in.hp_pct <= 20 && in.in_combat && !tank && Can(in, DivineShield)) return Cast(DivineShield, At::Self, "dying: Divine Shield");
    if (tank && !OnSelf(in, RighteousFury) && Can(in, RighteousFury)) return Cast(RighteousFury, At::Self, "tank: Righteous Fury");
    if (!in.in_combat)
    {
        uint32_t const blessing = (in.role == Role::Heal || tank) ? BlessingOfWisdom : BlessingOfMight;
        if (!OnSelf(in, blessing) && Can(in, blessing)) return Cast(blessing, At::Self, "out of combat: blessing");
        uint32_t const aura = (in.role == Role::Dps && Knows(in, RetributionAura)) ? RetributionAura : DevotionAura;
        if (!OnSelf(in, aura) && Can(in, aura)) return Cast(aura, At::Self, "out of combat: aura");
    }
    if (!in.has_target) return Nothing("no target");
    // Hammer of Justice is never pressed for the player: a 60 s stun they keep for runners, adds and emergencies.
    if (tank) return PaladinTank(in);
    // A healer with nobody to heal fights with its build's list too (Pick keeps its mana for heals).
    switch (PaladinBuildOf(in))
    {
        case PaladinBuild::Shockadin:    return ShockadinDps(in);
        case PaladinBuild::UnsealedWrath:
        default:                         return UnsealedWrathDps(in);
    }
}

} // namespace LazyKey
