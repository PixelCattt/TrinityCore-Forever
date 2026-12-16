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


// One-button rotation for every class but the warlock: gathers the facts for LazyKey::Pick (LazyKeyRules.h) from the live Player and
// casts the answer (LazyKeyGame.h: highest known rank, a cast with the server's own checks). World thread only (the command runs there).
//
// A spell the server refuses (no mana, no proc, wrong stance or weapon) is taken out of the choice for a few seconds and the press picks
// again, so a missing proc or resource never holds the rotation back. A cast that costs no global cooldown (Heroic Strike, Maul, trinket-like
// cooldowns, Auto Shot) is followed by the next pick in the same press. Melee classes start their swing and the pet joins the fight.

#include "LazyKeyPress.h"

#include "LazyKeyGame.h"
#include "LazyKeyRules.h"
#include "Creature.h"
#include "DB2Stores.h"
#include "GameTime.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Map.h"
#include "Pet.h"
#include "Player.h"
#include "SharedDefines.h"
#include "Spell.h"
#include "TemporarySummon.h"
#include "SpellAuraDefines.h"
#include "SpellAuras.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "World.h"

#include <algorithm>
#include <chrono>
#include <unordered_map>

namespace LazyKeyModule {

namespace {

constexpr float  kSpellRange  = 30.0f;
constexpr float  kShotRange   = 35.0f;   // Auto Shot / Hunter shots
constexpr float  kHealRange   = 40.0f;
constexpr float  kCloseRange  = 8.0f;    // an enemy this near is on the player
constexpr uint32 kBlockMs     = 3000;    // how long a refused spell stays out of the choice
constexpr int    kMaxPicks    = 6;

int32 Pct(int64 value, int64 max) { return max > 0 ? int32(value * 100 / max) : 100; }

// Per player: spell id -> game time (ms) until which the spell is left out.
std::unordered_map<uint64, std::unordered_map<uint32, uint32>> s_blocked;

LazyKey::Form FormOf(Player const* p)
{
    using LazyKey::Form;
    switch (p->GetShapeshiftForm())
    {
        case FORM_BEAR_FORM:
        case FORM_DIRE_BEAR_FORM:     return Form::Bear;
        case FORM_CAT_FORM:           return Form::Cat;
        case FORM_MOONKIN_FORM:       return Form::Moonkin;
        case FORM_BATTLE_STANCE:      return Form::Battle;
        case FORM_DEFENSIVE_STANCE:   return Form::Defensive;
        case FORM_BERSERKER_STANCE:   return Form::Berserker;
        case FORM_SHADOWFORM:         return Form::Shadow;
        case FORM_STEALTH:            return Form::Stealth;
        default:                      return Form::None;
    }
}

LazyKey::Role RoleOf(Player const* p, std::string const& arg, uint32 spec)
{
    using LazyKey::Role;
    if (arg == "tank")
        return Role::Tank;
    if (arg == "heal" || arg == "healer")
        return Role::Heal;
    if (arg == "dps" || arg == "damage")
        return Role::Dps;
    // Feral talents serve the cat and the bear alike: a druid in Bear Form tanks, any other form (or none) plays the cat.
    if (p->GetClass() == CLASS_DRUID && spec == 103 && FormOf(p) == LazyKey::Form::Bear)
        return Role::Tank;
    switch (RoleOfSpec(p->GetClass(), spec))
    {
        case SpecRole::Tank:   return Role::Tank;
        case SpecRole::Healer: return Role::Heal;
        default:               return Role::Dps;
    }
}

bool HasWand(Player const* p)
{
    Item const* ranged = p->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_RANGED);
    ItemTemplate const* tmpl = ranged ? ranged->GetTemplate() : nullptr;
    return tmpl && tmpl->GetClass() == ITEM_CLASS_WEAPON && tmpl->GetSubClass() == ITEM_SUBCLASS_WEAPON_WAND;
}

bool MainHandImbued(Player const* p)
{
    Item const* mh = p->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_MAINHAND);
    return mh && mh->GetEnchantmentId(TEMP_ENCHANTMENT_SLOT) != 0;
}

} // namespace

