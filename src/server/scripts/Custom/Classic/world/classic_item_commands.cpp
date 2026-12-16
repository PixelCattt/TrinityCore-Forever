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

// GM tool: ".item enchant <slot> <enchant>" puts a permanent enchant on an equipped item of the selected player (or yourself),
// without learning the recipe or having a scroll. <slot> is an equipment slot name (head, chest, mainhand, ...) or number 0-18;
// <enchant> is a SpellItemEnchantment ID, a shift-clicked enchanting recipe link, or 0 to remove the permanent enchant.
// It does what Spell::EffectEnchantItemPerm does once the spell has hit, minus the craft skill-up.

#include "Chat.h"
#include "ChatCommand.h"
#include "DB2Stores.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Player.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include "StringConvert.h"
#include "Util.h"
#include <array>

using namespace Trinity::ChatCommands;

namespace
{
struct EquipSlotName
{
    std::string_view Name;
    uint8 Slot;
};

constexpr std::array<EquipSlotName, 23> EquipSlotNames =
{{
    { "head",      EQUIPMENT_SLOT_HEAD },
    { "neck",      EQUIPMENT_SLOT_NECK },
    { "shoulders", EQUIPMENT_SLOT_SHOULDERS },
    { "shoulder",  EQUIPMENT_SLOT_SHOULDERS },
    { "shirt",     EQUIPMENT_SLOT_BODY },
    { "chest",     EQUIPMENT_SLOT_CHEST },
    { "waist",     EQUIPMENT_SLOT_WAIST },
    { "legs",      EQUIPMENT_SLOT_LEGS },
    { "feet",      EQUIPMENT_SLOT_FEET },
    { "wrists",    EQUIPMENT_SLOT_WRISTS },
    { "wrist",     EQUIPMENT_SLOT_WRISTS },
    { "hands",     EQUIPMENT_SLOT_HANDS },
    { "finger1",   EQUIPMENT_SLOT_FINGER1 },
    { "finger2",   EQUIPMENT_SLOT_FINGER2 },
    { "trinket1",  EQUIPMENT_SLOT_TRINKET1 },
    { "trinket2",  EQUIPMENT_SLOT_TRINKET2 },
    { "back",      EQUIPMENT_SLOT_BACK },
    { "cloak",     EQUIPMENT_SLOT_BACK },
    { "mainhand",  EQUIPMENT_SLOT_MAINHAND },
    { "offhand",   EQUIPMENT_SLOT_OFFHAND },
    { "ranged",    EQUIPMENT_SLOT_RANGED },
    { "tabard",    EQUIPMENT_SLOT_TABARD },
    { "body",      EQUIPMENT_SLOT_BODY },
}};

Optional<uint8> ParseEquipSlot(std::string_view arg)
{
    if (Optional<uint8> slot = Trinity::StringTo<uint8>(arg))
    {
        if (*slot < EQUIPMENT_SLOT_END)
            return slot;
        return std::nullopt;
    }

    for (EquipSlotName const& entry : EquipSlotNames)
        if (StringEqualI(entry.Name, arg))
            return entry.Slot;

    return std::nullopt;
}

// the enchant an enchanting recipe puts on its target item, 0 if the spell enchants nothing permanently
uint32 GetPermanentEnchantOf(SpellInfo const* spellInfo)
{
    for (SpellEffectInfo const& effect : spellInfo->GetEffects())
        if (effect.IsEffect(SPELL_EFFECT_ENCHANT_ITEM) && effect.MiscValue > 0)
            return uint32(effect.MiscValue);
    return 0;
}
}

class classic_item_commandscript : public CommandScript
{
public:
    classic_item_commandscript() : CommandScript("classic_item_commandscript") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable itemCommandTable =
        {
            { "enchant", HandleItemEnchantCommand, rbac::RBAC_PERM_COMMAND_ADDITEM, Console::No },
        };
        static ChatCommandTable commandTable =
        {
            { "item", itemCommandTable },
        };
        return commandTable;
    }

    static bool HandleItemEnchantCommand(ChatHandler* handler, std::string_view slotArg, Variant<Hyperlink<enchant>, uint32> enchantArg)
    {
        Optional<uint8> slot = ParseEquipSlot(slotArg);
        if (!slot)
        {
            handler->PSendSysMessage("Unknown equipment slot '%s'. Use 0-18 or head, neck, shoulders, shirt, chest, waist, legs, feet, "
                "wrists, hands, finger1, finger2, trinket1, trinket2, back, mainhand, offhand, ranged, tabard.",
                std::string(slotArg));
            handler->SetSentErrorMessage(true);
            return false;
        }

        uint32 enchantId = 0;
        if (enchantArg.holds_alternative<uint32>())
            enchantId = enchantArg.get<uint32>();
        else
        {
            SpellInfo const* spellInfo = enchantArg.get<Hyperlink<enchant>>();
            enchantId = GetPermanentEnchantOf(spellInfo);
            if (!enchantId)
            {
                handler->PSendSysMessage("Spell %u does not put a permanent enchant on an item.", spellInfo->Id);
                handler->SetSentErrorMessage(true);
                return false;
            }
        }

        SpellItemEnchantmentEntry const* enchantEntry = nullptr;
        if (enchantId)
        {
            enchantEntry = sSpellItemEnchantmentStore.LookupEntry(enchantId);
            if (!enchantEntry)
            {
                handler->PSendSysMessage("No SpellItemEnchantment with ID %u.", enchantId);
                handler->SetSentErrorMessage(true);
                return false;
            }
        }

        Player* target = handler->getSelectedPlayerOrSelf();
        if (!target)
        {
            handler->SendSysMessage(LANG_NO_CHAR_SELECTED);
            handler->SetSentErrorMessage(true);
            return false;
        }

        Item* item = target->GetItemByPos(INVENTORY_SLOT_BAG_0, *slot);
        if (!item)
        {
            handler->PSendSysMessage("%s has nothing equipped in slot %u.", target->GetName().c_str(), uint32(*slot));
            handler->SetSentErrorMessage(true);
            return false;
        }

        // as Spell::EffectEnchantItemPerm: take the old enchant's bonuses off, set the new one, put its bonuses on
        target->ApplyEnchantment(item, PERM_ENCHANTMENT_SLOT, false);
        if (enchantId)
            item->SetEnchantment(PERM_ENCHANTMENT_SLOT, enchantId, 0, 0, handler->GetPlayer()->GetGUID());
        else
            item->ClearEnchantment(PERM_ENCHANTMENT_SLOT);
        target->ApplyEnchantment(item, PERM_ENCHANTMENT_SLOT, true);
        target->RemoveTradeableItem(item);
        item->ClearSoulboundTradeable(target);

        char const* itemName = item->GetTemplate()->GetDefaultLocaleName();
        if (enchantEntry)
            handler->PSendSysMessage("Enchanted %s's %s with %s (%u).", target->GetName().c_str(), itemName,
                enchantEntry->Name[handler->GetSessionDbcLocale()], enchantId);
        else
            handler->PSendSysMessage("Removed the permanent enchant from %s's %s.", target->GetName().c_str(), itemName);
        return true;
    }
};

void AddSC_classic_item_commands()
{
    new classic_item_commandscript();
}
