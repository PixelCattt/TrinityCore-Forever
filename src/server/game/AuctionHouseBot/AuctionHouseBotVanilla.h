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

#ifndef AUCTION_HOUSE_BOT_VANILLA_H
#define AUCTION_HOUSE_BOT_VANILLA_H

#include "Define.h"
#include <unordered_map>

struct ItemTemplate;

// Optional vanilla-era item filter for the AuctionHouseBot seller (AuctionHouseBot.Vanilla.*).
namespace AuctionBotVanilla
{
    // Reads AuctionHouseBot.Vanilla.* (called from the seller's Initialize).
    void LoadConfig();

    // True when the filter is switched on (AuctionHouseBot.Vanilla.Only = 1).
    bool Enabled();

    // False for anything that is not level-60 vanilla content (while AuctionHouseBot.Vanilla.Only = 1), and, with
    // AuctionHouseBot.Vanilla.MarketPrices.Only = 1, for anything without a market price.
    bool IsAllowed(ItemTemplate const* proto);

    // AuctionHouseBot.Vanilla.MarketPrices = 1 and the item has a row in auctionhousebot_market_price: that per-unit price in
    // copper (x MarketPrices.Scale), never below what a vendor pays for the item. 0 otherwise.
    uint64 MarketUnitPrice(ItemTemplate const* proto);

    // Replaces the loaded market prices (item id -> copper per unit) and switches them on, without the database
    // (unit tests). An empty map switches them off.
    void SetMarketPrices(std::unordered_map<uint32, uint64> prices, float scale = 1.0f);

    // AuctionHouseBot.Vanilla.MarketPrices.Only without the configuration (unit tests).
    void SetMarketPricesOnly(bool only);

    // Per-unit market value in copper: MarketUnitPrice when the item has one; otherwise, with
    // AuctionHouseBot.Vanilla.ValueCurve = 1, from item level, quality and class, never below the vendor price.
    // 0 when neither applies (callers keep the vendor price).
    uint64 UnitValue(ItemTemplate const* proto);

    // AuctionHouseBot.Vanilla.LiveLadder = 1: listings are priced and timed the way live players list, not all within 4% of one
    // price for a random 1-72 hours.
    bool LiveLadder();
    void SetLiveLadder(bool on);   // unit tests

    // The factor over the market price of one listing, drawn from the spread of live listings (`u` in [0, 1)). Stackable goods:
    // half at the market price, 8 in 10 at most 1.3x, a tail to 3x. Gear and other single items: 3 in 10 at the market price,
    // the middle one 1.24x, 9 in 10 at most 4.8x (suffixes and hopeful sellers), a tail to 6x.
    float LadderFactor(bool stackable, float u);

    // A listing's hours, as live players post them: 2 h / 8 h / 24 h in the shares 5 / 69 / 26 (`u` in [0, 1)).
    uint32 LiveDurationHours(float u);
}

#endif
