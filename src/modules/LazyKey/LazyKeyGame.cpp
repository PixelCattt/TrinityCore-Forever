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

#include "LazyKeyGame.h"
#include "CollectionMgr.h"
#include "DB2Stores.h"
#include "DBCEnums.h"
#include "DisableMgr.h"
#include "GameTime.h"
#include "Item.h"
#include "Log.h"
#include "Map.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "TraitMgr.h"
#include "TraitPacketsCommon.h"
#include "Vehicle.h"
#include "VehicleDefines.h"
#include "World.h"
#include "WorldSession.h"
#include <algorithm>
#include <array>
#include <cmath>
#include <cstring>
#include <mutex>
#include <unordered_map>
#include <vector>

namespace LazyKeyModule
{
namespace
{
    char const* NameInDefaultLocale(SpellInfo const* spellInfo)
    {
        if (!spellInfo || !spellInfo->SpellName)
            return nullptr;
        return (*spellInfo->SpellName)[sWorld->GetDefaultDbcLocale()];
    }

    // A spell the class never learns itself (SkillLineAbility: NeverLearned on every row), known only as a talent's helper:
    // Lightning Overload's echo 408484 is a "Chain Lightning" with no cast time, cost or cooldown, at the top rank's level
    // and a higher id, so it won the rank pick and every press cast the free echo (desktop test 2026-12-05).
    bool IsHelperOnly(uint32 spellId)
    {
        SkillLineAbilityMapBounds const bounds = sSpellMgr->GetSkillLineAbilityMapBounds(spellId);
        bool any = false;
        for (auto itr = bounds.first; itr != bounds.second; ++itr)
        {
            any = true;
            if (SkillLineAbilityAcquireMethod(itr->second->AcquireMethod) != SkillLineAbilityAcquireMethod::NeverLearned)
                return false;
        }
        return any;
    }

    // Two spells are ranks of one spell when name, family, passiveness and first effect all match. The client data has
    // rank chains for only a few class spells, so the chains cannot be used for this.
    bool IsSameSpellRanks(SpellInfo const* a, char const* aName, SpellInfo const* b)
    {
        if (a->SpellFamilyName != b->SpellFamilyName || a->IsPassive() != b->IsPassive())
            return false;

        if (a->GetEffects().empty() != b->GetEffects().empty())
            return false;
        if (!a->GetEffects().empty())
        {
            SpellEffectInfo const& aEffect = a->GetEffect(EFFECT_0);
            SpellEffectInfo const& bEffect = b->GetEffect(EFFECT_0);
            if (aEffect.Effect != bEffect.Effect || aEffect.ApplyAuraName != bEffect.ApplyAuraName)
                return false;
        }

        char const* bName = NameInDefaultLocale(b);
        return bName && std::strcmp(aName, bName) == 0;
    }

    Difficulty DifficultyOf(Player const* player)
    {
        return player->IsInWorld() ? player->GetMap()->GetDifficultyID() : DIFFICULTY_NONE;
    }

    // Eating and drinking keep the player seated, so they must not stand the player up.
    bool IsEatOrDrink(SpellInfo const* spellInfo)
    {
        return spellInfo->HasAura(SPELL_AURA_MOD_REGEN) || spellInfo->HasAura(SPELL_AURA_MOD_POWER_REGEN);
    }

    // The client turns the character before it asks for a cast or a swing; the server has to do it for a key press.
    void FaceTarget(Player* player, Unit const* target)
    {
        if (!target || target == player)
            return;
        if (player->isInFront(target) || player->isMoving() || player->HasUnitState(UNIT_STATE_CONTROLLED))
            return;
        player->SetFacingToObject(target);
    }

