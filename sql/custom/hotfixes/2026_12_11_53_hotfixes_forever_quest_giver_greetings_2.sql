-- WoW Forever: two quest giver greetings live sends that our hotfixes lacked: Keeper Bel'dugur 212752 (we only had the
-- Russian text) and Loremaster Dibbs 321010 (no source had it on 12-01, see world 2026_12_01_41).
-- Source: live WoW Forever hotfix cache DBCache.bin, build 1.60.1.71309 (library live-dbcache-1207), BroadcastText records.
-- Changed: converted to our table. hotfix_data ids 2126012-2126013 are ours (block 2126000-2126099). Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID`=212752;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (212752,'Knowledge is both tool and weapon to those with the will to use it.','Knowledge is both tool and weapon to those with the will to use it.',0,0,0,0,0,0,0,0,0,0,0,0,0,0,71309);
DELETE FROM `hotfix_data` WHERE `Id`=2126012;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId`=212752;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2126012,1397846012,35137211,212752,1,71309);
DELETE FROM `broadcast_text` WHERE `ID`=321010;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (321010,'Hello, $n! What can I do for you?','',0,0,0,257,0,4,0,0,0,0,0,0,0,0,71309);
DELETE FROM `hotfix_data` WHERE `Id`=2126013;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId`=321010;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2126013,1397846013,35137211,321010,1,71309);
