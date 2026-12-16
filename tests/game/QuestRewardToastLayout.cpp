#include "tc_catch2.h"
#include "ItemPacketsCommon.h"
#include "MiscPackets.h"
#include "Player.h"
#include "Util.h"
#include "WorldPacket.h"

// SMSG_DISPLAY_TOAST for a quest reward item as live sends it (sniffs of 1.60.1.71139 .. 71346, 2026-12-01..12: 69 NewItem toasts with
// method QuestComplete next to the money ones). Our writer must give back the same bytes, with and without the item's bonus block.
namespace
{
std::vector<uint8> Bytes(WorldPacket const& data)
{
    return std::vector<uint8>(data.data(), data.data() + data.size());
}

void FillQuestRewardToast(WorldPackets::Misc::DisplayToast& toast, uint64 quantity, uint32 questId, uint32 itemId)
{
    toast.Quantity = quantity;
    toast.DisplayToastMethod = DisplayToastMethod::QuestComplete;
    toast.QuestID = questId;
    toast.Type = DisplayToastType::NewItem;
    toast.Item.ItemID = itemId;
    toast.LootSpec = 1485;
    toast.Gender = GENDER_FEMALE;
}
}

TEST_CASE("Quest reward toast, item without bonus block, byte for byte like live", "[QuestRewardToastLayout]")
{
    // 5 x item 3728 for quest 564
    WorldPackets::Misc::DisplayToast toast;
    FillQuestRewardToast(toast, 5, 564, 3728);
    CHECK(Bytes(*toast.Write()) == HexStrToByteVector("0500000000000000100000003402000000900e00000000cd05000001"));
}

TEST_CASE("Quest reward toast, item with a bonus block, byte for byte like live", "[QuestRewardToastLayout]")
{
    // 1 x item 3758 for quest 505, item bonus context 11 and no bonus lists
    WorldPackets::Misc::DisplayToast toast;
    FillQuestRewardToast(toast, 1, 505, 3758);
    toast.Item.ItemBonus.emplace();
    toast.Item.ItemBonus->Context = ItemContext(11);
    CHECK(Bytes(*toast.Write()) == HexStrToByteVector("010000000000000010000000f901000000ae0e000000800b00000000cd05000001"));
}
