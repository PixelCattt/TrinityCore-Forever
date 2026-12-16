-- Quest reputation as live hand-ins (EG Link turn_ins, Efficient Games, https://efficient.games, CC BY 4.0, wowf builds up to
-- 1.60.1.71346), after 2026_12_12_19 (spillover as live). Safe to run again.
-- 1. These quests had "no spillover" set on their reputation, but live players also got the usual 25% in the other cities
--    (and Horde 67 / Alliance 469).
UPDATE `quest_template` SET `RewardFactionFlags`=0 WHERE `ID` IN
 (971,86613,86614,87288,95125,95140,95805,95999,96130,97538,97979,98025,98197,98299,98459,99046,99047,99411);
-- 2. Quests that gave no reputation in ours; live hand-ins (amount in brackets, spillover as above):
--    Candles of Beckoning 431: Undercity 75, nothing else (so no spillover); A Lesson in Divinity 94427: Undercity 50;
--    The Adventurer 96656: Undercity 100; The Broodmother 96261: Orgrimmar 100, Thunder Bluff 100, 2787 100.
UPDATE `quest_template` SET `RewardFactionID1`=68, `RewardFactionValue1`=0, `RewardFactionOverride1`=7500, `RewardFactionFlags`=1 WHERE `ID`=431 AND `RewardFactionID1`=0;
UPDATE `quest_template` SET `RewardFactionID1`=68, `RewardFactionValue1`=0, `RewardFactionOverride1`=5000 WHERE `ID`=94427 AND `RewardFactionID1`=0;
UPDATE `quest_template` SET `RewardFactionID1`=68, `RewardFactionValue1`=0, `RewardFactionOverride1`=10000 WHERE `ID`=96656 AND `RewardFactionID1`=0;
UPDATE `quest_template` SET `RewardFactionID1`=76, `RewardFactionValue1`=0, `RewardFactionOverride1`=10000,
    `RewardFactionID2`=81, `RewardFactionValue2`=0, `RewardFactionOverride2`=10000,
    `RewardFactionID3`=2787, `RewardFactionValue3`=0, `RewardFactionOverride3`=10000 WHERE `ID`=96261 AND `RewardFactionID1`=0;
-- 3. Grace of An'she and Mu'sha 95805 has a 10 minute timer on live (the live client's quest data).
UPDATE `quest_template` SET `TimeAllowed`=600 WHERE `ID`=95805;
