-- WoW Forever: 42 quest giver greetings live shows that our hotfixes lacked (for world 2026_12_13_51).
-- Texts as live players' games showed them: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf broadcast_text.enUS
-- (builds 1.60.1.70790-71346). Changed: converted to our table. EG gives only the words: the text goes in both text fields
-- (live has some only in the second field) so every player sees it; Flags 256 and VoiceOverPriorityID 4 are INFERRED
-- (as live's other greeting records, e.g. 302854/321010). hotfix_data ids 2127310-2127351 (block 2127310-2127399).
-- Safe to run again.
-- Apothecary Renferrel 1937: 296783
DELETE FROM `broadcast_text` WHERE `ID`=296783;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (296783,'The Dark Lady has put the challenge forth. Now it is up to the Royal Apothecary Society to develop a new plague. We shall bring Arthas and his wretched army to their knees.','The Dark Lady has put the challenge forth. Now it is up to the Royal Apothecary Society to develop a new plague. We shall bring Arthas and his wretched army to their knees.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127310 OR (`TableHash`=35137211 AND `RecordId`=296783);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127310,1397847310,35137211,296783,1,71346);
-- Hadric Harlson 267009: 316461
DELETE FROM `broadcast_text` WHERE `ID`=316461;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (316461,'Be careful, $c. There are cultists nearby.','Be careful, $c. There are cultists nearby.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127311 OR (`TableHash`=35137211 AND `RecordId`=316461);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127311,1397847311,35137211,316461,1,71346);
-- Pix Xizzix 227853: 276311
DELETE FROM `broadcast_text` WHERE `ID`=276311;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (276311,'Impulse purchases are the most fun kind of purchases!','Impulse purchases are the most fun kind of purchases!',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127312 OR (`TableHash`=35137211 AND `RecordId`=276311);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127312,1397847312,35137211,276311,1,71346);
-- Mazu'kon 264074: 326950
DELETE FROM `broadcast_text` WHERE `ID`=326950;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (326950,'What''ya need from ol'' Mazu''kon, $c?','What''ya need from ol'' Mazu''kon, $c?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127313 OR (`TableHash`=35137211 AND `RecordId`=326950);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127313,1397847313,35137211,326950,1,71346);
-- Rau Cliffrunner 4722: 313824
DELETE FROM `broadcast_text` WHERE `ID`=313824;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (313824,'Yes? What is it?','Yes? What is it?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127314 OR (`TableHash`=35137211 AND `RecordId`=313824);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127314,1397847314,35137211,313824,1,71346);
-- Amaryllis Webb 217412: 255583
DELETE FROM `broadcast_text` WHERE `ID`=255583;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (255583,'I can''t chat for long, $c. My subjects require constant observation.','I can''t chat for long, $c. My subjects require constant observation.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127315 OR (`TableHash`=35137211 AND `RecordId`=255583);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127315,1397847315,35137211,255583,1,71346);
-- Umarak 253066: 313982
DELETE FROM `broadcast_text` WHERE `ID`=313982;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (313982,'An outsider approaches me?\r\n\r\nI doubt we have much to discuss, unless you are here to aid an old Kolkar.','An outsider approaches me?\r\n\r\nI doubt we have much to discuss, unless you are here to aid an old Kolkar.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127316 OR (`TableHash`=35137211 AND `RecordId`=313982);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127316,1397847316,35137211,313982,1,71346);
-- Molkar 253140: 303592
DELETE FROM `broadcast_text` WHERE `ID`=303592;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (303592,'If you come bearing totems of the Desolace clans, then I am willing to trade.','If you come bearing totems of the Desolace clans, then I am willing to trade.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127317 OR (`TableHash`=35137211 AND `RecordId`=303592);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127317,1397847317,35137211,303592,1,71346);
-- Gurda Wildmane 5412: 302860
DELETE FROM `broadcast_text` WHERE `ID`=302860;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (302860,'The centaur clans rule the wastes of Desolace. If united, they would be a terrible force. It is then good that the centaur clans are not united but instead bicker and war amongst themselves.','The centaur clans rule the wastes of Desolace. If united, they would be a terrible force. It is then good that the centaur clans are not united but instead bicker and war amongst themselves.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127318 OR (`TableHash`=35137211 AND `RecordId`=302860);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127318,1397847318,35137211,302860,1,71346);
-- Mithera 254578: 303234
DELETE FROM `broadcast_text` WHERE `ID`=303234;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (303234,'The whole of this valley was once a garden of Eldre''Thalas, but that blighted land ahead of us was the highlight of it all. Nearly everyone contributed to its arrangement and growth. When tensions were high, often many of us would take a stroll to clear our minds.\r\n\r\nHad it withered purely from neglect, I suspect it would look no different than the rest of Shen''dralas.','The whole of this valley was once a garden of Eldre''Thalas, but that blighted land ahead of us was the highlight of it all. Nearly everyone contributed to its arrangement and growth. When tensions were high, often many of us would take a stroll to clear our minds.\r\n\r\nHad it withered purely from neglect, I suspect it would look no different than the rest of Shen''dralas.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127319 OR (`TableHash`=35137211 AND `RecordId`=303234);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127319,1397847319,35137211,303234,1,71346);
-- Woodwyrd 254674: 303328
DELETE FROM `broadcast_text` WHERE `ID`=303328;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (303328,'I tended to these gardens long ago. I plucked the weeds. Trimmed the shrubbery. Planted the flowers. Alongside an elven woman, and her enchanted amulet.\r\n\r\nTime passed. My bark aged. Weeds retaliated. Bushes wilted. Flowers withered. My branches were stiff and my movement slow, yet the elf and her people still smiled. What I could no longer do, they did in my stead.\r\n\r\nBut they stopped suddenly. This valley grew quiet. Dark. But all was well, with the elven woman''s gift. Then, it was taken.\r\n\r\nI was left with no choice. I set myself aflame. To burn it all down. So the restless weeds would not spread further.\r\n\r\nI have died, but I still burn. The weeds still grow. I have failed.','I tended to these gardens long ago. I plucked the weeds. Trimmed the shrubbery. Planted the flowers. Alongside an elven woman, and her enchanted amulet.\r\n\r\nTime passed. My bark aged. Weeds retaliated. Bushes wilted. Flowers withered. My branches were stiff and my movement slow, yet the elf and her people still smiled. What I could no longer do, they did in my stead.\r\n\r\nBut they stopped suddenly. This valley grew quiet. Dark. But all was well, with the elven woman''s gift. Then, it was taken.\r\n\r\nI was left with no choice. I set myself aflame. To burn it all down. So the restless weeds would not spread further.\r\n\r\nI have died, but I still burn. The weeds still grow. I have failed.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127320 OR (`TableHash`=35137211 AND `RecordId`=303328);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127320,1397847320,35137211,303328,1,71346);
-- Historian Biraxas 255486: 327297
DELETE FROM `broadcast_text` WHERE `ID`=327297;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (327297,'Ah, it''s you! The one who "borrowed" our mana sieve. As much as I would love to give you a very stern talking to for mishandling precious artifacts, the fact that we can communicate at all is a sign you must have done something right with it.\r\n\r\nDespite that, I must insist you do not touch it again. Ever.','Ah, it''s you! The one who "borrowed" our mana sieve. As much as I would love to give you a very stern talking to for mishandling precious artifacts, the fact that we can communicate at all is a sign you must have done something right with it.\r\n\r\nDespite that, I must insist you do not touch it again. Ever.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127321 OR (`TableHash`=35137211 AND `RecordId`=327297);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127321,1397847321,35137211,327297,1,71346);
-- Kreza Darkthorn 256657: 309569
DELETE FROM `broadcast_text` WHERE `ID`=309569;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (309569,'Orcs don''t kill humans. Weapons do. And I make weapons.','Orcs don''t kill humans. Weapons do. And I make weapons.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127322 OR (`TableHash`=35137211 AND `RecordId`=309569);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127322,1397847322,35137211,309569,1,71346);
-- Lumina Windsinger 259620: 308733
DELETE FROM `broadcast_text` WHERE `ID`=308733;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (308733,'Winds blessings, $c.','Winds blessings, $c.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127323 OR (`TableHash`=35137211 AND `RecordId`=308733);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127323,1397847323,35137211,308733,1,71346);
-- Mus'hale 269647: 319607
DELETE FROM `broadcast_text` WHERE `ID`=319607;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (319607,'Greetings, $n. You will have to forgive me for not being able to rise and introduce myself properly. I am still recovering from a recent encounter.\r\n\r\nI am Mus''hale, an adventurer much like yourself, with a desire to learn of all the various cultures I encounter on my travels.','Greetings, $n. You will have to forgive me for not being able to rise and introduce myself properly. I am still recovering from a recent encounter.\r\n\r\nI am Mus''hale, an adventurer much like yourself, with a desire to learn of all the various cultures I encounter on my travels.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127324 OR (`TableHash`=35137211 AND `RecordId`=319607);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127324,1397847324,35137211,319607,1,71346);
-- Jezap Jinglesprocket 257062: 305875
DELETE FROM `broadcast_text` WHERE `ID`=305875;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (305875,'If my pockets ain''t jingling, we ain''t mingling, friend.','If my pockets ain''t jingling, we ain''t mingling, friend.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127325 OR (`TableHash`=35137211 AND `RecordId`=305875);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127325,1397847325,35137211,305875,1,71346);
-- "Flipfin" 267806: 317202
DELETE FROM `broadcast_text` WHERE `ID`=317202;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (317202,'Psst! Hey, you! Yeah, you! You caught one of those rare tournament fish, didn''t you? Don''t be shy, I can smell it from here!\r\n\r\nListen, I know what it''s like to reel in your last line, thinking you''re about to claim your prize... only to catch the most amazing, gorgeous, WORTHLESS lunker known to goblin kind! Yeah, been there, lost my shot at the title three weeks in a row to that! Learned pretty darn quick they taste better than the tastyfish, though.\r\n\r\nNow, I just participate for fun. That means I''ve got a few tastyfish on hand... and I am willing to trade for the vastly superior rare fish.\r\n\r\nSeems like a win-win for you, huh?','Psst! Hey, you! Yeah, you! You caught one of those rare tournament fish, didn''t you? Don''t be shy, I can smell it from here!\r\n\r\nListen, I know what it''s like to reel in your last line, thinking you''re about to claim your prize... only to catch the most amazing, gorgeous, WORTHLESS lunker known to goblin kind! Yeah, been there, lost my shot at the title three weeks in a row to that! Learned pretty darn quick they taste better than the tastyfish, though.\r\n\r\nNow, I just participate for fun. That means I''ve got a few tastyfish on hand... and I am willing to trade for the vastly superior rare fish.\r\n\r\nSeems like a win-win for you, huh?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127326 OR (`TableHash`=35137211 AND `RecordId`=317202);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127326,1397847326,35137211,317202,1,71346);
-- Fayran Elthas 41861: 314852
DELETE FROM `broadcast_text` WHERE `ID`=314852;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (314852,'It takes a well-trained mount to navigate Mount Hyjal''s squalls.','It takes a well-trained mount to navigate Mount Hyjal''s squalls.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127327 OR (`TableHash`=35137211 AND `RecordId`=314852);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127327,1397847327,35137211,314852,1,71346);
-- Toron Rockhoof 243855: 303452
DELETE FROM `broadcast_text` WHERE `ID`=303452;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (303452,'I am Toron Rockhoof, and I serve as the smith for all tasks here at the summit.\r\n\r\nRecently, matters have become... tense. I do not usually involve myself in politics, but it seems that there is a good deal of mistrust. Several druids have left to join a new faction, following one who calls himself the Wild King.\r\n\r\nIf the other druids do not sort out their problems, they may not be able to keep the summit protected!','I am Toron Rockhoof, and I serve as the smith for all tasks here at the summit.\r\n\r\nRecently, matters have become... tense. I do not usually involve myself in politics, but it seems that there is a good deal of mistrust. Several druids have left to join a new faction, following one who calls himself the Wild King.\r\n\r\nIf the other druids do not sort out their problems, they may not be able to keep the summit protected!',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127328 OR (`TableHash`=35137211 AND `RecordId`=303452);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127328,1397847328,35137211,303452,1,71346);
-- Zet'gan 244511: 314543
DELETE FROM `broadcast_text` WHERE `ID`=314543;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (314543,'Dem great battles come an'' go. Now alls we left wit be da pains o'' war and da cleanup needed to make sure none of them scourge be creepin'' towards us no longer.','Dem great battles come an'' go. Now alls we left wit be da pains o'' war and da cleanup needed to make sure none of them scourge be creepin'' towards us no longer.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127329 OR (`TableHash`=35137211 AND `RecordId`=314543);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127329,1397847329,35137211,314543,1,71346);
-- Skylord Omnuron 254131: 303445
DELETE FROM `broadcast_text` WHERE `ID`=303445;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (303445,'Greetings, traveler.','Greetings, traveler.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127330 OR (`TableHash`=35137211 AND `RecordId`=303445);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127330,1397847330,35137211,303445,1,71346);
-- Thisalee Crow 254915: 317948
DELETE FROM `broadcast_text` WHERE `ID`=317948;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (317948,'Only the most arrogant of fools would try to subjugate nature herself to the yoke of control.','Only the most arrogant of fools would try to subjugate nature herself to the yoke of control.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127331 OR (`TableHash`=35137211 AND `RecordId`=317948);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127331,1397847331,35137211,317948,1,71346);
-- Shalla'kal 255683: 309393
DELETE FROM `broadcast_text` WHERE `ID`=309393;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (309393,'I''m bored already.','I''m bored already.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127332 OR (`TableHash`=35137211 AND `RecordId`=309393);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127332,1397847332,35137211,309393,1,71346);
-- Kala'th 255693: 318589
DELETE FROM `broadcast_text` WHERE `ID`=318589;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (318589,'Do not trouble me, mundane one!','Do not trouble me, mundane one!',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127333 OR (`TableHash`=35137211 AND `RecordId`=318589);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127333,1397847333,35137211,318589,1,71346);
-- Elder Mistpaw 256627: 314588
DELETE FROM `broadcast_text` WHERE `ID`=314588;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (314588,'Barkskin survive because we honor the mountain, and heed what it says. Are you calm enough inside to listen?','Barkskin survive because we honor the mountain, and heed what it says. Are you calm enough inside to listen?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127334 OR (`TableHash`=35137211 AND `RecordId`=314588);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127334,1397847334,35137211,314588,1,71346);
-- Osi Mistpaw 256646: 309803
DELETE FROM `broadcast_text` WHERE `ID`=309803;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (309803,'I have seen your kind, like folk that make their homes above ours. Our fight is with the Deadwood, not you, one of short-claws.','I have seen your kind, like folk that make their homes above ours. Our fight is with the Deadwood, not you, one of short-claws.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127335 OR (`TableHash`=35137211 AND `RecordId`=309803);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127335,1397847335,35137211,309803,1,71346);
-- Elder Pinespeaker 256650: 314587
DELETE FROM `broadcast_text` WHERE `ID`=314587;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (314587,'The wild provides, but it also devours. Where do you tread?','The wild provides, but it also devours. Where do you tread?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127336 OR (`TableHash`=35137211 AND `RecordId`=314587);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127336,1397847336,35137211,314587,1,71346);
-- Thobon Sapclaw 256660: 310113
DELETE FROM `broadcast_text` WHERE `ID`=310113;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (310113,'Mount Hyjal''s woods and eyes have much to teach. We have more to learn, and you the same.','Mount Hyjal''s woods and eyes have much to teach. We have more to learn, and you the same.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127337 OR (`TableHash`=35137211 AND `RecordId`=310113);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127337,1397847337,35137211,310113,1,71346);
-- Renalard 259695: 318591
DELETE FROM `broadcast_text` WHERE `ID`=318591;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (318591,'In order to change one''s station one must be willing to outwit their opponents! Thankfully in this case, demons aren''t nearly as clever as we are so that shouldn''t be a problem. They are, however, extremely fun to torment.','In order to change one''s station one must be willing to outwit their opponents! Thankfully in this case, demons aren''t nearly as clever as we are so that shouldn''t be a problem. They are, however, extremely fun to torment.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127338 OR (`TableHash`=35137211 AND `RecordId`=318591);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127338,1397847338,35137211,318591,1,71346);
-- Suma Mossmane 260661: 309817
DELETE FROM `broadcast_text` WHERE `ID`=309817;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (309817,'If you wish to learn, show us how you are here to help.','If you wish to learn, show us how you are here to help.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127339 OR (`TableHash`=35137211 AND `RecordId`=309817);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127339,1397847339,35137211,309817,1,71346);
-- Eluneth 264089: 314339
DELETE FROM `broadcast_text` WHERE `ID`=314339;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (314339,'For years our allies fought against the Scourge and demonic presence threatening the mountain. Though the days of battle have passed, Grimroot and I swore to protect against any remaining threats. With a small scourge presence just ahead, we''ll remain here until they are no more.\r\n\r\nWhen entering the nearby camp, do keep an eye out for Grim. He means well, but he''s quite stubborn. Though the infection took most of his sight and strength he refuses to stop his patrols. Thick bark hides scars well.\r\n\r\nI worry for him so.','For years our allies fought against the Scourge and demonic presence threatening the mountain. Though the days of battle have passed, Grimroot and I swore to protect against any remaining threats. With a small scourge presence just ahead, we''ll remain here until they are no more.\r\n\r\nWhen entering the nearby camp, do keep an eye out for Grim. He means well, but he''s quite stubborn. Though the infection took most of his sight and strength he refuses to stop his patrols. Thick bark hides scars well.\r\n\r\nI worry for him so.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127340 OR (`TableHash`=35137211 AND `RecordId`=314339);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127340,1397847340,35137211,314339,1,71346);
-- Marn Euhorn 264795: 316215
DELETE FROM `broadcast_text` WHERE `ID`=316215;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (316215,'The work to rebuild and heal Hyjal begins inside of us. We cannot walk through this summit with poison in the heart, or vengeance on the mind. \r\n\r\nMuch energy is spent trying to match the fury of an enemy.\r\n\r\nWhat can we do to unwind old injuries, to help restore this land?','The work to rebuild and heal Hyjal begins inside of us. We cannot walk through this summit with poison in the heart, or vengeance on the mind. \r\n\r\nMuch energy is spent trying to match the fury of an enemy.\r\n\r\nWhat can we do to unwind old injuries, to help restore this land?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127341 OR (`TableHash`=35137211 AND `RecordId`=316215);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127341,1397847341,35137211,316215,1,71346);
-- Maerion Thaelemaches 267097: 316553
DELETE FROM `broadcast_text` WHERE `ID`=316553;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (316553,'If this is what we call a victory, it would consume you to know the possible breadth of defeat...','If this is what we call a victory, it would consume you to know the possible breadth of defeat...',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127342 OR (`TableHash`=35137211 AND `RecordId`=316553);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127342,1397847342,35137211,316553,1,71346);
-- Yashiro 267121: 316708
DELETE FROM `broadcast_text` WHERE `ID`=316708;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (316708,'The remains of a clan should be honored, not trodden upon by demons.','The remains of a clan should be honored, not trodden upon by demons.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127343 OR (`TableHash`=35137211 AND `RecordId`=316708);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127343,1397847343,35137211,316708,1,71346);
-- Jereman 267158: 325388
DELETE FROM `broadcast_text` WHERE `ID`=325388;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (325388,'If it isn''t my--I mean, my follower''s underwing! What can the ''Queen of Corvids'' do for you, hmm?','If it isn''t my--I mean, my follower''s underwing! What can the ''Queen of Corvids'' do for you, hmm?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127344 OR (`TableHash`=35137211 AND `RecordId`=325388);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127344,1397847344,35137211,325388,1,71346);
-- Tiala Whitemane 40833: 316103
DELETE FROM `broadcast_text` WHERE `ID`=316103;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (316103,'All of Kalimdor gazes upon the peaks of Hyjal. With our guiding hands, we must ensure nature has these pristine snow-packed mountains to drink from for our future, as well.','All of Kalimdor gazes upon the peaks of Hyjal. With our guiding hands, we must ensure nature has these pristine snow-packed mountains to drink from for our future, as well.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127345 OR (`TableHash`=35137211 AND `RecordId`=316103);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127345,1397847345,35137211,316103,1,71346);
-- Liranne 255385: 303927
DELETE FROM `broadcast_text` WHERE `ID`=303927;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (303927,'A visitor to Shen''dralas? To what do we owe the pleasure?','A visitor to Shen''dralas? To what do we owe the pleasure?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127346 OR (`TableHash`=35137211 AND `RecordId`=303927);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127346,1397847346,35137211,303927,1,71346);
-- Marshal Ryan 257250: 308441
DELETE FROM `broadcast_text` WHERE `ID`=308441;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (308441,'<The Marshal is covered in wounds and his breathing is shallow.>','<The Marshal is covered in wounds and his breathing is shallow.>',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127347 OR (`TableHash`=35137211 AND `RecordId`=308441);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127347,1397847347,35137211,308441,1,71346);
-- Bruegs Kindleborn 257597: 307503
DELETE FROM `broadcast_text` WHERE `ID`=307503;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (307503,'Out of the hottest fire comes the strongest steel.','Out of the hottest fire comes the strongest steel.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127348 OR (`TableHash`=35137211 AND `RecordId`=307503);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127348,1397847348,35137211,307503,1,71346);
-- Ember Bladewhisper 260080: 309427
DELETE FROM `broadcast_text` WHERE `ID`=309427;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (309427,'Better to be prepared than to be dead.','Better to be prepared than to be dead.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127349 OR (`TableHash`=35137211 AND `RecordId`=309427);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127349,1397847349,35137211,309427,1,71346);
-- Gerrig Bonegrip 2786: 212753
DELETE FROM `broadcast_text` WHERE `ID`=212753;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (212753,'Welcome to Bonegrip''s Runes and Dooms, $c.  You may look, but do not touch.$B$BSome of the knowledge here is not meant for the...uninitiated.','Welcome to Bonegrip''s Runes and Dooms, $c.  You may look, but do not touch.$B$BSome of the knowledge here is not meant for the...uninitiated.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127350 OR (`TableHash`=35137211 AND `RecordId`=212753);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127350,1397847350,35137211,212753,1,71346);
-- Archaeologist Hollee 2913: 322483
DELETE FROM `broadcast_text` WHERE `ID`=322483;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (322483,'Who would have guessed the excavation would have uncovered such findings!','Who would have guessed the excavation would have uncovered such findings!',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71346);
DELETE FROM `hotfix_data` WHERE `Id`=2127351 OR (`TableHash`=35137211 AND `RecordId`=322483);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2127351,1397847351,35137211,322483,1,71346);