    CastOutcome OutcomeOf(SpellCastResult result)
    {
        switch (result)
        {
            case SPELL_CAST_OK:
                return CastOutcome::Cast;
            case SPELL_FAILED_NOT_READY:
            case SPELL_FAILED_ITEM_NOT_READY:
            case SPELL_FAILED_TRY_AGAIN:
            case SPELL_FAILED_DONT_REPORT:          // cooldowns that start on an event, the ranged swing timer
            case SPELL_FAILED_OUT_OF_RANGE:
            case SPELL_FAILED_TOO_CLOSE:
            case SPELL_FAILED_LINE_OF_SIGHT:
            case SPELL_FAILED_MOVING:
            case SPELL_FAILED_UNIT_NOT_INFRONT:
            case SPELL_FAILED_NOT_STANDING:
            case SPELL_FAILED_SPELL_IN_PROGRESS:
            case SPELL_FAILED_INTERRUPTED:
            case SPELL_FAILED_INTERRUPTED_COMBAT:
            case SPELL_FAILED_STUNNED:
            case SPELL_FAILED_SILENCED:
            case SPELL_FAILED_PACIFIED:
            case SPELL_FAILED_CONFUSED:
            case SPELL_FAILED_FLEEING:
            case SPELL_FAILED_NOT_IN_CONTROL:
                return CastOutcome::Wait;
            case SPELL_FAILED_NO_POWER:
            case SPELL_FAILED_REAGENTS:
                return CastOutcome::NoResource;
            default:
                return CastOutcome::Refused;
        }
    }

    // Spell::prepare fills the power cost only after the check this module runs first, so the check alone would pass a
    // spell the player cannot pay for, and prepare would then send the red error text. Same test as Spell::CheckPower.
    SpellCastResult CheckPowerBeforePrepare(Player const* player, SpellInfo const* spellInfo, Spell* spell)
    {
        for (SpellPowerCost const& cost : spellInfo->CalcPowerCost(player, spellInfo->GetSchoolMask(), spell))
        {
            if (cost.Power == POWER_HEALTH || cost.Power == POWER_RUNES || cost.Power < 0 || cost.Power >= MAX_POWERS)
                continue;
            if (player->GetPower(cost.Power) < cost.Amount)
                return SPELL_FAILED_NO_POWER;
        }
        return SPELL_CAST_OK;
    }

    // The movement test Spell::prepare runs once it knows the cast time.
    SpellCastResult CheckMovementBeforePrepare(Player const* player, SpellInfo const* spellInfo, Spell* spell)
    {
        if (!player->isMoving() || player->CanCastSpellWhileMoving(spellInfo))
            return SPELL_CAST_OK;
        if (!spellInfo->InterruptFlags.HasFlag(SpellInterruptFlags::Movement))
            return SPELL_CAST_OK;
        return spellInfo->CalcCastTime(spell) > 0 ? SPELL_FAILED_MOVING : SPELL_CAST_OK;
    }

    Item* EquippedItem(Player const* player, uint8 equipmentSlot)
    {
        if (!player || equipmentSlot >= EQUIPMENT_SLOT_END)
            return nullptr;
        return player->GetItemByPos(INVENTORY_SLOT_BAG_0, equipmentSlot);
    }

    uint32 OnUseSpellOf(Item const* item)
    {
        // Player::CastItemUseSpell ignores the effects of legacy items, so they have no on-use spell here either.
        if (!item || item->GetTemplate()->HasFlag(ITEM_FLAG_LEGACY))
            return 0;

        for (ItemEffectEntry const* effect : item->GetEffects())
            if (effect->TriggerType == ITEM_SPELLTRIGGER_ON_USE && effect->SpellID > 0 && sSpellMgr->GetSpellInfo(effect->SpellID, DIFFICULTY_NONE))
                return uint32(effect->SpellID);

        return 0;
    }

    struct SignatureSpell
    {
        uint32 SpellId;
        uint32 SpecId;
    };

    struct ClassSpecs
    {
        uint8 Class;
        std::array<uint32, 4> RetailSpecs;          // 0 = unused
        std::array<SignatureSpell, 6> Signatures;   // checked in order; SpellId 0 = unused
        uint32 DefaultSpec;
    };

