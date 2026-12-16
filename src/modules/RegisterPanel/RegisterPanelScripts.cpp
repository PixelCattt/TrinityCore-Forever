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

#include "RegisterPanelService.h"
#include "ScriptMgr.h"

class register_panel_world : public WorldScript
{
public:
    register_panel_world() : WorldScript("register_panel_world") { }

    void OnConfigLoad(bool reload) override
    {
        sRegisterPanel.LoadSettings(reload);
    }

    // after the world is loaded and the game network is up: players never see a page for a server that is not there
    void OnStartup() override
    {
        sRegisterPanel.Start();
    }

    void OnUpdate(uint32 diff) override
    {
        sRegisterPanel.OnWorldTick(diff);
    }

    void OnShutdown() override
    {
        sRegisterPanel.Stop();
    }
};

void AddSC_register_panel()
{
    new register_panel_world();
}
