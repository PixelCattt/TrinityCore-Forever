-- Je'neu Sancrea 12736 (Zoram'gar) offered "Amongst the Ruins" twice: 6921 (the dungeon quest) and 908 (an old copy with the same
-- text). Live (EG Link npcs, CC BY, builds 70338-71346): Je'neu offers and takes 6921 only, never 908. 908 stays in the data
-- (the client knows it), it just has no giver. Safe to run more than once.
DELETE FROM `creature_queststarter` WHERE `id` = 12736 AND `quest` = 908;
DELETE FROM `creature_questender` WHERE `id` = 12736 AND `quest` = 908;