    constexpr std::array<ClassSpecs, 9> AllClassSpecs =
    {{
        { CLASS_WARRIOR, { 71, 72, 73, 0 },     { { { 23922, 73 }, { 12809, 73 }, { 23881, 72 }, { 12294, 71 } } }, 72 },
        { CLASS_PALADIN, { 65, 66, 70, 0 },     { { { 20473, 65 }, { 20925, 66 }, { 20066, 70 }, { 20216, 65 }, { 20375, 70 } } }, 70 },
        { CLASS_HUNTER,  { 253, 254, 255, 0 },  { { { 19574, 253 } } }, 254 },
        { CLASS_ROGUE,   { 259, 260, 261, 0 },  { { { 14177, 259 }, { 13750, 260 }, { 14185, 261 }, { 16511, 261 }, { 13877, 260 } } }, 260 },
        { CLASS_PRIEST,  { 256, 257, 258, 0 },  { { { 15473, 258 }, { 15286, 258 }, { 15407, 258 }, { 10060, 256 }, { 20711, 257 }, { 724, 257 } } }, 257 },
        { CLASS_SHAMAN,  { 262, 263, 264, 0 },  { { { 16190, 264 }, { 16188, 264 }, { 17364, 263 }, { 16166, 262 } } }, 263 },
        { CLASS_MAGE,    { 62, 63, 64, 0 },     { { { 12042, 62 }, { 11129, 63 }, { 11426, 64 }, { 11366, 63 }, { 12043, 62 } } }, 63 },
        { CLASS_WARLOCK, { 265, 266, 267, 0 },  { { { 18220, 265 }, { 18265, 265 }, { 19028, 266 }, { 18788, 266 }, { 17962, 267 }, { 17877, 267 } } }, 267 },
        { CLASS_DRUID,   { 102, 103, 104, 105 }, { { { 24858, 102 }, { 18562, 105 }, { 17116, 105 }, { 17007, 104 }, { 16979, 104 } } }, 103 },
    }};
}

uint32 HighestKnownRank(Player const* player, uint32 spellId)
{
    if (!player)
        return spellId;

    SpellInfo const* base = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
    char const* baseName = NameInDefaultLocale(base);
    if (!baseName || !*baseName)
        return spellId;

    uint32 bestId = 0;
    uint32 bestLevel = 0;
    for (auto const& [knownId, known] : player->GetSpellMap())
    {
        if (known.state == PLAYERSPELL_REMOVED || !known.active || known.disabled)
            continue;

        SpellInfo const* info = sSpellMgr->GetSpellInfo(knownId, DIFFICULTY_NONE);
        if (!info || !IsSameSpellRanks(base, baseName, info) || (knownId != spellId && IsHelperOnly(knownId)))
            continue;

        if (!bestId || info->BaseLevel > bestLevel || (info->BaseLevel == bestLevel && knownId > bestId))
        {
            bestId = knownId;
            bestLevel = info->BaseLevel;
        }
    }

    return bestId ? bestId : spellId;
}

bool IsReady(Player const* player, uint32 spellId)
{
    if (!player)
        return false;

    SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(HighestKnownRank(player, spellId), DifficultyOf(player));
    if (!spellInfo)
        return true;

    SpellHistory const* history = player->GetSpellHistory();
    return history->IsReady(spellInfo) && !history->HasGlobalCooldown(spellInfo);
}

namespace
{
    struct RecentCast
    {
        uint32 spell = 0;     // the rank cast
        ObjectGuid target;
        uint32 untilMs = 0;   // GameTime::GetGameTimeMS()
    };
    std::mutex s_recentLock;  // map threads: players on different maps press at the same time
    std::unordered_map<ObjectGuid, std::array<RecentCast, 4>> s_recent;

