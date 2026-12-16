# LazyKey: a one-button rotation for players. `.lazy [dps|tank|heal]` casts the next spell of the player's class and role on the target;
# the LazyKey add-on (Addon/LazyKey) binds it to a key. See README.md.

# Off by default. Playerbot V2's `.playerbot lazy` runs this module's rotation, so a build with that module turns this one on too.
if(BUILD_PLAYERBOT_V2)
  set(LAZY_KEY_DEFAULT 1)
else()
  set(LAZY_KEY_DEFAULT 0)
endif()
option(BUILD_LAZY_KEY "Build the LazyKey module (one-button rotation, .lazy)" ${LAZY_KEY_DEFAULT})
if(NOT BUILD_LAZY_KEY)
  return()
endif()

add_library(lazy-key STATIC)
CollectAndAddSourceFiles(lazy-key ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/Addon
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(lazy-key
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(lazy-key
  PROPERTIES
    FOLDER "server")

trinity_add_module(lazy-key AddSC_lazy_key
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/lazy_key.conf.dist)
