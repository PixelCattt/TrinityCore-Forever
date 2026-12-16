-- WoW Forever: race limits inside one faction as live, only where two sources agree: EG Link live data and QuestieDB's
-- Forever data (its Forever quest list or its Forever trace corrections, which follow Wowhead's WoW Forever pages).
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
-- Source: github.com/JIVESCORP/eg-link-output-wowf, quests.enUS raceMask (build in the comment). Second source:
-- QuestieDB (github.com/Questie/QuestieDB, GPL-3.0), data/Forever/foreverQuestDB.lua and src/corrections/Forever/traces.
-- Changed: masks written unsigned, as the column is.
-- Left alone because the sources disagree: Desperate Prayer (live Dwarf, QuestieDB Human + Dwarf), The Great Cat Spirit 98393
-- and To Darnassus 98397 (live Night Elf + Skyborne, QuestieDB all Alliance), Your First Riding Wolf 96994 (live and QuestieDB
-- Orc, Wowhead Orc + Tauren), Touch of Weakness 5659 (no second source), Silvia's Sword 79363.
-- Each change applies only while the row still holds the value we had. Safe to run again.

UPDATE `quest_template` SET `AllowableRaces`=2 WHERE `ID`=1859 AND `AllowableRaces`=130; -- Therzok: Orc (live 70532, QuestieDB 2)
UPDATE `quest_template` SET `AllowableRaces`=32 WHERE `ID`=76156 AND `AllowableRaces`=162; -- Stalk With The Earthmother: Tauren (live 70790, QuestieDB TAUREN)
UPDATE `quest_template` SET `AllowableRaces`=32 WHERE `ID`=76160 AND `AllowableRaces`=162; -- Stalk With The Earthmother: Tauren (live 70532, QuestieDB TAUREN)
UPDATE `quest_template` SET `AllowableRaces`=32 WHERE `ID`=76240 AND `AllowableRaces`=8589934754; -- Stalk With The Earthmother: Tauren (live 70840, QuestieDB TAUREN)
UPDATE `quest_template` SET `AllowableRaces`=4294967296 WHERE `ID`=94914 AND `AllowableRaces`=4294967373; -- Moonglade: Skyborne (live 70532, QuestieDB SKYBORNE_ALLIANCE)
UPDATE `quest_template` SET `AllowableRaces`=8 WHERE `ID`=98394 AND `AllowableRaces`=4294967373; -- The Great Cat Spirit: Night Elf (live 70862, QuestieDB NIGHT_ELF)
UPDATE `quest_template` SET `AllowableRaces`=8 WHERE `ID`=98396 AND `AllowableRaces`=4294967373; -- The Great Cat Spirit: Night Elf (live 70840, QuestieDB NIGHT_ELF)
UPDATE `quest_template` SET `AllowableRaces`=8 WHERE `ID`=98731 AND `AllowableRaces`=4294967373; -- Blessings of the Great Cat Spirit: Night Elf (live 70862, QuestieDB NIGHT_ELF)