    void NoteCast(Player const* player, uint32 rankId, Unit const* target, uint32 windowMs)
    {
        uint32 const now = GameTime::GetGameTimeMS();
        std::lock_guard<std::mutex> lock(s_recentLock);
        std::array<RecentCast, 4>& slots = s_recent[player->GetGUID()];
        RecentCast* slot = &slots[0];
        for (RecentCast& r : slots)
        {
            if (r.spell == rankId) { slot = &r; break; }
            if (r.untilMs < slot->untilMs)
                slot = &r;
        }
        slot->spell = rankId;
        slot->target = target->GetGUID();
        slot->untilMs = now + windowMs;
    }
}

bool CastRecentlyOn(Player const* player, uint32 spellId, Unit const* target)
{
    if (!player || !target)
        return false;
    uint32 const rankId = HighestKnownRank(player, spellId);
    uint32 const now = GameTime::GetGameTimeMS();
    std::lock_guard<std::mutex> lock(s_recentLock);
    auto it = s_recent.find(player->GetGUID());
    if (it == s_recent.end())
        return false;
    for (RecentCast const& r : it->second)
        if (r.spell == rankId && r.target == target->GetGUID() && int32(r.untilMs - now) > 0)
            return true;
    return false;
}

// Modelled on WorldSession::HandleCastSpellOpcode -> Player::ExecutePendingSpellCastRequest, with the check-then-prepare
// of WorldSession::HandlePetActionHelper so that a refusal reaches no client error text.
CastOutcome CastSpell(Player* player, uint32 spellId, Unit* target)
{
    if (!player || !player->IsInWorld())
        return CastOutcome::Refused;

    uint32 const rankId = HighestKnownRank(player, spellId);
    SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(rankId, DifficultyOf(player));
    if (!spellInfo)
        return CastOutcome::Refused;

    if (!player->HasActiveSpell(rankId) && !spellInfo->HasAttribute(SPELL_ATTR8_SKIP_IS_KNOWN_CHECK))
        return CastOutcome::Refused;

    // Player hides Unit's one-argument form of this.
    auto [castInfo, triggerFlag] = static_cast<Unit const*>(player)->GetCastSpellInfo(spellInfo);
    spellInfo = castInfo;
    if (spellInfo->IsPassive() || player->isPossessing())
        return CastOutcome::Refused;

    // An auto-repeating shot at this target is already going; asking again would only interrupt it.
    if (spellInfo->IsAutoRepeatRangedSpell())
        if (Spell const* current = player->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL))
            if (current->m_spellInfo == spellInfo && target && current->m_targets.GetUnitTargetGUID() == target->GetGUID())
                return CastOutcome::Cast;

    // Buffs pick the rank the target's level allows, as for a client cast.
    if (target)
        if (SpellInfo const* levelRank = spellInfo->GetAuraRankForLevel(target->GetLevelForTarget(player)))
            spellInfo = levelRank;

    // Spell::prepare refuses these two with an error text before its own check, so they are tested here.
    if (DisableMgr::IsDisabledFor(DISABLE_TYPE_SPELL, spellInfo->Id, player))
        return CastOutcome::Refused;
    if (player->IsNonMeleeSpellCast(false, true, true, spellInfo->Id == 75))
        return CastOutcome::Wait;

    if (player->IsAlive() && !player->IsStandState() && !IsEatOrDrink(spellInfo))
        player->SetStandState(UNIT_STAND_STATE_STAND);

    FaceTarget(player, target);

    SpellCastTargets targets;
    if (target)
        targets.SetUnitTarget(target);

    Spell* spell = new Spell(player, spellInfo, triggerFlag);
    spell->m_fromClient = true;
    spell->InitExplicitTargets(targets);

