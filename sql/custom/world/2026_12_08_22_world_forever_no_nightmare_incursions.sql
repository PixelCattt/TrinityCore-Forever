-- The Nightmare Incursions are not on WoW Forever (Discord: dardo7 12-07 "not on official Forever", theolz 12-08 Wyrmkin at Yorgen
-- Farmstead in Duskwood "shouldn't show up in Forever"). Evidence (incursions-data-1208/FINDINGS.md): Wowhead Forever marks every
-- mission quest checked "no longer available within the game" (81731 and 81742 among ours), its Field Captain pages start no mission
-- quests, and no live player data has a sighting of any incursion mob, boss or rescue target. In Season of Discovery these stood in
-- the Emerald Dream phase only, never in the normal world; ours were plain open-world spawns read from Wowhead map spots.
-- Removed: every spawn of the 34 incursion-only creatures (mission mobs, bosses, rescue targets; templates stay) and the 17 mission
-- quests from their givers and enders (quest rows stay). Not touched: the Field Captains (Wowhead Forever still lists the daily 82068
-- on Korlian and Arunnel), Maseara Autumnmoon 221269 (Forever quests 98417/98418). Safe to run again.
DELETE `a` FROM `creature_addon` `a` JOIN `creature` `c` ON `c`.`guid` = `a`.`guid` WHERE `c`.`id` IN (221172,221174,221175,221200,221204,221206,221207,221210,221215,221216,221259,221260,221261,221262,221265,221266,221267,221270,221325,221326,221328,221330,221331,221334,221335,221336,221337,221370,221371,221375,221377,221391,221393,221395);
DELETE `g` FROM `spawn_group` `g` JOIN `creature` `c` ON `c`.`guid` = `g`.`spawnId` AND `g`.`spawnType` = 0 WHERE `c`.`id` IN (221172,221174,221175,221200,221204,221206,221207,221210,221215,221216,221259,221260,221261,221262,221265,221266,221267,221270,221325,221326,221328,221330,221331,221334,221335,221336,221337,221370,221371,221375,221377,221391,221393,221395);
DELETE `p` FROM `pool_members` `p` JOIN `creature` `c` ON `c`.`guid` = `p`.`spawnId` AND `p`.`type` = 0 WHERE `c`.`id` IN (221172,221174,221175,221200,221204,221206,221207,221210,221215,221216,221259,221260,221261,221262,221265,221266,221267,221270,221325,221326,221328,221330,221331,221334,221335,221336,221337,221370,221371,221375,221377,221391,221393,221395);
DELETE FROM `creature` WHERE `id` IN (221172,221174,221175,221200,221204,221206,221207,221210,221215,221216,221259,221260,221261,221262,221265,221266,221267,221270,221325,221326,221328,221330,221331,221334,221335,221336,221337,221370,221371,221375,221377,221391,221393,221395);
DELETE FROM `creature_queststarter` WHERE `quest` IN (81731,81732,81742,81743,81744,81745,81746,81747,81786,81787,81788,81837,81838,81839,81855,81856,81868);
DELETE FROM `creature_questender` WHERE `quest` IN (81731,81732,81742,81743,81744,81745,81746,81747,81786,81787,81788,81837,81838,81839,81855,81856,81868);
