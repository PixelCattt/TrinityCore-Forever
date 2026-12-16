-- WoW Forever: Craftsman's Writ quest changes live made that we did not follow (sweep of every live quest record vs ours, 12 Dec).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, builds
-- 1.60.1.70532 to 1.60.1.71346. Changed: converted to our tables. Safe to run again.
--
-- 1) Craftsman's Writs (138 quests). From live build 71309 on, every Journeyman/Expert/Artisan writ quest:
--    - is no longer a daily: Flags lose 0x1000 (daily) and FlagsEx lose 0x8000 (show as daily), 3149824/33281 -> 3145728/513;
--    - gives 10000 more Merchants' Guild/Trade Union reputation (2586/2587 override 7500 -> 17500, 12500 -> 22500,
--      20000 -> 30000);
--    - casts reward spell 1334692 "Kill Credit (DNT)" (live push 114518). What it credits is not known; if the spell is not on
--      the server yet the quest loader drops it with an error line and nothing else changes.
--    All 138 records agree, in both 71309 and 71346. Builds 70532-71139 had our current values.
--    INFERRED: live still lets a writ be done again (writs are a repeating trade system, and the writ item is what limits it),
--    so the quests are marked repeatable (quest_template_addon SpecialFlags 1); without that our core would allow each writ
--    only once now that it is not daily.
UPDATE `quest_template` SET `Flags`=3145728,`FlagsEx`=513,`RewardSpell`=1334692,`RewardFactionOverride1`=17500,`RewardFactionOverride2`=17500 WHERE `ID` IN (94004,94212,94213,94214,94215,94216,94217,94218,94219,94220,94221,94222,94223,94224,94225,94226,94227,94228,94229,94230,94231,94232,94233,94234,94235,94236,94237,94238,94239,94240,94241,94242,94243,94244,94245,94246,94247,94248,94249,94250,94251,94252,94253,94254,94255) AND `RewardFactionID1`=2586 AND `RewardFactionID2`=2587;
UPDATE `quest_template` SET `Flags`=3145728,`FlagsEx`=513,`RewardSpell`=1334692,`RewardFactionOverride1`=22500,`RewardFactionOverride2`=22500 WHERE `ID` IN (94256,94257,94258,94259,94260,94261,94262,94263,94264,94265,94266,94267,94268,94269,94270,94271,94272,94273,94274,94275,94276,94277,94278,94279,94280,94281,94282,94283,94284,94285,94286,94287,94288,94289,94290,94291,94292,94293,94294,94295,94296,94297,94298,94299,94300,94301,94302,94303,94304,94305,94306,94307,94308,94309,94310,94311,94312,94313,94314,94315) AND `RewardFactionID1`=2586 AND `RewardFactionID2`=2587;
UPDATE `quest_template` SET `Flags`=3145728,`FlagsEx`=513,`RewardSpell`=1334692,`RewardFactionOverride1`=30000,`RewardFactionOverride2`=30000 WHERE `ID` IN (94316,94317,94318,94319,94320,94321,94322,94323,94324,94326,94327,94328,94329,94333,94334,94335,94336,94337,94338,94340,94341,94346,94347,94348,94350,94351,94352,94353,94354,94355,94356,94358,94360) AND `RewardFactionID1`=2586 AND `RewardFactionID2`=2587;
INSERT INTO `quest_template_addon` (`ID`,`SpecialFlags`) SELECT `ID`,1 FROM `quest_template` WHERE `ID` IN (94004,94212,94213,94214,94215,94216,94217,94218,94219,94220,94221,94222,94223,94224,94225,94226,94227,94228,94229,94230,94231,94232,94233,94234,94235,94236,94237,94238,94239,94240,94241,94242,94243,94244,94245,94246,94247,94248,94249,94250,94251,94252,94253,94254,94255,94256,94257,94258,94259,94260,94261,94262,94263,94264,94265,94266,94267,94268,94269,94270,94271,94272,94273,94274,94275,94276,94277,94278,94279,94280,94281,94282,94283,94284,94285,94286,94287,94288,94289,94290,94291,94292,94293,94294,94295,94296,94297,94298,94299,94300,94301,94302,94303,94304,94305,94306,94307,94308,94309,94310,94311,94312,94313,94314,94315,94316,94317,94318,94319,94320,94321,94322,94323,94324,94326,94327,94328,94329,94333,94334,94335,94336,94337,94338,94340,94341,94346,94347,94348,94350,94351,94352,94353,94354,94355,94356,94358,94360) ON DUPLICATE KEY UPDATE `SpecialFlags`=`SpecialFlags`|1;
--
-- Operation: Death to Angerforge 4132 (choice 12059/270126) and The Old Ways 2756 (item 7994) are already done the same way in
-- 2026_12_11_11, so they are not repeated here.