    // Auto Shot and the wand straight to prepare, as the client's own cast: prepare queues an auto-repeat spell that is not
    // ready yet (Classic 1.60's Auto Shot wind-up, the ranged swing timer) as the current auto-repeat spell, and fires it
    // when it is. The strict check below refused it with DONT_REPORT before prepare, so Auto Shot never started (desktop
    // test 2026-12-05: 30 presses, no shot).
    if (spellInfo->IsAutoRepeatRangedSpell())
    {
        SpellCastResult const queued = spell->prepare(targets);
        if (queued == SPELL_CAST_OK || (queued == SPELL_FAILED_DONT_REPORT && player->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL)))
            return CastOutcome::Cast;
        TC_LOG_DEBUG("module.lazykey", "[lazykey] {}: {} ({}) refused: result {}", player->GetName(), SpellName(spellInfo->Id),
                     spellInfo->Id, uint32(queued));
        return OutcomeOf(queued);
    }

    SpellCastResult result = spell->CheckCast(true);
    if (result == SPELL_CAST_OK && !(triggerFlag & TRIGGERED_IGNORE_POWER_COST))
        result = CheckPowerBeforePrepare(player, spellInfo, spell);
    if (result == SPELL_CAST_OK && triggerFlag == TRIGGERED_NONE)
        result = CheckMovementBeforePrepare(player, spellInfo, spell);

    if (result != SPELL_CAST_OK)
    {
        TC_LOG_DEBUG("module.lazykey", "[lazykey] {}: {} ({}) refused before prepare: result {} at {}", player->GetName(),
                     SpellName(spellInfo->Id), spellInfo->Id, uint32(result),
                     target ? target->GetName() : std::string("no unit"));
        // Never prepared, so no spell event owns it yet.
        spell->finish(result);
        delete spell;
        // Call Pet with no pet to call (none tamed, stabled) answers DONT_REPORT, which is a Wait for event cooldowns and the
        // ranged swing: as a Wait every press stopped there and a petless hunter never shot (desktop test 2026-12-05).
        if (result == SPELL_FAILED_DONT_REPORT && spellInfo->HasEffect(SPELL_EFFECT_SUMMON_PET))
            return CastOutcome::Refused;
        return OutcomeOf(result);
    }

    // The window: the cast time, the flight (a debuff lands when the missile does) and a global cooldown.
    uint32 const windowMs = uint32(std::max<int32>(0, int32(spellInfo->CalcCastTime(spell)))) + 2000;
    // prepare owns the spell from here, also when it fails.
    CastOutcome const outcome = OutcomeOf(spell->prepare(targets));
    if (outcome == CastOutcome::Cast && target && target != player && target->IsAlive())
        NoteCast(player, rankId, target, windowMs);
    return outcome;
}

// Modelled on WorldSession::HandleAttackSwingOpcode.
void StartMeleeAttack(Player* player, Unit* target)
{
    if (!player || !target || target == player || !target->IsAlive() || player->IsMounted())
        return;

    if (!player->IsValidAttackTarget(target))
        return;

    // The client does not ask for a swing from a vehicle seat that cannot attack.
    if (Vehicle* vehicle = player->GetVehicle())
    {
        VehicleSeatEntry const* seat = vehicle->GetSeatForPassenger(player);
        if (!seat || !(seat->Flags & VEHICLE_SEAT_FLAG_CAN_ATTACK))
            return;
    }

    FaceTarget(player, target);
    player->Attack(target, true);
}

// Modelled on WorldSession::HandlePetAction: the pet bar's Attack button, through core's own helper.
void SendPetToAttack(Player* player, Unit* target)
{
    if (!player || !target || !target->IsAlive())
        return;

    Unit* pet = player->GetFirstControlled();
    if (!pet || !pet->IsAlive())
        return;

    WorldSession* session = player->GetSession();
    ObjectGuid const petGuid = pet->GetGUID();
    ObjectGuid const targetGuid = target->GetGUID();
    Position const targetPos = target->GetPosition();

    if (player->m_Controlled.size() == 1)
    {
        session->HandlePetActionHelper(pet, petGuid, COMMAND_ATTACK, ACT_COMMAND, targetGuid, targetPos);
        return;
    }

    // Several controlled units of the same kind (e.g. two of the same summon) all obey, as with the client's request.
    // Collected first because the helper may change m_Controlled.
    std::vector<Unit*> controlled;
    for (Unit* unit : player->m_Controlled)
        if (unit->GetEntry() == pet->GetEntry() && unit->IsAlive())
            controlled.push_back(unit);

    for (Unit* unit : controlled)
        session->HandlePetActionHelper(unit, petGuid, COMMAND_ATTACK, ACT_COMMAND, targetGuid, targetPos);
}

uint32 EquippedOnUseSpell(Player const* player, uint8 equipmentSlot)
{
    return OnUseSpellOf(EquippedItem(player, equipmentSlot));
}

bool IsEquippedItemReady(Player const* player, uint8 equipmentSlot)
{
    Item const* item = EquippedItem(player, equipmentSlot);
    uint32 const spellId = OnUseSpellOf(item);
    if (!spellId)
        return false;

    SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
    return spellInfo && player->GetSpellHistory()->IsReady(spellInfo, item->GetEntry());
}

