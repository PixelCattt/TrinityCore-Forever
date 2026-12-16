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


// One press of the lazy key: `.lazy [dps|tank|heal]` casts the next spell of the player's rotation on the target.
#pragma once

#include <string>

class Player;

namespace LazyKeyModule
{
// Every class but the warlock (LazyKeyPress.cpp, the rules in LazyKeyRules.h). `role` is "dps", "tank" or "heal" to override the role of
// the player's spec, empty for the spec's. Returns the text to show the player when the press failed in a way worth telling (empty when
// it cast, or when nothing was ready and the next press will try again).
std::string LazyKeyPress(Player* player, std::string const& role);

// The warlock (LazyLockPress.cpp, the rules in LazyLockRules.h). Same return value.
std::string LazyLockPress(Player* player);
}