std::string LazyKeyPress(Player* p, std::string const& roleArg)
{
    if (!p || !p->IsAlive() || !p->GetMap())
        return {};
    uint8 const cls = p->GetClass();
    std::vector<uint32> const& spells = LazyKey::Spells(cls);
    if (spells.empty())
        return "Lazy key: there is no rotation for your class.";

    Unit* target = p->GetSelectedUnit();
    bool const valid_target = target && target->IsAlive() && p->IsValidAttackTarget(target);

    uint32 const spec = EffectiveSpecId(p);
    LazyKey::Input in;
    in.cls  = cls;
    in.role = RoleOf(p, roleArg, spec);
    in.form = FormOf(p);
    in.tree = LazyKey::TreeOfSpec(cls, spec);

    // The heal target: the most hurt friendly player in reach, the player included.
    Player* healee = nullptr;
    int32 lowest = 101;
    auto consider = [&](Player* m)
    {
        if (!m || !m->IsAlive() || m->GetMap() != p->GetMap())
            return;
        if (m != p && (p->GetDistance(m) > kHealRange || !p->IsWithinLOSInMap(m) || !p->IsValidAssistTarget(m)))
            return;
        int32 const pct = Pct(m->GetHealth(), m->GetMaxHealth());
        if (pct < 75)
            ++in.hurt_count;
        if (pct < lowest)
        {
            lowest = pct;
            healee = m;
        }
    };
    consider(p);
    if (Group const* g = p->GetGroup())
        for (GroupReference const& ref : g->GetMembers())
            if (Player* m = ref.GetSource(); m && m != p)
                consider(m);

    // The player's own totems (shaman): the spells that made them.
    std::vector<uint32> totemSpells;
    for (uint8 slot = SUMMON_SLOT_TOTEM; slot < MAX_TOTEM_SLOT; ++slot)
        if (!p->m_SummonSlot[slot].IsEmpty())
            if (Creature const* totem = p->GetMap()->GetCreature(p->m_SummonSlot[slot]); totem && totem->IsAlive())
                totemSpells.push_back(uint32(*totem->m_unitData->CreatedBySpell));
    if (cls == CLASS_SHAMAN)
        for (uint8 slot = SUMMON_SLOT_TOTEM; slot < MAX_TOTEM_SLOT; ++slot)
            if (!p->m_SummonSlot[slot].IsEmpty())
            {
                Creature const* totem = p->GetMap()->GetCreature(p->m_SummonSlot[slot]);
                TC_LOG_DEBUG("module.lazykey", "[lazykey] {}: totem slot {}: {} alive={} by spell {} at {:.1f} yd", p->GetName(), slot,
                             totem ? totem->GetEntry() : 0, totem && totem->IsAlive(), totem ? uint32(*totem->m_unitData->CreatedBySpell) : 0,
                             totem ? p->GetDistance(totem) : -1.0f);
            }
    Spell const* channel = p->GetCurrentSpell(CURRENT_CHANNELED_SPELL);
    uint32 const channelId = channel ? channel->GetSpellInfo()->Id : 0;
    auto auraFact = [](Aura const* aura, uint32 id)
    {
        LazyKey::AuraFact f;
        f.id = id;
        f.stacks = std::max<int>({ 1, aura->GetStackAmount(), aura->GetCharges() });
        f.left_ms = aura->GetDuration();
        return f;
    };

    // A next-swing attack already queued (Heroic Strike, Cleave, Raptor Strike) is refused if pressed again: not ready, so the
    // press goes on to the next spell of the list.
    Spell const* nextSwing = p->GetCurrentSpell(CURRENT_MELEE_SPELL);
    uint32 const nextSwingId = nextSwing ? nextSwing->GetSpellInfo()->Id : 0;

    for (uint32 id : spells)
    {
        uint32 const rank = HighestKnownRank(p, id);
        if (p->HasSpell(rank))
            in.known.push_back(id);
        if (IsReady(p, id) && !(nextSwingId && (nextSwingId == rank || nextSwingId == id)))
            in.ready.push_back(id);
        else if (!in.on_gcd && p->HasSpell(rank))
            if (SpellInfo const* info = sSpellMgr->GetSpellInfo(rank, DIFFICULTY_NONE))
                in.on_gcd = info->StartRecoveryCategory && p->GetSpellHistory()->HasGlobalCooldown(info);
        if (Aura const* aura = p->GetAura(rank))
        {
            in.on_self.push_back(id);
            in.self_auras.push_back(auraFact(aura, id));
        }
        if (valid_target)
        {
            if (Aura const* aura = target->GetAura(rank, p->GetGUID()))
            {
                in.on_target.push_back(id);
                in.target_auras.push_back(auraFact(aura, id));
            }
            else if (LazyKeyModule::CastRecentlyOn(p, id, target))
            {
                // Just cast on it, the aura not seen yet (or a miss): as if up and fresh, so the next press moves on.
                in.on_target.push_back(id);
                LazyKey::AuraFact f;
                f.id = id;
                f.stacks = 1;
                SpellInfo const* info = sSpellMgr->GetSpellInfo(rank, DIFFICULTY_NONE);
                f.left_ms = info && info->GetMaxDuration() > 0 ? info->GetMaxDuration() : 30000;
                in.target_auras.push_back(f);
            }
            // Anyone's, any rank: another warrior's Sunder Armor, another warlock's curse.
            if (AuraApplication const* app = target->GetAuraApplicationOfRankedSpell(rank))
                in.target_auras_any.push_back(auraFact(app->GetBase(), id));
        }
        if (healee && healee->HasAura(rank, p->GetGUID()))
            in.on_healee.push_back(id);
        if (SpellInfo const* info = sSpellMgr->GetSpellInfo(rank, DIFFICULTY_NONE))
        {
            if (int64 const left = std::chrono::duration_cast<Milliseconds>(p->GetSpellHistory()->GetRemainingCooldown(info)).count(); left > 0)
                in.cd_left.emplace_back(id, int(left));
            bool const casterState = !info->CasterAuraState || p->HasAuraState(AuraStateType(info->CasterAuraState), info, p);
            bool const targetState = !info->TargetAuraState || (valid_target && target->HasAuraState(AuraStateType(info->TargetAuraState), info, p));
            if (casterState && targetState)
                in.usable.push_back(id);
        }
        if (std::ranges::find(totemSpells, rank) != totemSpells.end())
            in.totems.push_back(id);
        if (channelId && channelId == rank)
            in.channeling = id;
    }
    if (p->HasAura(LazyKey::Id::WeakenedSoul))
        in.on_self.push_back(LazyKey::Id::WeakenedSoul);
    if (healee && healee->HasAura(LazyKey::Id::WeakenedSoul))
        in.on_healee.push_back(LazyKey::Id::WeakenedSoul);

    in.has_healee     = healee != nullptr;
    in.healee_is_self = healee == p;
    in.healee_hp_pct  = healee ? lowest : 100;

    in.casting        = p->IsNonMeleeSpellCast(false, false, true);
    if (in.casting)
        for (CurrentSpellTypes type : { CURRENT_GENERIC_SPELL, CURRENT_CHANNELED_SPELL })
            if (Spell const* spell = p->GetCurrentSpell(type))
                in.cast_left_ms = std::max<int>(in.cast_left_ms, spell->GetTimer());
    in.moving         = p->isMoving();
    in.swing_left_ms  = int(p->getAttackTimer(BASE_ATTACK));
    in.points         = TalentPointsPerTree(p);
    if (Pet const* pet = p->GetPet(); pet && pet->IsAlive())
        in.pet_hp_pct = Pct(pet->GetHealth(), pet->GetMaxHealth());
    if (Item const* oh = p->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_OFFHAND))
        in.offhand_imbued = oh->GetEnchantmentId(TEMP_ENCHANTMENT_SLOT) != 0;
    in.in_combat      = p->IsInCombat();
    in.has_target     = valid_target;
    in.stealthed      = p->HasStealthAura();
    in.auto_shooting  = p->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL) != nullptr;
    in.wand           = HasWand(p);
    in.has_pet        = p->GetPet() && p->GetPet()->IsAlive();
    if (p->GetClass() == CLASS_HUNTER)
    {
        // Summon Hawk (1293241) summons creature 264850 for 18 s; a third replaces the oldest.
        std::list<Creature*> hawks;
        p->GetCreatureListWithEntryInGrid(hawks, 264850, 100.0f);
        for (Creature const* hawk : hawks)
            if (hawk->IsAlive() && hawk->IsSummon() && hawk->ToTempSummon()->GetSummonerGUID() == p->GetGUID())
                ++in.hawks;
    }
    in.weapon_imbued  = MainHandImbued(p);
    in.level          = int32(p->GetLevel());
    in.hp_pct         = Pct(p->GetHealth(), p->GetMaxHealth());
    in.mana_pct       = Pct(p->GetPower(POWER_MANA), p->GetMaxPower(POWER_MANA));
    in.rage           = DisplayPower(p, POWER_RAGE);
    in.energy         = DisplayPower(p, POWER_ENERGY);
    in.combo          = p->GetPower(POWER_COMBO_POINTS);
    if (Aura const* echoes = p->GetAura(LazyKey::Id::EchoOfCommand))
        in.echo_stacks = echoes->GetStackAmount();

    if (valid_target)
    {
        Creature const* c = target->ToCreature();
        float const dist = p->GetDistance(target);
        in.target_in_melee        = p->IsWithinMeleeRange(target);
        in.target_in_range        = dist <= (cls == CLASS_HUNTER ? kShotRange : kSpellRange);
        in.target_behind          = target->isInBackInMap(p, kCloseRange);
        in.target_casting         = target->IsNonMeleeSpellCast(false, false, true);
        in.target_boss            = (c && (c->IsDungeonBoss() || c->isWorldBoss())) || target->GetMaxHealth() >= 100000;
        in.target_player          = target->IsPlayer();
        in.target_on_me           = target->GetVictim() == p;
        in.target_attacking       = target->GetVictim() != nullptr;
        in.target_undead_or_demon = (target->GetCreatureTypeMask() & CREATURE_TYPEMASK_DEMON_OR_UNDEAD) != 0;
        in.target_elite           = c && c->IsElite();
        // Judgement of the Crusader, any rank, from this player (the debuff is its own spell, not the seal's)
        for (uint32 id : { 21183u, 20188u, 20300u, 20301u, 20302u, 20303u })
            if (target->HasAura(id, p->GetGUID()))
                in.crusader_judged = true;
        in.target_hp_pct          = Pct(target->GetHealth(), target->GetMaxHealth());
        in.creature_type          = c ? uint8(target->GetCreatureType()) : 0;
        in.target_distance        = int(dist);
        {
            // Every fighting enemy within 8 yards of the target, the target included: what a cleave, a chain or an area spell there hits.
            std::list<Unit*> near;
            Trinity::AnyUnfriendlyUnitInObjectRangeCheck check(target, p, kCloseRange);
            Trinity::UnitListSearcher<Trinity::AnyUnfriendlyUnitInObjectRangeCheck> searcher(target, near, check);
            Cell::VisitAllObjects(target, searcher, kCloseRange);
            in.enemies_near_target = 1;
            for (Unit const* u : near)
                if (u != target && u->IsAlive() && u->IsInCombat() && !u->IsTotem() && p->IsValidAttackTarget(u))
                    ++in.enemies_near_target;
        }
        for (Unit const* attacker : p->getAttackers())
            if (attacker->IsAlive() && p->GetDistance(attacker) <= kCloseRange)
                ++in.attackers_close;

        // Melee swing and the pet join the fight; neither costs a global cooldown. The swing is armed at any range, like the
        // client's /startattack: it lands once the player is in reach, so a press while closing in (or with every spell on
        // cooldown) still starts it. Only an enemy: StartMeleeAttack refuses a friendly target.
        if (LazyKey::WantsAutoAttack(in) && p->GetVictim() != target)
            StartMeleeAttack(p, target);
        // The pet goes in with the first press on an enemy (the press is the pull), not only once the player is in combat.
        Pet* pet = p->GetPet();
        if (pet && pet->IsAlive() && pet->GetVictim() != target)
            SendPetToAttack(p, target);
    }
    else
    {
        for (Unit const* attacker : p->getAttackers())
            if (attacker->IsAlive() && p->GetDistance(attacker) <= kCloseRange)
                ++in.attackers_close;
    }

    // Every fighting enemy within 8 yards, whoever it is hitting (a bot tank's pull counts): the area spells that ask for it.
    {
        std::list<Unit*> near;
        Trinity::AnyUnfriendlyUnitInObjectRangeCheck check(p, p, kCloseRange);
        Trinity::UnitListSearcher<Trinity::AnyUnfriendlyUnitInObjectRangeCheck> searcher(p, near, check);
        Cell::VisitAllObjects(p, searcher, kCloseRange);
        for (Unit const* u : near)
            if (u->IsAlive() && u->IsInCombat() && !u->IsTotem() && p->IsValidAttackTarget(u))
                ++in.enemies_close;
    }

    uint32 const now = GameTime::GetGameTimeMS();
    std::unordered_map<uint32, uint32>& blocked_until = s_blocked[p->GetGUID().GetCounter()];

    std::string refused;
    for (int attempt = 0; attempt < kMaxPicks; ++attempt)
    {
        in.blocked.clear();
        for (auto const& [id, until] : blocked_until)
            if (until > now)
                in.blocked.push_back(id);

        LazyKey::Choice const pick = LazyKey::Pick(in);
        if (pick.cancel_form)
        {
            // A druid healing out of a form: leave it (no global cooldown) and pick the heal.
            p->RemoveAurasByType(SPELL_AURA_MOD_SHAPESHIFT);
            in.form = LazyKey::Form::None;
            continue;
        }
        if (!pick.spell)
        {
            TC_LOG_DEBUG("module.lazykey", "[lazykey] {}: nothing ({}) tree={} points={}/{}/{} hp={} mana={} rage={} energy={} combo={} target_hp={}", p->GetName(),
                         pick.why, in.tree, in.points[0], in.points[1], in.points[2], in.hp_pct, in.mana_pct, in.rage, in.energy, in.combo,
                         in.target_hp_pct);
            return refused;
        }

        Unit* cast_at = nullptr;
        switch (pick.at)
        {
            case LazyKey::At::Target:
                cast_at = valid_target ? target : nullptr;
                break;
            case LazyKey::At::Healee:
                cast_at = healee ? healee : p;
                break;
            case LazyKey::At::Self:
            {
                // A spell that needs a unit (a heal, a shield) goes on the player; the rest (stances, auras, area spells) takes none.
                SpellInfo const* info = sSpellMgr->GetSpellInfo(pick.spell, DIFFICULTY_NONE);
                // A finisher on the player that still names the enemy holding the combo points (Slice and Dice's dummy
                // effect: refused with the player as its unit, 2026-12-05 desktop test) takes the target.
                if (info && info->NeedsExplicitUnitTarget())
                    cast_at = (info->GetExplicitTargetMask() & TARGET_FLAG_UNIT_ENEMY) && valid_target ? target : p;
                else
                    cast_at = nullptr;
                break;
            }
        }
        CastOutcome const r = CastSpell(p, pick.spell, cast_at);
        TC_LOG_DEBUG("module.lazykey", "[lazykey] {}: {} ({}) -> {} role={} tree={} points={}/{}/{} hp={} mana={} rage={} energy={} combo={} target_hp={} healee_hp={}",
                     p->GetName(), SpellName(HighestKnownRank(p, pick.spell)), pick.why, uint32(r), uint32(in.role), in.tree,
                     in.points[0], in.points[1], in.points[2], in.hp_pct,
                     in.mana_pct, in.rage, in.energy, in.combo, in.target_hp_pct, in.healee_hp_pct);
        if (r == CastOutcome::Cast && LazyKey::OffGlobalCooldown(pick.spell))
        {
            // No global cooldown spent: the same press goes on to the next spell.
            in.ready.erase(std::remove(in.ready.begin(), in.ready.end(), pick.spell), in.ready.end());
            continue;
        }
        switch (r)
        {
            case CastOutcome::Cast:
            case CastOutcome::Wait:
                return refused;
            default:
                // Refused (no mana, no proc, wrong stance or weapon...): leave it out for a few seconds and pick the next step.
                blocked_until[pick.spell] = now + kBlockMs;
                if (r == CastOutcome::NoResource && cls != CLASS_WARRIOR && cls != CLASS_ROGUE
                    && in.form != LazyKey::Form::Bear && in.form != LazyKey::Form::Cat)
                    refused = "Lazy key: out of mana or reagents for " + std::string(SpellName(HighestKnownRank(p, pick.spell))) + ", skipping it.";
                break;
        }
    }
    return refused;
}

} // namespace LazyKeyModule