// Modelled on WorldSession::HandleUseItemOpcode -> Player::ProcessItemCast.
CastOutcome UseEquippedItem(Player* player, uint8 equipmentSlot)
{
    Item* item = EquippedItem(player, equipmentSlot);
    if (!item)
        return CastOutcome::Refused;

    if (player->CanUseItem(item) != EQUIP_ERR_OK)
        return CastOutcome::Wait;

    uint32 const spellId = OnUseSpellOf(item);
    if (!spellId)
        return CastOutcome::Refused;

    SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);

    if (item->GetTemplate()->HasFlag(ITEM_FLAG_NOT_USEABLE_IN_ARENA) && player->InArena())
        return CastOutcome::Wait;
    if (player->IsInCombat() && !spellInfo->CanBeUsedInCombat(player))
        return CastOutcome::Wait;

    // Spell::prepare would answer these with an error text.
    if (!IsEquippedItemReady(player, equipmentSlot) || player->GetSpellHistory()->HasGlobalCooldown(spellInfo))
        return CastOutcome::Wait;
    if (player->IsNonMeleeSpellCast(false, true, true))
        return CastOutcome::Wait;

    if (item->GetBonding() == BIND_ON_USE || item->GetBonding() == BIND_ON_ACQUIRE || item->GetBonding() == BIND_QUEST)
    {
        if (!item->IsSoulBound())
        {
            item->SetState(ITEM_CHANGED, player);
            item->SetBinding(true);
            player->GetSession()->GetCollectionMgr()->AddItemAppearance(item);
        }
    }

    player->RemoveAurasWithInterruptFlags(SpellAuraInterruptFlags::ItemUse);

    SpellCastTargets targets;
    targets.SetUnitTarget(player);

    if (!sScriptMgr->OnItemUse(player, item, targets, ObjectGuid::Empty))
        player->CastItemUseSpell(item, spellId, targets, ObjectGuid::Empty, std::array<int32, 3>{});

    return CastOutcome::Cast;
}

namespace
{
    // The tree (0-2, left to right) of every talent node of a class, from the client's talent layout: the three trees are
    // drawn side by side in one trait tree, rows 600 apart, talents 600 apart in a row and a wide gap between the trees
    // (PlayerbotV2's ClassicSpec reads the same layout). Built once per class from the first player's config; empty when the
    // layout is not three trees.
    std::mutex s_treeLock;
    std::unordered_map<uint8, std::unordered_map<int32, uint8>> s_treeOfNode;

    std::unordered_map<int32, uint8> const* TreeOfNodes(Player const* player, UF::TraitConfig const& active)
    {
        uint8 const cls = player->GetClass();
        std::lock_guard lock(s_treeLock);
        if (auto itr = s_treeOfNode.find(cls); itr != s_treeOfNode.end())
            return itr->second.empty() ? nullptr : &itr->second;

        std::unordered_map<int32, uint8>& trees = s_treeOfNode[cls];
        std::vector<TraitMgr::NodeEntryInfo> const entries = TraitMgr::GetNodeEntriesForConfig(WorldPackets::Traits::TraitConfig(active));
        // The top row: the highest row that at least three nodes share (a hidden node above the trees must not shift the rows).
        std::vector<int32> ys;
        for (TraitMgr::NodeEntryInfo const& e : entries)
            if (TraitNodeEntry const* node = sTraitNodeStore.LookupEntry(e.TraitNodeID))
                ys.push_back(node->PosY);
        std::ranges::sort(ys);
        int32 topY = ys.empty() ? 0 : ys.front();
        for (int32 y : ys)
            if (std::ranges::count_if(ys, [&](int32 other) { return std::abs(other - y) <= 100; }) >= 3)
            {
                topY = y;
                break;
            }
        std::vector<std::pair<int32, int32>> placed;   // x, node
        for (TraitMgr::NodeEntryInfo const& e : entries)
        {
            TraitNodeEntry const* node = sTraitNodeStore.LookupEntry(e.TraitNodeID);
            if (!node)
                continue;
            int32 const row = int32(std::lround(double(node->PosY - topY) / 600.0));
            if (row < 0 || row > 6)
                continue;   // hidden nodes far below the trees
            placed.emplace_back(node->PosX, e.TraitNodeID);
        }
        std::ranges::sort(placed);
        std::vector<std::vector<int32>> columns(1);
        for (size_t i = 0; i < placed.size(); ++i)
        {
            if (i && placed[i].first - placed[i - 1].first >= 1500)
                columns.emplace_back();
            columns.back().push_back(placed[i].second);
        }
        std::erase_if(columns, [](std::vector<int32> const& c) { return c.size() < 8; });   // a stray node, not a tree
        if (columns.size() != 3)
            return nullptr;
        for (uint8 tree = 0; tree < 3; ++tree)
            for (int32 node : columns[tree])
                trees.emplace(node, tree);
        return &trees;
    }
}

