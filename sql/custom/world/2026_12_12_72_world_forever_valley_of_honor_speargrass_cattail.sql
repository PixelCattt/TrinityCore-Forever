-- Quest 97242 (Yelmak's mixing quest, Valley of Honor, Orgrimmar): the Speargrass 661092 / Cattail 661093 nodes come from the live
-- capture (guids 21202680..21202706 and 43000067). The restore import of 2026_11_02_29 added four more copies with guessed
-- heights next to them, one of them (9518325) hanging 3.5 yards above the bank. Live has no spawns there, so those four go.
DELETE FROM `gameobject` WHERE `guid` IN (9518304,9518307,9518322,9518325) AND `id` IN (661092,661093);
DELETE FROM `pool_members` WHERE `type`=1 AND `spawnId` IN (9518304,9518307,9518322,9518325);
DELETE FROM `game_event_gameobject` WHERE `guid` IN (9518304,9518307,9518322,9518325);
