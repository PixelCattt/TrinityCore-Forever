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

// Classic 1.60 port of VMaNGOS src/scripts/world/go_scripts.cpp (ScriptDev2 lineage, GPL-2)
// Field Repair Bot 74A schematic: teaches spell 22704 to engineers (skill >= 300)

#include "ScriptMgr.h"
#include "ClassicCampPlacements.h"
#include "AreaTrigger.h"
#include "AreaTriggerAI.h"
#include "Battleground.h"
#include "CellImpl.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "GridNotifiersImpl.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "SharedDefines.h"
#include "Creature.h"
#include "RestMgr.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "UpdateFields.h"
#include <array>
#include <list>
#include <set>

using namespace ClassicCamp;

/*######
## go_field_repair_bot_74A
######*/

enum FieldRepairBot74A
{
    FIELD_REPAIR_BOT_SPELL_LEARNED  = 22704,    // Field Repair Bot 74A
    FIELD_REPAIR_BOT_SPELL_LEARN    = 22864,    // teaches 22704
    FIELD_REPAIR_BOT_SKILL_REQUIRED = 300
};

struct classic_go_field_repair_bot_74A : public GameObjectAI
{
    classic_go_field_repair_bot_74A(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipHello(Player* player) override
    {
        if (player->HasSkill(SKILL_ENGINEERING) && player->GetBaseSkillValue(SKILL_ENGINEERING) >= FIELD_REPAIR_BOT_SKILL_REQUIRED
            && !player->HasSpell(FIELD_REPAIR_BOT_SPELL_LEARNED))
            player->CastSpell(player, FIELD_REPAIR_BOT_SPELL_LEARN, false);
        return true;
    }
};

/*######
## classic_spell_campfire_rest (1289723)
######*/

// Classic 1.60 (WoW Forever) camping: sitting near a campfire starts this 60 s rest (WorldSession::HandleStandStateChangeOpcode);
// when it runs out the player gets the "Boosted ..." buff of every camp feature near where they sit (client spell texts: "Players
// sitting or crafting nearby for 1 min will gain benefits from other camp features") and, still sitting by the fire, the next rest
// starts (ymir sniff of the official beta). Standing up removes it early, so the minute has to be sat out in one go.
enum CampfireRest
{
    SPELL_CAMPFIRE_REST         = 1289723,
    SPELL_BOOSTED_REST          = 1229451,  // Camp Tent
    SPELL_BOOSTED_CRIT          = 1229519,  // Camp Chair
    SPELL_BOOSTED_ATTACK_POWER  = 1230164,  // Lodestone
    SPELL_BOOSTED_MANA_REGEN    = 1230587,  // Mana Well
    SPELL_EXTRA_STRENGTH        = 1230172,  // Sharpening Wheel
    SPELL_BOOSTED_INTELLECT     = 1229513,  // Incense Candle
    SPELL_BOOSTED_SPIRIT        = 1229718,  // Faction Banner
    SPELL_BOOSTED_STAMINA       = 1230124,  // First Aid Kit
    SPELL_BOOSTED_STATS_PCT     = 1230098,  // Fish Bowl
    SPELL_BOOSTED_STATS_LUTE    = 1230653,  // Enchanted Lute: armor, all stats, all resistances
    SPELL_CAMP_BENEFITS         = 1229741,  // visible summary buff ("Gained the following camp benefits: ...")
    SPELL_FOCUS_CAMPFIRE        = 4
};

// The Great Outdoors (95998, 96101, 96604-96608) credit, client criteria trees (Criteria/CriteriaTree/ModifierTree DB2):
// "Sit near the campfire" = complete hidden quest 98289 while the rest aura 1289723 is on (or emote 86, the typed /sit).
// "Gain the Boosted Rest buff" = ANY of { gain aura 1229451, complete hidden quest 99582 while the rest aura is on }.
// Neither hidden quest is in any client or server quest table; the server completes them. INFERRED: 98289 when a rest starts
// (the one moment its aura condition is new), 99582 when a minute of rest at the camp gives Boosted Rest.
enum CampTutorialQuests
{
    QUEST_CAMP_TUTORIAL_SIT         = 98289,
    QUEST_CAMP_TUTORIAL_BOOSTED     = 99582
};

// the Basic Campfire of the adventurer camps (Goldshire, Brill, Kharanos, Razor Hill, Bloodhoof, Dolanaar, Zephras Isle): a fixed
// spawn, unlike a player's fire (summoned, no spawn id)
static constexpr uint32 GO_BASIC_CAMPFIRE = 529161;

// Camp features -> their "Boosted ..." buff. The features are the gameobjects summoned by the placement spells (1307229 Camp Chair,
// 1307254 Lodestone, ... effect 50); only Chair, Lodestone and Mana Well have templates so far (sniffed next to the camping
// trainer's fire), the others need a sniff of placing them. The trainer's camp has its tent as a creature.
struct CampFeature
{
    uint32 Entry;
    bool IsCreature;
    uint32 Buff;
};

static constexpr CampFeature CampFeatures[] =
{
    { 263398, true,  SPELL_BOOSTED_REST },          // Camp Tent (creature, camping trainer's camp)
    { 528996, false, SPELL_BOOSTED_REST },          // Camp Tent
    { 612275, false, SPELL_BOOSTED_CRIT },          // Camp Chair
    { 651956, false, SPELL_BOOSTED_ATTACK_POWER },  // Lodestone
    { 651948, false, SPELL_BOOSTED_MANA_REGEN },    // Mana Well
    { 651950, false, SPELL_EXTRA_STRENGTH },        // Sharpening Wheel
    { 651955, false, SPELL_BOOSTED_INTELLECT },     // Incense Candle
    { 612350, false, SPELL_BOOSTED_SPIRIT },        // Faction Banner
    { 612351, false, SPELL_BOOSTED_SPIRIT },        // Faction Banner
    { 651953, false, SPELL_BOOSTED_STAMINA },       // First Aid Kit
    { 651954, false, SPELL_BOOSTED_STATS_PCT },     // Fish Bowl
    { 651952, false, SPELL_BOOSTED_STATS_LUTE },    // Enchanted Lute
    // tier 2/3 features that "provide all of the benefits of" the one they replace (70790 client texts of their placement spells;
    // gameobjects from the spells' effect 50). Without these, placing one over the lower feature lost its buff.
    { 612120, false, SPELL_BOOSTED_MANA_REGEN },    // Fermenter (1307242), over a Mana Well
    { 612092, false, SPELL_BOOSTED_STATS_PCT },     // Fishing Hut (1307246), over a Fish Bowl
    { 612090, false, SPELL_BOOSTED_STATS_PCT },     // Fishing Rack (1307247), over a Fish Bowl
    { 612087, false, SPELL_BOOSTED_INTELLECT },     // Greenhouse (1307248), over an Incense Candle
    { 612136, false, SPELL_EXTRA_STRENGTH },        // Master Forge (1307261), over a Sharpening Wheel
    { 612110, false, SPELL_BOOSTED_STAMINA },       // Plague Doctor's Laboratory (1307265), over a First Aid Kit
    // the other four tier 2/3 features were missing, so a camp that had upgraded its Lute, Chair, Banner or Lodestone lost that buff
    // and the rest only started over (Discord, 6_1_8_8_1 2026-11-16: "the timer resets instead of applying")
    { 612130, false, SPELL_BOOSTED_STATS_LUTE },    // Arcane Salvager (1307223), over an Enchanted Lute
    { 612088, false, SPELL_BOOSTED_CRIT },          // Field Guide (1307243), over a Camp Chair
    { 612142, false, SPELL_BOOSTED_SPIRIT },        // Loom (1307255), over a Faction Banner
    { 612134, false, SPELL_BOOSTED_ATTACK_POWER },  // Molten Foundry (1307264), over a Lodestone
    // the profession features that also "provide all of the benefits of" a basic one (70399 client texts, Discord, Sagiroth
    // 2026-11-25). Some have no template yet (Anvil, Alchemy Laboratory, Arcane Forge, Sewing Machine, Trapper's Workbench, Toxin
    // Study, Seed Hybridizer): they need a sniff of placing them, and count here as soon as they can be placed.
    { 612125, false, SPELL_EXTRA_STRENGTH },        // Anvil (1307175), over a Sharpening Wheel
    { 612139, false, SPELL_BOOSTED_MANA_REGEN },    // Alchemy Laboratory (1307172), over a Mana Well
    { 612143, false, SPELL_BOOSTED_STATS_LUTE },    // Arcane Forge (1307176), over an Enchanted Lute
    { 654285, false, SPELL_BOOSTED_ATTACK_POWER },  // Rock Garden (1307386), over a Lodestone
    { 612122, false, SPELL_BOOSTED_REST },          // Tanning Rack (1307395), over a Camp Tent
    { 612140, false, SPELL_BOOSTED_REST },          // Sewing Machine (1307391), over a Camp Tent
    { 612123, false, SPELL_BOOSTED_SPIRIT },        // Spinning Wheel (1307393), over a Faction Banner
    { 612082, false, SPELL_BOOSTED_CRIT },          // Trapper's Workbench (1307397), over a Camp Chair
    { 612091, false, SPELL_BOOSTED_STAMINA },       // Toxin Study (1307396), over a First Aid Kit
    { 260105, true,  SPELL_BOOSTED_INTELLECT },     // Seed Hybridizer (1307387, a creature), over an Incense Candle
};

// The buffs scale with level in steps (client tooltips: "$?$PL<12[3]?$PL<24[8]...[$1230124s1]"); the spell's own value is the
// highest step. Returns the value for 'level', or -1 to keep the spell's value.
struct CampTier { uint8 BelowLevel; int32 Value; };

static int32 CampTierValue(uint8 level, std::initializer_list<CampTier> tiers)
{
    for (CampTier const& tier : tiers)
        if (level < tier.BelowLevel)
            return tier.Value;
    return -1;
}

static void CastCampBuff(Unit* target, uint32 buff)
{
    uint8 level = target->GetLevel();
    CastSpellExtraArgs args(TRIGGERED_FULL_MASK);
    auto setValue = [&](uint8 effIndex, int32 value)
    {
        if (value >= 0)
            args.AddSpellMod(SpellValueModFloat(SPELLVALUE_BASE_POINT0 + effIndex), float(value));
    };

    switch (buff)
    {
        case SPELL_BOOSTED_STAMINA:
            setValue(0, CampTierValue(level, { { 12, 3 }, { 24, 8 }, { 36, 21 }, { 48, 34 }, { 60, 45 } }));
            break;
        case SPELL_BOOSTED_ATTACK_POWER:
            setValue(0, CampTierValue(level, { { 12, 12 }, { 22, 20 }, { 32, 32 }, { 42, 49 }, { 52, 67 } }));
            break;
        case SPELL_BOOSTED_MANA_REGEN:
            setValue(0, CampTierValue(level, { { 24, 10 }, { 34, 15 }, { 44, 20 }, { 54, 24 } }));
            break;
        case SPELL_EXTRA_STRENGTH:
            setValue(0, CampTierValue(level, { { 24, 6 }, { 38, 11 }, { 52, 20 } }));
            break;
        case SPELL_BOOSTED_INTELLECT:
            setValue(0, CampTierValue(level, { { 14, 2 }, { 28, 6 }, { 42, 12 }, { 56, 18 } }));
            break;
        case SPELL_BOOSTED_SPIRIT:
            setValue(0, CampTierValue(level, { { 40, 14 }, { 50, 19 }, { 60, 27 } }));
            break;
        case SPELL_BOOSTED_STATS_LUTE:
        {
            setValue(0, CampTierValue(level, { { 10, 28 }, { 20, 71 }, { 30, 114 }, { 40, 163 }, { 50, 211 }, { 60, 260 } }));
            setValue(1, CampTierValue(level, { { 10, 0 }, { 20, 2 }, { 30, 4 }, { 40, 7 }, { 50, 9 }, { 60, 12 } }));
            int32 resistance = CampTierValue(level, { { 30, 0 }, { 40, 6 }, { 50, 12 }, { 60, 16 } });
            for (uint8 i = 2; i <= 7; ++i)
                setValue(i, resistance);
            break;
        }
        default:    // Boosted Rest, Critical Chance and Stats (%) don't scale
            break;
    }
    target->CastSpell(target, buff, args);
}

// The Great Outdoors asks to rest at the adventurer's camp for Boosted Rest. That camp's tent is part of the map, so no Camp Tent
// object stands there: the server spawns of it floated over the map's tent and were removed (2026_11_05_75, 2026_11_07_80), and
// from then on the camp gave only the 60 s rest, never Boosted Rest (Discord, ErikaST and Joy 2026-11-08: Goldshire and Brill
// since 0.1.32.1; a player's own camp with a tent still worked). A fixed Basic Campfire spawn within reach counts as that camp.
static bool IsAtAdventurerCamp(Unit* unit)
{
    std::list<GameObject*> fires;
    unit->GetGameObjectListWithEntryInGrid(fires, GO_BASIC_CAMPFIRE, CAMPFIRE_RANGE);
    for (GameObject* fire : fires)
        if (fire->GetSpawnId())
            return true;
    return false;
}

// the campfire (spell focus 4) the player is resting at, nullptr if none is close enough. Searched as a spell's focus requirement is
// (WorldSession::UpdateCampfireRest does the same): the nearest spell focus of any kind missed the fire when a forge or anvil stood
// closer, and the minute of rest then gave no buffs (Discord, ikero3078 2026-11-11, Kharanos).
// The Camp Chair is the camp's own seat. Its placement spell needs the caster within the fire's focus radius and puts the chair a
// yard in front of them (1307229: dest caster front, range 1), so a chair set at the edge of the camp stands just outside that
// radius, and whoever sat in it never got the rest (Discord, 6_1_8_8_1 "Bugs 3" 3, 2026-11-16: "the chair is too far away from
// the campfire"). A chair belongs to the fire it stands near as any camp feature does (CAMP_FEATURE_RANGE, the same reach the
// placement limit counts features with), so sitting in it rests at that fire.
static constexpr uint32 GO_CAMP_CHAIR = 612275;
static constexpr float CHAIR_SEAT_RANGE = 2.0f;     // a seated player stands on the chair's slot

struct CampfireOfFeatureCheck
{
    explicit CampfireOfFeatureCheck(WorldObject const* feature) : _feature(feature) { }

