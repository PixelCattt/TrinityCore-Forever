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


// One-button warlock: gathers the facts for LazyLock::Pick (LazyLockRules.h) from the live Player and casts the answer
// (LazyKeyGame.h: highest known rank, a cast with the server's own checks). World thread only (the command runs there).
//
// A spell the server refuses for want of a resource (no soul shard for the Voidwalker, no mana, a missing reagent) is taken out of the
// choice for a few seconds and the press picks again, so a missing pet or shard never holds the rotation back. A cast that costs no
// global cooldown (trinkets, racial, Amplify Curse) is followed by the next pick in the same press. The build (LazyLock::BuildOf) comes
// from the talents learned and the points per tree; a channelled Wrack is clipped by the press when a DoT is due.

#include "LazyKeyPress.h"

#include "LazyKeyGame.h"
#include "LazyLockRules.h"
#include "Creature.h"
#include "Group.h"
#include "DB2Stores.h"
#include "GameTime.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Map.h"
#include "Pet.h"
#include "Player.h"
#include "SharedDefines.h"
#include "Spell.h"
#include "SpellHistory.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "World.h"

#include <algorithm>
#include <array>
#include <unordered_map>

namespace LazyKeyModule {

namespace {

constexpr uint32 kSoulShard      = 6265;
constexpr uint32 kShadowTrance   = 17941;   // Nightfall proc
constexpr uint32 kDecimation     = 440873;  // Decimation proc (Forever)
constexpr uint32 kDemonicBrand   = 1293696; // Demonic Brand debuff on the target (Forever)
constexpr uint32 kSoulLinkAura   = 25228;   // the aura Soul Link (19028) keeps on the warlock
// Demonic Sacrifice buffs (Imp, Felhunter, Succubus/Sayaad, Voidwalker; the spell's text names 18789 for the Imp, 18792 for the
// Voidwalker).
constexpr uint32 kSacrificeBuffs[] = { 18789, 18790, 18791, 18792 };
constexpr uint32 kShoot          = 5019;
constexpr float  kCastRange      = 30.0f;

// Rank 1 ids; HighestKnownRank resolves the highest rank the warlock knows.
constexpr uint32 kDemonSkin = 687, kDemonArmor = 706, kImp = 688, kVoidwalker = 697, kSuccubus = 712, kFelhunter = 691;
constexpr uint32 kBloodFury = 20572, kBerserking = 20554, kEureka = 1259821;
// Demon creature entries, for a pet whose summoning spell is not recorded.
constexpr uint32 kImpEntry = 416, kVoidwalkerEntry = 1860, kSuccubusEntry = 1863, kFelhunterEntry = 417;
constexpr uint32 kTongues = 1714, kFear = 5782, kHowl = 5484;
constexpr float  kCloseRange = 8.0f;    // an enemy this near is hitting the warlock in melee
constexpr float  kHowlRange  = 10.0f;

// How long a refused spell stays out of the choice (ms): a pet that failed to summon is not retried every press.
constexpr uint32 kBlockMs     = 6000;
constexpr uint32 kBlockPetMs  = 60000;
constexpr int    kMaxPicks    = 6;

int32 Pct(int64 value, int64 max) { return max > 0 ? int32(value * 100 / max) : 100; }

// The passive talents that tell the builds apart (LazyLock::Talent order).
constexpr uint32 kTalentSpells[LazyLock::TalentCount] = {
    18271,    // Shadow Mastery
    425464,   // Demonic Pact
    18694,    // Improved Imp
    18754,    // Improved Sayaad
    17793,    // Improved Shadow Bolt
    18119,    // Aftermath
    426316,   // Shadow and Flame
    1293695,  // Demonic Brand
    1225214,  // Demonic Energies
};

LazyLock::Pet PetKind(::Pet const* pet)
{
    using Kind = LazyLock::Pet;
    uint32 const by = *pet->m_unitData->CreatedBySpell;
    uint32 const entry = pet->GetEntry();
    if (by == kImp || entry == kImpEntry) return Kind::Imp;
    if (by == kVoidwalker || entry == kVoidwalkerEntry) return Kind::Voidwalker;
    if (by == kSuccubus || entry == kSuccubusEntry) return Kind::Sayaad;
    if (by == kFelhunter || entry == kFelhunterEntry) return Kind::Felhunter;
    return Kind::Other;
}

using BlockTimes = std::array<uint32, LazyLock::Count>;
std::unordered_map<uint64, BlockTimes> s_blocked;   // per warlock: game time (ms) until which a spell is left out

} // namespace

std::string LazyLockPress(Player* p)
{
    if (!p || p->GetClass() != CLASS_WARLOCK)
        return "Lazy lock is for warlocks.";
    if (!p->IsAlive() || !p->GetMap())
        return {};

    using namespace LazyLock;

    Unit* target = p->GetSelectedUnit();
    bool const valid_target = target && target->IsAlive() && p->IsValidAttackTarget(target);

    auto known = [&](uint32 id) { return p->HasSpell(HighestKnownRank(p, id)); };
    auto ready = [&](uint32 id) { return IsReady(p, id); };

    // Which spell id each decision name stands for on this warlock.
    uint32 ids[Count] = {};
    ids[DemonArmor]       = known(kDemonArmor) ? kDemonArmor : kDemonSkin;
    ids[SummonImp]        = kImp;
    ids[SummonVoidwalker] = kVoidwalker;
    ids[SummonSayaad]     = kSuccubus;
    ids[DemonicSacrifice] = 18788;
    ids[SoulLink]         = 19028;
    ids[DeathCoil]        = 6789;
    ids[DrainLife]        = 689;
    ids[LifeTap]          = 1454;
    ids[ShadowBoltTrance] = 686;
    ids[Racial]           = p->HasSpell(kBloodFury) ? kBloodFury : p->HasSpell(kEureka) ? kEureka : kBerserking;
    ids[AmplifyCurse]     = 18288;
    ids[CurseOfTongues]   = kTongues;
    ids[CurseOfElements]  = 1311680;   // Forever's chain (no vanilla 1490 in the client data); ranks matched by name
    ids[CurseOfRecklessness] = 704;
    ids[BaneOfAgony]      = 980;
    ids[BaneOfDoom]       = 603;
    ids[Corruption]       = 172;
    ids[Immolate]         = 348;
    ids[SiphonLife]       = 18265;
    ids[Wrack]            = 1316697;
    ids[Conflagrate]      = 17962;     // ranks matched by name: the Forever talent's 1293817 chain too
    ids[Shadowburn]       = 17877;
    ids[SoulFire]         = 6353;
    ids[SearingPain]      = 5676;
    ids[Incinerate]       = 412758;
    ids[Hellfire]         = 1949;
    ids[DrainSoul]        = 1120;
    ids[ShadowBolt]       = 686;
    ids[Wand]             = kShoot;
    ids[Fear]             = kFear;
    ids[HowlOfTerror]     = kHowl;

    uint64 in_known_items = 0, in_ready_items = 0;
    // On-use trinkets: their use spell and whether it is ready (they are items, not spells in the book).
    auto trinket = [&](uint8 slot, Cast c)
    {
        uint32 const spell = EquippedOnUseSpell(p, slot);
        if (!spell)
            return;
        ids[c] = spell;
        in_known_items |= Bit(c);
        if (IsEquippedItemReady(p, slot))
            in_ready_items |= Bit(c);
    };

    uint32 const now = GameTime::GetGameTimeMS();
    BlockTimes& blocked_until = s_blocked[p->GetGUID().GetCounter()];

    trinket(EQUIPMENT_SLOT_TRINKET1, Trinket1);
    trinket(EQUIPMENT_SLOT_TRINKET2, Trinket2);
    auto is_item = [](uint32 s) { return s == Trinket1 || s == Trinket2; };

    Input in;
    in.known = in_known_items;
    in.ready = in_ready_items;
    for (uint32 s = DemonArmor; s < Count; ++s)
    {
        if (is_item(s))
            continue;
        if (known(ids[s]))
            in.known |= Bit(Cast(s));
        if (ready(ids[s]))
            in.ready |= Bit(Cast(s));
        if (valid_target)
        {
            uint32 const rank = HighestKnownRank(p, ids[s]);
            if (Aura const* aura = target->GetAura(rank, p->GetGUID()))
            {
                in.on_target |= Bit(Cast(s));
                in.target_left_ms[s] = aura->GetDuration() < 0 ? (1 << 30) : std::max(1, aura->GetDuration());
            }
            else if (CastRecentlyOn(p, ids[s], target))
            {
                // Just cast on it, the aura not seen yet (or a miss): as if up and fresh, so the next press moves on.
                in.on_target |= Bit(Cast(s));
                SpellInfo const* info = sSpellMgr->GetSpellInfo(rank, DIFFICULTY_NONE);
                in.target_left_ms[s] = info && info->GetMaxDuration() > 0 ? info->GetMaxDuration() : 30000;
            }
            // Anyone's, any rank: another warlock's curse.
            if (target->GetAuraApplicationOfRankedSpell(rank))
                in.on_target_any |= Bit(Cast(s));
        }
    }
    for (uint8 t = 0; t < TalentCount; ++t)
        if (known(kTalentSpells[t]))
            in.talents |= TBit(Talent(t));
    in.points = TalentPointsPerTree(p);

    in.casting        = p->IsNonMeleeSpellCast(false, false, true);
    if (Spell const* channel = p->GetCurrentSpell(CURRENT_CHANNELED_SPELL))
    {
        uint32 const id = channel->GetSpellInfo()->Id;
        in.channeling_wrack    = id == HighestKnownRank(p, ids[Wrack]);
        in.channeling_hellfire = id == HighestKnownRank(p, ids[Hellfire]);
    }
    in.moving         = p->isMoving();
    in.in_group       = p->GetGroup() != nullptr;
    in.gcd            = !(in.ready & Bit(ShadowBolt)) && (in.known & Bit(ShadowBolt));   // Shadow Bolt has no cooldown of its own
    in.in_combat      = p->IsInCombat();
    in.has_target     = valid_target;
    in.has_pet        = p->GetPet() && p->GetPet()->IsAlive();
    if (in.has_pet)
    {
        ::Pet const* pet = p->GetPet();
        in.pet          = PetKind(pet);
        in.pet_mana_pct = pet->GetMaxPower(POWER_MANA) > 0 ? Pct(pet->GetPower(POWER_MANA), pet->GetMaxPower(POWER_MANA)) : 100;
    }
    in.decimation     = p->HasAura(kDecimation);
    in.soul_link_up   = p->HasAura(kSoulLinkAura) || p->HasAura(ids[SoulLink]);
    for (uint32 buff : kSacrificeBuffs)
        if (p->HasAura(buff))
            in.sacrificed = true;
    in.armor_up       = p->HasAura(HighestKnownRank(p, kDemonArmor)) || p->HasAura(HighestKnownRank(p, kDemonSkin));
    in.trance         = p->HasAura(kShadowTrance);
    in.wand_equipped  = p->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_RANGED) != nullptr;
    in.wand_shooting  = p->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL) != nullptr;
    in.hp_pct         = Pct(p->GetHealth(), p->GetMaxHealth());
    in.mana_pct       = Pct(p->GetPower(POWER_MANA), p->GetMaxPower(POWER_MANA));
    in.soul_shards    = int32(p->GetItemCount(kSoulShard));

    if (valid_target)
    {
        Creature const* c = target->ToCreature();
        in.target_caster   = target->GetMaxPower(POWER_MANA) > 0;
        in.target_boss     = (c && (c->IsDungeonBoss() || c->isWorldBoss())) || target->GetMaxHealth() >= 100000;
        in.target_in_range = p->GetDistance(target) <= kCastRange;
        in.target_elite    = c && c->IsElite();
        in.target_hp_pct   = Pct(target->GetHealth(), target->GetMaxHealth());
        in.brand_up        = target->HasAura(kDemonicBrand, p->GetGUID());
        in.target_player   = target->IsPlayer();
        in.target_close    = target->GetVictim() == p && p->GetDistance(target) <= kCloseRange;
        in.target_feared   = target->HasAuraType(SPELL_AURA_MOD_FEAR);
        in.fear_safe       = !p->GetMap()->IsDungeon();
        for (Unit const* attacker : p->getAttackers())
            if (attacker->IsAlive() && p->GetDistance(attacker) <= kHowlRange)
                ++in.attackers_close;

        // The pet fights what the warlock fights, from the first press on an enemy (the press is the pull); no global cooldown.
        ::Pet* pet = p->GetPet();
        if (pet && pet->IsAlive() && pet->GetVictim() != target)
            SendPetToAttack(p, target);
    }

    std::string refused;
    for (int attempt = 0; attempt < kMaxPicks; ++attempt)
    {
        in.blocked = 0;
        for (uint32 s = DemonArmor; s < Count; ++s)
            if (blocked_until[s] > now)
                in.blocked |= Bit(Cast(s));

        char const* why = "";
        Cast const pick = Pick(in, &why);
        if (pick == None)
        {
            TC_LOG_DEBUG("module.lazykey", "[lazy] {}: nothing ({}) build={} hp={} mana={} target_hp={} shards={} blocked={:#x}", p->GetName(), why, uint32(BuildOf(in)),
                         in.hp_pct, in.mana_pct, in.target_hp_pct, in.soul_shards, in.blocked);
            return refused;
        }

        bool const self_cast = pick == DemonArmor || pick == SummonImp || pick == SummonVoidwalker || pick == SummonSayaad
                            || pick == DemonicSacrifice || pick == SoulLink || pick == LifeTap || pick == Racial || pick == AmplifyCurse
                            || pick == HowlOfTerror || pick == Hellfire;
        Unit* const cast_at = self_cast ? nullptr : target;
        CastOutcome const r = is_item(pick) ? UseEquippedItem(p, pick == Trinket1 ? EQUIPMENT_SLOT_TRINKET1 : EQUIPMENT_SLOT_TRINKET2)
                                            : CastSpell(p, ids[pick], cast_at);
        TC_LOG_DEBUG("module.lazykey", "[lazy] {}: {} ({}) -> {} build={} hp={} mana={} target_hp={} shards={} pet={}", p->GetName(),
                     SpellName(is_item(pick) ? ids[pick] : HighestKnownRank(p, ids[pick])), why, uint32(r), uint32(BuildOf(in)), in.hp_pct, in.mana_pct,
                     in.target_hp_pct, in.soul_shards, in.has_pet);
        if (r == CastOutcome::Cast && OffGlobalCooldown(pick))
        {
            // No global cooldown spent: the same press goes on to the next spell.
            in.ready &= ~Bit(pick);
            continue;
        }
        switch (r)
        {
            case CastOutcome::Cast:
            case CastOutcome::Wait:
                return refused;
            default:
                // Refused (no shard, no mana, wrong target...): leave it out for a few seconds and pick the next step.
                bool const summon = pick == SummonImp || pick == SummonVoidwalker || pick == SummonSayaad;
                blocked_until[pick] = now + (summon ? kBlockPetMs : kBlockMs);
                in.blocked |= Bit(pick);
                if (r == CastOutcome::NoResource)
                    refused = "Lazy lock: out of mana or reagents for " + std::string(SpellName(HighestKnownRank(p, ids[pick]))) + ", skipping it.";
                break;
        }
    }
    return refused;
}

} // namespace LazyKeyModule
