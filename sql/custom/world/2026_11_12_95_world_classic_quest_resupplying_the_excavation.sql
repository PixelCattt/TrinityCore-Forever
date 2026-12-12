-- Resupplying the Excavation (273): its area trigger 171 no longer exists in the client, so the
-- quest can't be completed and Huldar shows an empty dialog. Replaced by an objective credited
-- when the player comes within 20 yards of Huldar.

UPDATE `quest_template` SET `Flags`=8 WHERE `ID`=273;
DELETE FROM `quest_objectives` WHERE `ID`=9000273;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(9000273,273,0,0,0,2057,1,1,'Find Huldar, Miran, and Saean',70450);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2057;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2057 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES
(2057,0,0,0,10,0,100,0,1,20,1000,1000,1,33,2057,7,'Huldar - On player in range - Credit Resupplying the Excavation');

-- Remove quest 273's display-only area-trigger objective.
-- Add a protection objective: the live row is ID 90002730 (Type 10, ObjectID -1); retain its ID
-- and update it in place. ObjectID 900273 is a script-only credit used after all three attackers die.
UPDATE `quest_objectives`
SET `Type` = 0,
    `ObjectID` = 900273,
    `Amount` = 1,
    `Flags` = 0,
    `Visible` = 1,
    `Description` = 'Protect Huldar and Miran'
WHERE `ID` = 90002730 AND `QuestID` = 273;

DELETE FROM `areatrigger_involvedrelation`
WHERE `id` = 171 AND `quest` = 273;

DELETE FROM `smart_scripts`
WHERE (`entryorguid` = 2057 AND `source_type` = 0 AND `comment` = 'Huldar - On player in range - Credit Resupplying the Excavation')
   OR (`entryorguid` = 1380 AND `source_type` = 0 AND `comment` = 'VMaNGOS EventAI 138001');

UPDATE `creature_template`
SET `AIName` = '', `ScriptName` = 'npc_quest_273_huldar'
WHERE `entry` = 2057;

UPDATE `creature_template`
SET `AIName` = '', `ScriptName` = 'npc_quest_273_saean'
WHERE `entry` = 1380;

UPDATE `creature_template`
SET `AIName` = '', `ScriptName` = 'npc_quest_273_ambusher'
WHERE `entry` = 1981;

-- Keep quest 273 objective progress in separate player storage slots.
UPDATE `quest_objectives`
SET `StorageIndex` = 1
WHERE `ID` = 90002730 AND `QuestID` = 273;
