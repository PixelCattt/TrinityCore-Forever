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

#include "tc_catch2.h"

#include "ObjectMgr.h"

namespace {
std::string Surname(std::string s)
{
    normalizeSurname(s);
    return s;
}

std::string Name(std::string s)
{
    return normalizePlayerName(s) ? s : "<invalid>";
}
}

// "Bobob BEar" was created on the kind realm (2026-12-15): the surname was saved as typed
TEST_CASE("A surname is title case whatever was typed", "[ClassicSurnameCase]")
{
    CHECK(Surname("BEar") == "Bear");
    CHECK(Surname("THunderfury") == "Thunderfury");
    CHECK(Surname("pee") == "Pee");
    CHECK(Surname("MCDONALD") == "Mcdonald");
    CHECK(Surname("Thunderfury") == "Thunderfury");
    CHECK(Surname("x") == "X");
}

TEST_CASE("A surname is trimmed, and blanks alone are no surname", "[ClassicSurnameCase]")
{
    CHECK(Surname("  bEAR ") == "Bear");
    CHECK(Surname("").empty());
    CHECK(Surname("   ").empty());
}

TEST_CASE("Surname casing covers letters beyond ASCII", "[ClassicSurnameCase]")
{
    CHECK(Surname("\xC3\x89LAN") == "\xC3\x89lan");          // ÉLAN -> Élan
    CHECK(Surname("\xC3\xA9lan") == "\xC3\x89lan");          // élan -> Élan
}

// Names were already normalized this way; the surname rule must agree with it
TEST_CASE("A name gets the same casing as a surname", "[ClassicSurnameCase]")
{
    CHECK(Name("BObob") == "Bobob");
    CHECK(Name("thor") == "Thor");
    CHECK(Name("BEar") == Surname("BEar"));
}
