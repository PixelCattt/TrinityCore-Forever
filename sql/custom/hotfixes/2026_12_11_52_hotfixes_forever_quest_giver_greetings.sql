-- WoW Forever: greeting texts of 11 quest givers' menus (world 2026_12_11_54). Texts as live players' games showed them (live
-- sends them as hotfixes): Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf broadcast_text.enUS (all
-- builds to 1.60.1.71346). Where live has the text only in the second field it goes in both, so every player sees it.
-- Changed: converted to our table. hotfix_data ids 2126003-2126011 are ours (block 2126000-2126099). Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (212747,242630,269614,304915,311483,317287,319820,320568,322132);
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('Be careful where you put that foot of yours, mister. We''re not all blessed with the lofty height of a $r.', 'Be careful where you put that foot of yours, ma''am. We''re not all blessed with the lofty height of a $r.', 212747, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('Most impressive that you have noticed me, tauren. You may have a talent for the shadows.\r\n\r\nI am Boarton Shadetotem, a master of the arts of stealth and subtlety. You may find the idea of a tauren rogue implausible, even impossible. For many years I took pride that my skills were mine alone. But I have seen my people face unimaginable challenges, and I now feel a duty to share my knowledge with the tribe.', 'Most impressive that you have noticed me, tauren. You may have a talent for the shadows.\r\n\r\nI am Boarton Shadetotem, a master of the arts of stealth and subtlety. You may find the idea of a tauren rogue implausible, even impossible. For many years I took pride that my skills were mine alone. But I have seen my people face unimaginable challenges, and I now feel a duty to share my knowledge with the tribe.', 242630, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('<Nami is preoccupied, adjusting the viewfinder of the gigantic telescope.>', '<Nami is preoccupied, adjusting the viewfinder of the gigantic telescope.>', 269614, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('The blood of our enemy across these plains has only led to the flourishing of these lands.', 'The blood of our enemy across these plains has only led to the flourishing of these lands.', 304915, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('Greetings, traveler. The road to Mount Hyjal is long and dangerous. You may rest in the shelter of this cave, if you wish. I am a friend to all who come in peace.', 'Greetings, traveler. The road to Mount Hyjal is long and dangerous. You may rest in the shelter of this cave, if you wish. I am a friend to all who come in peace.', 311483, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('They named it Bandarion Keep. I wonder what Garek would make of that?', 'They named it Bandarion Keep. I wonder what Garek would make of that?', 317287, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('If you''re looking for plate armor, mail armor or shields, I''ve got the finest in all of Undercity. Most of these pieces are made and repaired here locally, though some are scavenged.\r\n\r\nFeel free to browse.', 'If you''re looking for plate armor, mail armor or shields, I''ve got the finest in all of Undercity. Most of these pieces are made and repaired here locally, though some are scavenged.\r\n\r\nFeel free to browse.', 319820, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('Greetings.', 'Greetings.', 320568, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('Greetings, $c! I have but one goal: the cataloging and recording of all knowledge related to the history of Duskwood and Darkshire. Perhaps you could help me in my endeavor?', 'Greetings, $c! I have but one goal: the cataloging and recording of all knowledge related to the history of Duskwood and Darkshire. Perhaps you could help me in my endeavor?', 322132, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2126003 AND 2126011;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (212747,242630,269614,304915,311483,317287,319820,320568,322132);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2126003,1397846003,35137211,212747,1,71346),
(2126004,1397846004,35137211,242630,1,71346),
(2126005,1397846005,35137211,269614,1,71346),
(2126006,1397846006,35137211,304915,1,71346),
(2126007,1397846007,35137211,311483,1,71346),
(2126008,1397846008,35137211,317287,1,71346),
(2126009,1397846009,35137211,319820,1,71346),
(2126010,1397846010,35137211,320568,1,71346),
(2126011,1397846011,35137211,322132,1,71346);
