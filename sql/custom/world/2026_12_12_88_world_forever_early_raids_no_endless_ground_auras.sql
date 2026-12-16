-- Hyjal Summit early raids: take out two casts from r14/r15 that would never wear off. Hurricane (1289130, Council of Thorns)
-- and Fel Fire (1313148, Time-Lost Battalion) have no duration in the client data (endless) and, unlike the other endless
-- raid auras (Lunar/Umbral Mark, Reeking Miasma, Power Overwhelming), no "ends with the encounter" flag. DBM calls both
-- ground effects to step out of: on live they come from areas on the floor we do not have, not from a cast on a player.
-- Cast straight on a player they stayed until death. Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387013 AND `id` = 20 AND `action_param1` = 1289130;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 263564 AND `id` = 24 AND `action_param1` = 1313148;
