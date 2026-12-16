-- Quest level, minimum level and XP reward as live: the live client's own quest data (EG Link quests, newest build that has
-- each quest). Level = quest_template_classic_level.QuestLevel (XP and grey/green colour), minimum level = quest_classic_level.
-- MinLevel (0 and 1 count as the same), XP = RewardXPDifficulty/RewardXPMultiplier. Safe to run again.
-- Data from EG Link (Efficient Games, https://efficient.games, CC BY 4.0), eg-link-output-wowf, all wowf builds up to 1.60.1.71346.
UPDATE `quest_template_classic_level` SET `QuestLevel`=8 WHERE `ID`=932; -- Twisted Hatred: was 7
UPDATE `quest_template_classic_level` SET `QuestLevel`=27 WHERE `ID`=299; -- Uncovering the Past: was 28
UPDATE `quest_template_classic_level` SET `QuestLevel`=30 WHERE `ID`=472; -- Fall of Dun Modr: was 25
UPDATE `quest_template_classic_level` SET `QuestLevel`=33 WHERE `ID`=544; -- Prison Break In: was 34
UPDATE `quest_template_classic_level` SET `QuestLevel`=30 WHERE `ID`=1132; -- Fiora Longears: was 20
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=7802; -- A Donation of Wool: was 15
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=7803; -- A Donation of Silk: was 30
UPDATE `quest_template_classic_level` SET `QuestLevel`=25 WHERE `ID`=8162; -- Cut Arathor Supply Lines: was 29
UPDATE `quest_template_classic_level` SET `QuestLevel`=41 WHERE `ID`=86615; -- Treaty Obligations: was 51
UPDATE `quest_template_classic_level` SET `QuestLevel`=41 WHERE `ID`=86620; -- Fledgling Rescue: was 51
UPDATE `quest_template_classic_level` SET `QuestLevel`=23 WHERE `ID`=96139; -- The Valor Family: was 22
UPDATE `quest_template_classic_level` SET `QuestLevel`=23 WHERE `ID`=98251; -- Never Coming Back: was 22
UPDATE `quest_template_classic_level` SET `QuestLevel`=33 WHERE `ID`=556; -- Stone Tokens: was 32
UPDATE `quest_template_classic_level` SET `QuestLevel`=33 WHERE `ID`=557; -- Bracers of Binding: was 34
UPDATE `quest_template_classic_level` SET `QuestLevel`=17 WHERE `ID`=952; -- Grove of the Ancients: was 11
UPDATE `quest_template_classic_level` SET `QuestLevel`=25 WHERE `ID`=8155; -- Arathi Basin Resources!: was 29
UPDATE `quest_template_classic_level` SET `QuestLevel`=35 WHERE `ID`=8161; -- Cut Arathor Supply Lines: was 39
UPDATE `quest_template_classic_level` SET `QuestLevel`=47 WHERE `ID`=614; -- The Captain's Chest: was 45
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8056; -- Paragons of Power: The Augur's Bracers: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8057; -- Paragons of Power: The Haruspex's Bracers: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8060; -- Paragons of Power: The Illusionist's Wraps: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8062; -- Paragons of Power: The Predator's Bracers: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8064; -- Paragons of Power: The Haruspex's Belt: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=55 WHERE `ID`=8123; -- Cut Arathor Supply Lines: was 59
UPDATE `quest_template_classic_level` SET `QuestLevel`=35 WHERE `ID`=8156; -- Arathi Basin Resources!: was 39
UPDATE `quest_template_classic_level` SET `QuestLevel`=45 WHERE `ID`=8160; -- Cut Arathor Supply Lines: was 49
UPDATE `quest_template_classic_level` SET `QuestLevel`=55 WHERE `ID`=3792; -- Morrowgrain to Feathermoon Stronghold: was 50
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8053; -- Paragons of Power: The Freethinker's Armguards: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8054; -- Paragons of Power: The Freethinker's Belt: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8055; -- Paragons of Power: The Freethinker's Breastplate: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8058; -- Paragons of Power: The Vindicator's Armguards: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8061; -- Paragons of Power: The Confessor's Wraps: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8065; -- Paragons of Power: The Haruspex's Tunic: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=45 WHERE `ID`=7875; -- Quell the Silverwing Usurpers: was 49
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8059; -- Paragons of Power: The Demoniac's Wraps: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=60 WHERE `ID`=8063; -- Paragons of Power: The Madcap's Bracers: was 61
UPDATE `quest_template_classic_level` SET `QuestLevel`=45 WHERE `ID`=8154; -- Arathi Basin Mark of Honor!: was 49
UPDATE `quest_classic_level` SET `MinLevel`=4 WHERE `ID`=92467; -- Call of Earth: was 3
UPDATE `quest_classic_level` SET `MinLevel`=4 WHERE `ID`=92468; -- Call of Earth: was 3
UPDATE `quest_classic_level` SET `MinLevel`=4 WHERE `ID`=92466; -- Call of Earth: was 3
UPDATE `quest_classic_level` SET `MinLevel`=58 WHERE `ID`=8271; -- Hero of the Stormpike: was 51
UPDATE `quest_classic_level` SET `MinLevel`=50 WHERE `ID`=8115; -- Control Five Bases: was 60
UPDATE `quest_classic_level` SET `MinLevel`=50 WHERE `ID`=8122; -- Take Five Bases: was 60
UPDATE `quest_template` SET `RewardXPDifficulty`=3, `RewardXPMultiplier`=1.75 WHERE `ID`=95036; -- A Moon-Kissed Blade: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=78699; -- The Eye of Bhossca: was 6 x3
UPDATE `quest_template` SET `RewardXPDifficulty`=1, `RewardXPMultiplier`=1.0 WHERE `ID`=98313; -- For Further Study: was 0 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8931; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=7649; -- Enchanted Thorium Platemail: Volume I: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8905; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8907; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8908; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8914; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8915; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8917; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8919; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8926; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8927; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8932; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8933; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8934; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8939; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8940; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8942; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8943; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8944; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8958; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8966; -- The Left Piece of Lord Valthalak's Amulet: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8967; -- The Left Piece of Lord Valthalak's Amulet: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8968; -- The Left Piece of Lord Valthalak's Amulet: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8969; -- The Left Piece of Lord Valthalak's Amulet: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8989; -- The Right Piece of Lord Valthalak's Amulet: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8990; -- The Right Piece of Lord Valthalak's Amulet: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8991; -- The Right Piece of Lord Valthalak's Amulet: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8992; -- The Right Piece of Lord Valthalak's Amulet: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=9015; -- The Challenge: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=9017; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=9022; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=7483; -- Libram of Rapidity: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=7484; -- Libram of Focus: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=7485; -- Libram of Protection: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=6, `RewardXPMultiplier`=2.0 WHERE `ID`=8869; -- Sweet Serenity: was 6 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8916; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=5, `RewardXPMultiplier`=2.0 WHERE `ID`=8918; -- An Earnest Proposition: was 5 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8935; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8936; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8937; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8938; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8952; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8954; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8955; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8956; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8959; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=8999; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=9016; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=9018; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=9019; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=9020; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=9021; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8953; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9003; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8941; -- Just Compensation: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8951; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=7, `RewardXPMultiplier`=2.0 WHERE `ID`=8957; -- Anthion's Parting Words: was 7 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9000; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9001; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9006; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9007; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9008; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9010; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9011; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9012; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9014; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9002; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9004; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9005; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9009; -- Saving the Best for Last: was 2 x1
UPDATE `quest_template` SET `RewardXPDifficulty`=2, `RewardXPMultiplier`=2.0 WHERE `ID`=9013; -- Saving the Best for Last: was 2 x1