std::array<int32, 3> TalentPointsPerTree(Player const* player)
{
    std::array<int32, 3> points = {};
    if (!player)
        return points;
    UF::TraitConfig const* active = player->GetTraitConfig(player->m_activePlayerData->ActiveCombatTraitConfigID);
    if (!active)
        return points;
    std::unordered_map<int32, uint8> const* trees = TreeOfNodes(player, *active);
    if (!trees)
        return points;
    for (UF::TraitEntry const& e : active->Entries)
        if (e.Rank > 0)
            if (auto itr = trees->find(e.TraitNodeID); itr != trees->end())
                points[itr->second] += e.Rank;
    return points;
}

uint32 EffectiveSpecId(Player const* player)
{
    if (!player)
        return 0;

    uint32 const realSpec = uint32(player->GetPrimarySpecialization());
    for (ClassSpecs const& classSpecs : AllClassSpecs)
    {
        if (classSpecs.Class != player->GetClass())
            continue;

        for (uint32 retailSpec : classSpecs.RetailSpecs)
            if (retailSpec && retailSpec == realSpec)
                return realSpec;

        // The tree with the most talent points (a hybrid like the 23/0/28 Shockadin plays its deepest tree); the first on a tie.
        // A druid's Feral tree is Feral (cat): the tank role comes from Bear Form or `.lazy tank` (RoleOf), not the talents.
        std::array<int32, 3> const points = TalentPointsPerTree(player);
        if (int32 const most = std::ranges::max(points); most > 0)
        {
            size_t const tree = size_t(std::ranges::find(points, most) - points.begin());
            uint32 const spec = classSpecs.Class == CLASS_DRUID ? std::array<uint32, 3>{ 102, 103, 105 }[tree] : classSpecs.RetailSpecs[tree];
            if (spec)
                return spec;
        }

        for (SignatureSpell const& signature : classSpecs.Signatures)
            if (signature.SpellId && player->HasSpell(signature.SpellId))
                return signature.SpecId;

        return classSpecs.DefaultSpec;
    }

    return realSpec;
}

// Tank/healer = retail ChrSpecializationEntry::Role; written out because the Forever client has one spec per class, so those rows are missing.
SpecRole RoleOfSpec(uint8 playerClass, uint32 specId)
{
    switch (playerClass)
    {
        case CLASS_WARRIOR:
            if (specId == 73)
                return SpecRole::Tank;
            break;
        case CLASS_PALADIN:
            if (specId == 66)
                return SpecRole::Tank;
            if (specId == 65)
                return SpecRole::Healer;
            break;
        case CLASS_PRIEST:
            if (specId == 256 || specId == 257)
                return SpecRole::Healer;
            break;
        case CLASS_SHAMAN:
            if (specId == 264)
                return SpecRole::Healer;
            break;
        case CLASS_DRUID:
            if (specId == 104)
                return SpecRole::Tank;
            if (specId == 105)
                return SpecRole::Healer;
            break;
        default:
            break;
    }
    return SpecRole::Damage;
}

int32 DisplayPower(Player const* player, Powers power)
{
    if (!player || power < 0 || power >= MAX_POWERS)
        return 0;

    // No entry or a zero modifier: the stored value is already what the client shows.
    PowerTypeEntry const* powerType = sDB2Manager.GetPowerTypeEntry(power);
    int32 const modifier = powerType ? powerType->DisplayModifier : 0;
    return modifier ? player->GetPower(power) / modifier : player->GetPower(power);
}

char const* SpellName(uint32 spellId)
{
    char const* name = NameInDefaultLocale(sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE));
    return name && *name ? name : "spell";
}
}
