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


// `.lazy [dps|tank|heal]`: one press casts the next spell of the player's rotation on the target. The LazyKey add-on runs this line as a
// secure macro, so it works in combat. The warlock has its own rotation (LazyLockRules.h), every other class the one in LazyKeyRules.h;
// the role word overrides the role of the player's spec for that press.

#include "Chat.h"
#include "ChatCommand.h"
#include "Config.h"
#include "LazyKeyPress.h"
#include "Player.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "Util.h"
#include "WorldSession.h"

using namespace Trinity::ChatCommands;

namespace
{
    // LazyKey.Enable, read when the config loads (also on `.reload config`), so a realm without the key warns once, not per press.
    bool s_enabled = false;
}

class lazy_key_worldscript : public WorldScript
{
public:
    lazy_key_worldscript() : WorldScript("lazy_key_worldscript") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        s_enabled = sConfigMgr->GetBoolDefault("LazyKey.Enable", false);
    }
};

class lazy_key_commandscript : public CommandScript
{
public:
    lazy_key_commandscript() : CommandScript("lazy_key_commandscript") { }

    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable commandTable =
        {
            { "lazy", HandleLazyCommand, rbac::RBAC_PERM_COMMAND_LAZY, Console::No },
        };
        return commandTable;
    }

    static bool HandleLazyCommand(ChatHandler* handler, Optional<std::string> role)
    {
        if (!s_enabled)
        {
            handler->SendSysMessage("The lazy key is turned off on this realm.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        std::string word = role ? *role : std::string();
        strToLower(word);
        if (!word.empty() && word != "dps" && word != "damage" && word != "tank" && word != "heal" && word != "healer")
        {
            handler->SendSysMessage("Usage: .lazy [dps|tank|heal]");
            handler->SetSentErrorMessage(true);
            return false;
        }

        Player* player = handler->GetSession()->GetPlayer();
        std::string const message = player->GetClass() == CLASS_WARLOCK ? LazyKeyModule::LazyLockPress(player)
                                                                        : LazyKeyModule::LazyKeyPress(player, word);
        if (!message.empty())
            handler->SendSysMessage(message);
        return true;
    }
};

void AddSC_lazy_key()
{
    new lazy_key_worldscript();
    new lazy_key_commandscript();
}
