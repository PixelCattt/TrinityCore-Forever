-- Dungeon creatures: models, rank, class and health multiplier as live Forever's creature data has them. Safe to run again.
-- Live: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf creature_details.
-- Changed: picked and converted to our tables.

-- 1) Models. Ours had later-expansion or other models; live uses these.
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (575,1853,6215,8138,8156,13696,11054,11120,3866,4538,7361,7405,13599,14568);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(575,0,1405,1,1,0),        -- Fire Elemental (Scarlet Monastery)
(1853,0,11070,1,1,0),      -- Darkmaster Gandling
(6215,0,4906,1,1,0),       -- Chomper (Gnomeregan)
(8138,0,1075,1,1,0),       -- Sul'lithuz Broodling
(8156,0,601,1,1,0),        -- Servant of Antu'sul
(13696,0,13749,1,1,0),     -- Noxxious Scion
(11054,0,10820,1,1,0),(11054,1,10821,1,1,0),(11054,2,10822,1,1,0),(11054,3,10823,1,1,0),   -- Crimson Rifleman
(11120,0,10637,1,1,0),(11120,1,10638,1,1,0),(11120,2,10639,1,1,0),(11120,3,10640,1,1,0),   -- Crimson Hammersmith
(3866,0,138628,1,1,0),     -- Vile Bat (Forever's new bat model)
(4538,0,138630,1,1,0),     -- Kraul Bat (Forever's new bat model)
(7361,0,144378,1,1,0),     -- Grubbis (Forever's new model)
(7405,0,138637,1,1,0),     -- Deadly Cleft Scorpid (Forever's new model)
(13599,0,138642,1,1,0),    -- Stolid Snapjaw (Forever's new model)
(14568,0,145406,1,1,0);    -- Darkreaver's Fallen Charger (Forever's new model)
-- Forever's new models have no size row yet: the old model's size is kept (INFERRED, same creature).
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (138628,138630,144378,138637,138642,145406);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(138628,0.149551,0.640932,0,0),   -- as 8808 (Vile Bat's old model)
(138630,0.187643,0.804184,0,0),   -- as 1955 (Kraul Bat's old model)
(144378,0.964008,2.25,0,0),       -- as 6533 (Grubbis's old model)
(138637,0.441525,0.865306,0,0),   -- as 5985 (Deadly Cleft Scorpid's old model)
(138642,0.221983,0.50739,0,0),    -- as 6368 (Stolid Snapjaw's old model)
(145406,2,2.51,0,0);              -- as 14590 (Darkreaver's Fallen Charger's old model)

-- 2) Rank: Edwin VanCleef, Lord Roccor and Quartermaster Zigris are elite (1) on live, not rare elite (2).
UPDATE `creature_template` SET `Classification`=1 WHERE `entry` IN (639,9025,9736);

-- 3) Class (sets their base health and mana): live unit class.
UPDATE `creature_template` SET `unit_class`=8 WHERE `entry` IN (8138,247249);        -- Sul'lithuz Broodling, Felfire Imp: mage
UPDATE `creature_template` SET `unit_class`=1 WHERE `entry` IN (10516,247206,247996); -- The Unforgiven, Impaan, Clawbert: warrior
UPDATE `creature_template` SET `unit_class`=2 WHERE `entry` IN (247231,247234);       -- Unbound Spirit, Varrox Bleakhoof: paladin

-- 4) Health multiplier of two Forever creatures: Viktor the Vile 8 (ours 5), Thicket Stalker 4.6 (ours 3).
UPDATE `creature_template_difficulty` SET `HealthModifier`=8 WHERE `Entry`=256035 AND `DifficultyID`=0;
UPDATE `creature_template_difficulty` SET `HealthModifier`=4.6 WHERE `Entry`=271732 AND `DifficultyID`=0;
