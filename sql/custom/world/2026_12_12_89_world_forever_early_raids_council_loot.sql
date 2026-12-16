-- Council of Thorns (8387011) and The Wild King (8387015): on dev both had LootID 0 and Council had no kill-loot rows at all
-- (r17 check: list 48181816 "not referenced from loot"; read-only dev query 12 Dec 22:37), so neither boss dropped its list.
-- The rows 2026_12_11_82 should have made are set again here, plus the LootIDs. Loot is on difficulty 0, like every other
-- boss of these raids: the 242/255 raid spawns fall back to it (the Hyjal/Barrow group runs looted that way). Safe to run again.
DELETE FROM `creature_loot_template` WHERE (`Entry` = 8387011 AND `ItemType` = 1 AND `Item` = 48181816)
    OR (`Entry` = 8387015 AND `ItemType` = 1 AND `Item` = 48181817)
    OR (`Entry` = 8387015 AND `ItemType` = 0 AND `Item` IN (279024,279025,279026));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8387011,1,48181816,100,0,1,0,1,1,'Council of Thorns: 1 item from the list each kill (count INFERRED)'),
(8387015,1,48181817,100,0,1,0,1,1,'The Wild King: 1 item from the list each kill (count INFERRED)'),
(8387015,0,279024,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387015,0,279025,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387015,0,279026,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)');
UPDATE `creature_template_difficulty` SET `LootID` = 8387011 WHERE `Entry` = 8387011 AND `DifficultyID` = 0;
UPDATE `creature_template_difficulty` SET `LootID` = 8387015 WHERE `Entry` = 8387015 AND `DifficultyID` = 0;
