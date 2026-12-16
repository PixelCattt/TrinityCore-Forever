-- WoW Forever: quest race masks as live, for quests that live gives to one faction only but ours offered to both.
-- Mostly the Dungeon Set 2 chain (Just Compensation, Saving the Best for Last, Anthion's Parting Words: an Alliance and
-- a Horde copy of each, where ours let both factions take both copies), plus Horde shaman element quests, Horde druid
-- Trial of the Sea Lion, Betrayed, and Alliance quests Report to Captain Stoutfist, Frostsaber Provisions, Blessed
-- Arcanite Barding and Starving Arcane.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
-- Source: github.com/JIVESCORP/eg-link-output-wowf, quests.enUS raceMask, newest live build that has each quest (in the
-- comment). Changed: masks written unsigned, as the column is. 9031 (Horde copy of 9030) has no live record of its own;
-- it takes the Horde mask the other Horde copies have on live (INFERRED).
-- Not changed (left for a person to decide): race limits inside one faction (Desperate Prayer, Touch of Weakness, Therzok,
-- Stalk With The Earthmother, Great Cat Spirit, Moonglade, Your First Riding Wolf) and Silvia's Sword 79363 (sources disagree).
-- Each change applies only while the row still holds the value we had. Safe to run again.

UPDATE `quest_template` SET `AllowableRaces`=8589934752 WHERE `ID`=30 AND `AllowableRaces`=18446744073709551615; -- Trial of the Sea Lion: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=63 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=96 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=100 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=220 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=473 AND `AllowableRaces`=18446744073709551615; -- Report to Captain Stoutfist: Alliance (live 70862)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1103 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70938)
UPDATE `quest_template` SET `AllowableRaces`=178 WHERE `ID`=1522 AND `AllowableRaces`=18446744073709551615; -- Call of Fire: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=178 WHERE `ID`=1523 AND `AllowableRaces`=18446744073709551615; -- Call of Fire: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=178 WHERE `ID`=1524 AND `AllowableRaces`=18446744073709551615; -- Call of Fire: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1525 AND `AllowableRaces`=18446744073709551615; -- Call of Fire: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1526 AND `AllowableRaces`=18446744073709551615; -- Call of Fire: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1527 AND `AllowableRaces`=18446744073709551615; -- Call of Fire: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1528 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70790)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1529 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70790)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1530 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70790)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1531 AND `AllowableRaces`=18446744073709551615; -- Call of Air: Horde (live 70862)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1532 AND `AllowableRaces`=18446744073709551615; -- Call of Air: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1534 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70862)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1535 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=1536 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=178 WHERE `ID`=2983 AND `AllowableRaces`=18446744073709551615; -- Call of Fire: Horde (live 70532)
UPDATE `quest_template` SET `AllowableRaces`=178 WHERE `ID`=2984 AND `AllowableRaces`=18446744073709551615; -- Call of Fire: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=2985 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=2986 AND `AllowableRaces`=18446744073709551615; -- Call of Water: Horde (live 70840)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=3505 AND `AllowableRaces`=18446744073709551615; -- Betrayed: Horde (live 70888)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=4970 AND `AllowableRaces`=18446744073709551615; -- Frostsaber Provisions: Alliance (live 70938)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=7644 AND `AllowableRaces`=18446744073709551615; -- Blessed Arcanite Barding: Alliance (live 70888)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=8926 AND `AllowableRaces`=18446744073709551615; -- Just Compensation: Alliance (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=8927 AND `AllowableRaces`=18446744073709551615; -- Just Compensation: Horde (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=8931 AND `AllowableRaces`=12884902143; -- Just Compensation: Alliance (live 70938)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=8932 AND `AllowableRaces`=12884902143; -- Just Compensation: Alliance (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=8933 AND `AllowableRaces`=12884902143; -- Just Compensation: Alliance (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=8934 AND `AllowableRaces`=12884902143; -- Just Compensation: Alliance (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=8935 AND `AllowableRaces`=12884902143; -- Just Compensation: Alliance (live 71037)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=8936 AND `AllowableRaces`=18446744073709551615; -- Just Compensation: Alliance (live 71037)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=8937 AND `AllowableRaces`=12884902143; -- Just Compensation: Alliance (live 71037)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=8938 AND `AllowableRaces`=12884902143; -- Just Compensation: Horde (live 71037)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=8939 AND `AllowableRaces`=18446744073709551615; -- Just Compensation: Horde (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=8940 AND `AllowableRaces`=12884902143; -- Just Compensation: Horde (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=8941 AND `AllowableRaces`=12884902143; -- Just Compensation: Horde (live 71139)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=8943 AND `AllowableRaces`=18446744073709551615; -- Just Compensation: Horde (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=8944 AND `AllowableRaces`=12884902143; -- Just Compensation: Horde (live 70959)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=9000 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Alliance (live 71139)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=9001 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Alliance (live 71139)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=9004 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Alliance (live 71309)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=9006 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Alliance (live 71139)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=9008 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Horde (live 71139)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=9010 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Horde (live 71139)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=9011 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Horde (live 71139)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=9012 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Horde (live 71139)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=9013 AND `AllowableRaces`=12884902143; -- Saving the Best for Last: Horde (live 71309)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=9030 AND `AllowableRaces`=12884902143; -- Anthion's Parting Words: Alliance (live 71037)
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `ID`=9031 AND `AllowableRaces`=4294967295; -- Anthion's Parting Words: Horde (live INFERRED)
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `ID`=92457 AND `AllowableRaces`=18446744073709551615; -- Starving Arcane: Alliance (live 70790)
