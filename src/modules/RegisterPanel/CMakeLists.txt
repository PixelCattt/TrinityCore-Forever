# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.
#
# This program is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY, to the extent permitted by law; without even the
# implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

# Register Panel: a small web page served by the worldserver itself, where players create their own
# (non GM) account. Off by default: build with -DBUILD_REGISTER_PANEL=1, then set RegisterPanel.Enable = 1.

option(BUILD_REGISTER_PANEL "Build the Register Panel module (self-service account creation web page)" 0)
if(NOT BUILD_REGISTER_PANEL)
  return()
endif()

# The web files (web/*) are compiled into the worldserver as byte arrays, so the page needs no files next to it.
# RegisterPanel.WebRoot can still point at a folder with edited copies.
set(REGISTER_PANEL_WEB_FILES
  ${CMAKE_CURRENT_SOURCE_DIR}/web/index.html
  ${CMAKE_CURRENT_SOURCE_DIR}/web/panel.css
  ${CMAKE_CURRENT_SOURCE_DIR}/web/panel.js
  ${CMAKE_CURRENT_SOURCE_DIR}/web/i18n.js
  ${CMAKE_CURRENT_SOURCE_DIR}/web/favicon.svg
  ${CMAKE_CURRENT_SOURCE_DIR}/web/join.cmd)

set(REGISTER_PANEL_WEB_HEADER ${CMAKE_CURRENT_BINARY_DIR}/generated/RegisterPanelWebFiles.h)

add_custom_command(
  OUTPUT ${REGISTER_PANEL_WEB_HEADER}
  COMMAND ${CMAKE_COMMAND} "-DOUT=${REGISTER_PANEL_WEB_HEADER}" "-DFILES=${REGISTER_PANEL_WEB_FILES}"
          -P ${CMAKE_CURRENT_SOURCE_DIR}/cmake/EmbedWebFiles.cmake
  DEPENDS ${REGISTER_PANEL_WEB_FILES} ${CMAKE_CURRENT_SOURCE_DIR}/cmake/EmbedWebFiles.cmake
  COMMENT "Embedding the Register Panel web files"
  VERBATIM)

add_library(register-panel STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/RegisterPanelRules.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/RegisterPanelRules.h
  ${CMAKE_CURRENT_SOURCE_DIR}/RegisterPanelScripts.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/RegisterPanelService.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/RegisterPanelService.h
  ${REGISTER_PANEL_WEB_HEADER})

target_include_directories(register-panel
  PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}
  PRIVATE
    ${CMAKE_CURRENT_BINARY_DIR}/generated)

target_link_libraries(register-panel
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(register-panel
  PROPERTIES
    FOLDER "modules")

trinity_add_module(register-panel AddSC_register_panel
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/register_panel.conf.dist
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/register_panel_discord.conf.dist)