    bool operator()(GameObject* go) const
    {
        return go->GetGOInfo()->GetSpellFocusType() == SPELL_FOCUS_CAMPFIRE && go->isSpawned() && go->IsWithinDist(_feature, CAMP_FEATURE_RANGE);
    }

private:
    WorldObject const* _feature;
};

static GameObject* FindCampfireOfFeature(WorldObject* feature)
{
    GameObject* fire = nullptr;
    CampfireOfFeatureCheck check(feature);
    Trinity::GameObjectSearcher<CampfireOfFeatureCheck> searcher(feature, fire, check);
    Cell::VisitGridObjects(feature, searcher, CAMP_FEATURE_RANGE);
    return fire;
}

static bool IsSittingInChair(Unit const* unit)
{
    switch (unit->GetStandState())
    {
        case UNIT_STAND_STATE_SIT_CHAIR:
        case UNIT_STAND_STATE_SIT_LOW_CHAIR:
        case UNIT_STAND_STATE_SIT_MEDIUM_CHAIR:
        case UNIT_STAND_STATE_SIT_HIGH_CHAIR:
            return true;
        default:
            return false;
    }
}

static GameObject* FindCampfire(Unit* unit)
{
    GameObject* fire = nullptr;
    Trinity::GameObjectFocusCheck check(unit, SPELL_FOCUS_CAMPFIRE);
    Trinity::GameObjectSearcher<Trinity::GameObjectFocusCheck> searcher(unit, fire, check);
    Cell::VisitGridObjects(unit, searcher, CAMPFIRE_RANGE);
    if (!fire && IsSittingInChair(unit))
        if (GameObject* chair = unit->FindNearestGameObject(GO_CAMP_CHAIR, CHAIR_SEAT_RANGE))
            fire = FindCampfireOfFeature(chair);
    return fire;
}

class classic_spell_campfire_rest : public AuraScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_BOOSTED_REST });
    }

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;

        Unit* target = GetTarget();
        GameObject* fire = FindCampfire(target);
        if (!fire)
            return;

        std::set<uint32> buffs;
        for (CampFeature const& feature : CampFeatures)
        {
            bool nearby = feature.IsCreature ? target->FindNearestCreature(feature.Entry, CAMP_FEATURE_RANGE) != nullptr
                : target->FindNearestGameObject(feature.Entry, CAMP_FEATURE_RANGE) != nullptr;
            if (nearby && sSpellMgr->GetSpellInfo(feature.Buff, DIFFICULTY_NONE))
                buffs.insert(feature.Buff);
        }
        if (IsAtAdventurerCamp(target) && sSpellMgr->GetSpellInfo(SPELL_BOOSTED_REST, DIFFICULTY_NONE))
            buffs.insert(SPELL_BOOSTED_REST);
        for (uint32 buff : buffs)
            CastCampBuff(target, buff);
        // the Boosted buffs are hidden auras (Attributes 0x80); the visible buff is Camp Benefits, whose tooltip lists every one of them
        // the player has (official beta sniff: both in the same aura updates). Its other effects are area dummies, so add the aura only.
        // Its tooltip (client AuraDescription) has a line for each feature buff but none for the tent's Boosted Rest, which shows as its
        // own XP buff: a camp of only a tent and a fire gave a Camp Benefits listing nothing (Discord, 6_1_8_8_1 2026-11-20, Camp
        // Taurajo). So it comes only with at least one buff it lists.
        bool const hasListedBuff = std::ranges::any_of(buffs, [](uint32 buff) { return buff != SPELL_BOOSTED_REST; });
        if (hasListedBuff && sSpellMgr->GetSpellInfo(SPELL_CAMP_BENEFITS, DIFFICULTY_NONE))
            target->AddAura(SPELL_CAMP_BENEFITS, target);

        if (target->IsSitState())
            target->CastSpell(target, SPELL_CAMPFIRE_REST, true);

        // Boosted Rest lasts an hour (duration index 42). A player who already had it (sat at a camp before taking The Great
        // Outdoors, or an earlier try) only got it refreshed, and a refresh is no "gain aura": the objective never completed, the
        // rest just ran out and started again (Discord, Gohaun 2026-12-10, row 654). The client tree's second branch is the
        // hidden quest 99582 with the rest aura on, so it is completed here, after the next rest has started.
        if (buffs.contains(SPELL_BOOSTED_REST))
            if (Player* player = target->ToPlayer())
                player->UpdateCriteria(CriteriaType::CompleteQuest, QUEST_CAMP_TUTORIAL_BOOSTED);
    }

    // every rest that starts counts for "Sit near the campfire", also one started again by AfterRemove while the player sits on:
    // a player who took the quest while already resting got no credit until they stood up and sat down again
    void AfterApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (Player* player = GetTarget()->ToPlayer())
            player->UpdateCriteria(CriteriaType::CompleteQuest, QUEST_CAMP_TUTORIAL_SIT);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(classic_spell_campfire_rest::AfterApply, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(classic_spell_campfire_rest::AfterRemove, EFFECT_0, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

/*######
## classic_spell_camp_feature_placement (the camp feature spells, "Requires a Campfire nearby")
######*/

class classic_spell_camp_feature_placement : public SpellScript
{
    // a camp feature creature: alive and made by one of the placement spells (not a world NPC of the same entry)
    static bool IsCampFeatureCreature(Creature const* creature)
    {
        return creature->IsAlive() && FindCampPlacement(*creature->m_unitData->CreatedBySpell);
    }

    // the player's feature next to 'fire' that this one is placed over (a gameobject or a creature), nullptr if none
    WorldObject* FindReplaced(GameObject* fire) const
    {
        CampPlacement const* placement = FindCampPlacement(GetSpellInfo()->Id);
        if (!placement)
            return nullptr;

        for (uint32 entry : placement->Replaces)
            if (entry)
                if (GameObject* old = fire->FindNearestGameObject(entry, CAMP_FEATURE_RANGE))
                    if (old->GetSpellId())
                        return old;
        if (placement->ReplacesNpc)
            if (Creature* old = fire->FindNearestCreature(placement->ReplacesNpc, CAMP_FEATURE_RANGE))
                if (IsCampFeatureCreature(old))
                    return old;
        return nullptr;
    }

    // can the server make this creature: a template with a model it can load (Creature::InitEntry needs creature_model_info for it)
    static bool CanMakeCreature(uint32 entry)
    {
        CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(entry);
        if (!creature || !creature->GetFirstValidModel())
            return false;
        for (CreatureModel const& model : creature->Models)
            if (model.CreatureDisplayID && !sObjectMgr->GetCreatureModelInfo(model.CreatureDisplayID))
                return false;
        return true;
    }

    SpellCastResult CheckCast()
    {
        // A feature whose creature the server cannot make summons nothing: Repair Bot 254695 has no template (no capture of it so
        // far), the Seed Hybridizer's model 142196 is not in our data (dev 2026-12-10: "invalid model 142196 ... can't load"). It would
        // take the feature it is placed over away and leave nothing (and spend the cast), so it is refused until the data is there.
        for (SpellEffectInfo const& effect : GetSpellInfo()->GetEffects())
            if (effect.IsEffect(SPELL_EFFECT_SUMMON) && !CanMakeCreature(uint32(effect.MiscValue)))
                return SPELL_FAILED_ERROR;

        GameObject* fire = FindCampfire(GetCaster());
        if (!fire || !fire->GetSpellId())   // no fire: the spell's own focus check says so; world campfires have no limit
            return SPELL_CAST_OK;

        SpellInfo const* fireSpell = sSpellMgr->GetSpellInfo(fire->GetSpellId(), DIFFICULTY_NONE);
        if (!fireSpell || fireSpell->GetEffects().empty())
            return SPELL_CAST_OK;

        int32 limit = fireSpell->GetEffect(EFFECT_0).CalcValue();
        if (limit <= 0 || FindReplaced(fire))
            return SPELL_CAST_OK;

        std::list<GameObject*> objects;
        fire->GetGameObjectListWithEntryInGrid(objects, 0, CAMP_FEATURE_RANGE);
        int32 placed = 0;
        for (GameObject const* object : objects)
            if (object->isSpawned() && FindCampPlacement(object->GetSpellId()))
                ++placed;

        // The Reagent Bot, Repair Bot and Seed Hybridizer placement spells create a creature.
        std::list<Creature*> creatures;
        fire->GetCreatureListWithEntryInGrid(creatures, 0, CAMP_FEATURE_RANGE);
        for (Creature const* creature : creatures)
            if (IsCampFeatureCreature(creature))
                ++placed;

        return placed >= limit ? SPELL_FAILED_TOO_MANY_OF_ITEM : SPELL_CAST_OK;
    }

    void RemoveReplaced()
    {
        if (GameObject* fire = FindCampfire(GetCaster()))
            if (WorldObject* old = FindReplaced(fire))
            {
                if (GameObject* go = old->ToGameObject())
                    go->DespawnOrUnsummon();
                else if (Creature* creature = old->ToCreature())
                    creature->DespawnOrUnsummon();
            }
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_camp_feature_placement::CheckCast);
        AfterCast += SpellCastFn(classic_spell_camp_feature_placement::RemoveReplaced);
    }
};

/*######
## classic_spell_boosted_rest (1229451)
######*/

// Boosted Rest, the Camp Tent's benefit: "increase Rested experience to <effect value>% of a level. No effect if Rested experience
// already exceeds that value." (client spell text; effect 0 is a dummy with value 5)
class classic_spell_boosted_rest : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = Object::ToPlayer(GetHitUnit());
        if (!player)
            return;

        float wanted = float(*player->m_activePlayerData->NextLevelXP) * float(GetEffectValue()) / 100.0f;
        if (player->GetRestMgr().GetRestBonus(REST_TYPE_XP) < wanted)
            player->GetRestMgr().SetRestBonus(REST_TYPE_XP, wanted);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_boosted_rest::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

/*######
## classic_spell_plainsrunning (1259918)
######*/

// Classic 1.60 Tauren racial: "Gain 2% increased movement speed every 5 sec spent moving, up to a maximum of 60% increase. Taking
// damage or standing still will reduce this effect." (WoW Forever beta notes 2026-10-26: was 1% up to 30%, and no longer adds mounted
// speed; values in the hotfixes of 2026_10_27_05). The racial is a 1 s periodic dummy (effect 0, the percent per step) with the step
// seconds and the maximum percent in effects 1 and 2; the speed is the stacking aura Plainsrunning (1299038, +2% per stack), so the
// stack cap is the maximum divided by the step. How fast it decays is not in the spell data: here one stack per second standing still
// and five stacks when hit.
// Blizzard hotfix 2026-11-05: Plainsrunning no longer stacks, also not in a battleground's preparation, and carrying a flag cancels
// its stacks. Here: no stacks are gained while the battleground waits for its start, and a flag carrier (Warsong Gulch Warsong Flag
// 23333 / Silverwing Flag 23335) loses them all and gains none.
enum Plainsrunning
{
    SPELL_PLAINSRUNNING_SPEED       = 1299038,
    PLAINSRUNNING_STACKS_LOST_ON_HIT = 5,
    SPELL_WARSONG_FLAG              = 23333,
    SPELL_SILVERWING_FLAG           = 23335
};

class classic_spell_plainsrunning : public AuraScript
{
    bool Validate(SpellInfo const* spellInfo) override
    {
        return ValidateSpellInfo({ SPELL_PLAINSRUNNING_SPEED }) && ValidateSpellEffect({ { spellInfo->Id, EFFECT_2 } });
    }

    void RemoveStacks(Unit* target, int32 count)
    {
        Aura* speed = target->GetAura(SPELL_PLAINSRUNNING_SPEED);
        if (!speed)
            return;

        if (speed->GetStackAmount() <= count)
            speed->Remove();
        else
            speed->ModStackAmount(-count);
    }

    void HandlePeriodic(AuraEffect const* /*aurEff*/)
    {
        Unit* target = GetTarget();
        int32 secondsPerStack = std::max(1, int32(GetEffect(EFFECT_1)->GetAmount()));
        int32 maxStacks = std::max(1, int32(GetEffect(EFFECT_2)->GetAmount()) / std::max(1, int32(GetEffect(EFFECT_0)->GetAmount())));

        uint64 health = target->GetHealth();
        bool hit = health < _lastHealth;
        _lastHealth = health;

        if (target->HasAura(SPELL_WARSONG_FLAG) || target->HasAura(SPELL_SILVERWING_FLAG))
        {
            _movingSeconds = 0;
            target->RemoveAurasDueToSpell(SPELL_PLAINSRUNNING_SPEED);
            return;
        }

        if (Player* player = target->ToPlayer())
        {
            if (Battleground* bg = player->GetBattleground(); bg && bg->GetStatus() == STATUS_WAIT_JOIN)
            {
                _movingSeconds = 0;
                return;
            }
        }

        if (hit)
        {
            _movingSeconds = 0;
            RemoveStacks(target, PLAINSRUNNING_STACKS_LOST_ON_HIT);
            return;
        }

        if (!target->isMoving())
        {
            _movingSeconds = 0;
            RemoveStacks(target, 1);
            return;
        }

        if (++_movingSeconds < uint32(secondsPerStack))
            return;

        _movingSeconds = 0;
        if (Aura* speed = target->GetAura(SPELL_PLAINSRUNNING_SPEED))
        {
            if (speed->GetStackAmount() < maxStacks)
                speed->ModStackAmount(1);
            else
                speed->RefreshDuration();
        }
        else
            // Put on without a cast, as live does: live captures (1-11 Dec) show the speed aura only in aura updates, never in a
            // spell go, while ours sent a cast each time a tauren started moving (~30 an hour per tauren bot in Orgrimmar).
            target->AddAura(SPELL_PLAINSRUNNING_SPEED, target);
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(classic_spell_plainsrunning::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_DUMMY);
    }

    uint32 _movingSeconds = 0;
    uint64 _lastHealth = 0;
};

/*######
## classic_at_energizing_vortex (area trigger of Energizing Winds 1299003, create properties 43253)
######*/

// Classic 1.60 (WoW Forever): touching an Energizing Vortex gives Blessing of Zephras (run speed +40% for 5 min). The player casts
// it on himself: an area trigger action would cast it as the vortex, and TC removes such auras when the unit leaves the (moving)
// trigger, a second later.
enum EnergizingVortex
{
    SPELL_BLESSING_OF_ZEPHRAS = 1258510
};

struct classic_at_energizing_vortex : AreaTriggerAI
{
    explicit classic_at_energizing_vortex(AreaTrigger* areaTrigger) : AreaTriggerAI(areaTrigger) { }

    void OnUnitEnter(Unit* unit) override
    {
        if (Player* player = unit->ToPlayer())
            if (!player->IsInCombat())
                player->CastSpell(player, SPELL_BLESSING_OF_ZEPHRAS, true);
    }
};

/*######
## classic_at_rohashi_wind (static area trigger at the edge of the Rohashi Spires platform)
######*/

// Classic 1.60 (WoW Forever), quest Confront Lorthuna (92646, official beta sniff 70205): stepping into the wind at the edge of the
// platform the Portal To Rohashi Spires leads to launches the player over to Lorthuna (1256704: jump to 3013.0 118.4 1164.6).
enum RohashiWind
{
    SPELL_ROHASHI_WIND_LAUNCH = 1256704
};

struct classic_at_rohashi_wind : AreaTriggerAI
{
    explicit classic_at_rohashi_wind(AreaTrigger* areaTrigger) : AreaTriggerAI(areaTrigger) { }

    void OnUnitEnter(Unit* unit) override
    {
        if (Player* player = unit->ToPlayer())
            player->CastSpell(player, SPELL_ROHASHI_WIND_LAUNCH, true);
    }
};

/*######
## classic_at_secluded_house (static area trigger at the turncoat's house in Shen'dar Highlands)
######*/

// Classic 1.60 (WoW Forever), quest The Turncoat (92643, official beta sniff 70205): reaching the secluded house gives "Find the
// secluded house in Shen'dar Highlands" (255013).
enum SecludedHouse
{
    QUEST_THE_TURNCOAT          = 92643,
    NPC_SECLUDED_HOUSE_CREDIT   = 255013
};

struct classic_at_secluded_house : AreaTriggerAI
{
    explicit classic_at_secluded_house(AreaTrigger* areaTrigger) : AreaTriggerAI(areaTrigger) { }

    void OnUnitEnter(Unit* unit) override
    {
        if (Player* player = unit->ToPlayer())
            if (player->GetQuestStatus(QUEST_THE_TURNCOAT) == QUEST_STATUS_INCOMPLETE)
                player->KilledMonsterCredit(NPC_SECLUDED_HOUSE_CREDIT);
    }
};

/*######
## classic_event_skycutter_arrival (taxi path arrival events of the Skycutters)
######*/

// Classic 1.60 (WoW Forever): when a Skycutter docks, the dockmaster there announces it (official beta sniff, build 70170). The
// events are the ArrivalEventIDs of the dock nodes in TaxiPathNode.db2; the Mulgore Skycutter's docks (105969 Zephras Isle,
// 105967 Mulgore) were not heard in the sniffs yet.
struct SkycutterAnnouncement
{
    uint32 EventId;
    uint32 Creature;
    char const* Text;
};

static constexpr SkycutterAnnouncement SkycutterAnnouncements[] =
{
    { 105988, 275269, "The skycutter bound for Dalaran City has just arrived. All aboard for Dalaran City!" },             // Zephras Isle dock, High Order Dockmaster
    { 103315, 256306, "The skycutter to Zephras Isle has just arrived. Please watch your step when boarding the vessel." }, // Dalaran (Lordamere Lake) dock, Arcanist Laurain
};

class classic_event_skycutter_arrival : public EventScript
{
public:
    classic_event_skycutter_arrival() : EventScript("classic_event_skycutter_arrival") { }

    void OnTrigger(WorldObject* object, WorldObject* invoker, uint32 eventId) override
    {
        WorldObject* transport = object ? object : invoker;
        if (!transport)
            return;

        for (SkycutterAnnouncement const& announcement : SkycutterAnnouncements)
            if (announcement.EventId == eventId)
                if (Creature* dockmaster = transport->FindNearestCreature(announcement.Creature, 100.0f))
                    dockmaster->Say(announcement.Text, LANG_UNIVERSAL);
    }
};

void AddSC_classic_go_scripts()
{
    new classic_event_skycutter_arrival();
    RegisterSpellScript(classic_spell_plainsrunning);
    RegisterAreaTriggerAI(classic_at_energizing_vortex);
    RegisterAreaTriggerAI(classic_at_rohashi_wind);
    RegisterAreaTriggerAI(classic_at_secluded_house);
    RegisterGameObjectAI(classic_go_field_repair_bot_74A);
    RegisterSpellScript(classic_spell_campfire_rest);
    RegisterSpellScript(classic_spell_boosted_rest);
    RegisterSpellScript(classic_spell_camp_feature_placement);
}
