-- Grimtotem Spying (5064, Thousand Needles): each Document Chest holds ONE of the three Secret Notes, as on live.
-- Ours: all three spawns were Document Chest 176344 with the VMaNGOS loot 2774, which holds Secret Note #1, #2 and #3 (and an
-- unrelated quest item), so the first chest gave all three. Live (EG Link object data, CC BY, 1.60.1.71139): three chests,
-- 176344 loot 13400 (Secret Note #1 12765), 654507 loot 13576 (Secret Note #2 12766), 654508 loot 13577 (Secret Note #3 12768).
-- Which spot holds which note follows the quest's own map points (quest_poi 5064 objectives 4/5/6). Safe to run more than once.
UPDATE `gameobject_template` SET `Data1` = 13400 WHERE `entry` = 176344;
DELETE FROM `gameobject_loot_template` WHERE `Entry` IN (13400,13576,13577) AND `Item` IN (12765,12766,12768);
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(13400,0,12765,100,1,1,0,1,1,'Document Chest 176344: Secret Note #1'),
(13576,0,12766,100,1,1,0,1,1,'Document Chest 654507: Secret Note #2'),
(13577,0,12768,100,1,1,0,1,1,'Document Chest 654508: Secret Note #3');
UPDATE `gameobject` SET `id` = 654507 WHERE `guid` = 30017199 AND `id` IN (176344,654507); -- -5140 -1919
UPDATE `gameobject` SET `id` = 654508 WHERE `guid` = 30017200 AND `id` IN (176344,654508); -- -5185 -2164
