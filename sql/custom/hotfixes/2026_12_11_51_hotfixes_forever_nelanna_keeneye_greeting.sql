-- WoW Forever: greeting 318415 of Nelanna Keeneye 266861 (world 2026_12_11_52). Neither the client's own data nor our hotfixes
-- are known to have it, and without it her npc_text 90266861 has no text and her menu is dropped at start-up. Text as live
-- players' games showed it: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf build 1.60.1.71346
-- broadcast_text.enUS (live has it in the second text field only; we put it in both, so every player sees it).
-- Changed: converted to our table. hotfix_data id 2126002 is ours (block 2126000-2126099). Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID`=318415;
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('Greetings, $n. You may seek shelter here amongst the Watchers as long as you need, but I will only offer aid to those who assist in restoring order to the Barrow Deeps.', 'Greetings, $n. You may seek shelter here amongst the Watchers as long as you need, but I will only offer aid to those who assist in restoring order to the Barrow Deeps.', 318415, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346);
DELETE FROM `hotfix_data` WHERE `Id`=2126002;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId`=318415;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2126002,1397846002,35137211,318415,1,71346);
