-- Profession trainer prices and lists as live Forever. Safe to run again.
-- Live: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf trainers.
-- Live prices are read from the list price (Honored and above shows 90 %). Trainers no live player opened that charge the same
-- old price for the same recipe get the live price too (INFERRED: every trainer seen live charges one price per recipe).

-- 1) Prices.
UPDATE `trainer_spell` SET `MoneyCost`=10 WHERE `SpellId`=2018 AND `TrainerId` IN (293,1000514,1000957,1001241,1001383,1002998,1003136,1003174,1003478,1003557,1004258,1005511,1006299,1010266,1010276,1010277,1010278); -- Apprentice Blacksmith: live 10, ours [9] (seen at Alphonse Dumas, Dwukk, Karn Stonehoof, Snarl; same old price, not seen live: 514,957,1241,3136,3478,3557,4258,5511,6299,10266,10276,10277,10278)
UPDATE `trainer_spell` SET `MoneyCost`=5000 WHERE `SpellId`=3506 AND `TrainerId` IN (1002836,1003355,1004258); -- Green Iron Leggings: live 5000, ours [900] (seen at Brikk Keencraft, Saru Steelfury; same old price, not seen live: 4258)
UPDATE `trainer_spell` SET `MoneyCost`=1000 WHERE `SpellId`=3774 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Green Leather Belt: live 1000, ours [2500] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=1200 WHERE `SpellId`=3776 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Green Leather Bracers: live 1200, ours [2800] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=2000 WHERE `SpellId`=6661 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Barbaric Harness: live 2000, ours [2800] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=1000 WHERE `SpellId`=7147 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Guardian Pants: live 1000, ours [2500] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=1200 WHERE `SpellId`=7151 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Barbaric Shoulders: live 1200, ours [2500] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=2400 WHERE `SpellId`=7156 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Guardian Gloves: live 2400, ours [2800] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=1500 WHERE `SpellId`=9196 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Dusky Leather Armor: live 1500, ours [2500] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=2000 WHERE `SpellId`=9198 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Frost Leather Cloak: live 2000, ours [2800] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=2000 WHERE `SpellId`=9201 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Dusky Bracers: live 2000, ours [2800] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=2500 WHERE `SpellId`=9206 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Dusky Belt: live 2500, ours [2800] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=15000 WHERE `SpellId`=10011 AND `TrainerId` IN (1007231,1007232,1011146,1011178); -- Blight: live 15000, ours [10000] (seen at Borgosh Corebender; same old price, not seen live: 7231,7232,11146)
UPDATE `trainer_spell` SET `MoneyCost`=15000 WHERE `SpellId`=10015 AND `TrainerId` IN (1007231,1007232,1011146,1011178); -- Truesilver Champion: live 15000, ours [10000] (seen at Borgosh Corebender; same old price, not seen live: 7231,7232,11146)
UPDATE `trainer_spell` SET `MoneyCost`=2000 WHERE `SpellId`=10482 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Cured Thick Hide: live 2000, ours [2800] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=2000 WHERE `SpellId`=10487 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Thick Armor Kit: live 2000, ours [3500] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=3000 WHERE `SpellId`=10499 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Nightscape Tunic: live 3000, ours [3500] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=3000 WHERE `SpellId`=10507 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Nightscape Headband: live 3000, ours [3500] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=3000 WHERE `SpellId`=10511 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Turtle Scale Breastplate: live 3000, ours [4000] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=3500 WHERE `SpellId`=10518 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Turtle Scale Bracers: live 3500, ours [4000] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=4000 WHERE `SpellId`=10548 AND `TrainerId` IN (1011097,1011098); -- Nightscape Pants: live 4000, ours [4600] (seen at Drakk Stonehand, Hahrana Ironhide)
UPDATE `trainer_spell` SET `MoneyCost`=4000 WHERE `SpellId`=10552 AND `TrainerId` IN (1011097,1011098); -- Turtle Scale Helm: live 4000, ours [4300] (seen at Drakk Stonehand, Hahrana Ironhide)
UPDATE `trainer_spell` SET `MoneyCost`=4500 WHERE `SpellId`=10556 AND `TrainerId` IN (1011097,1011098); -- Turtle Scale Leggings: live 4500, ours [4600] (seen at Drakk Stonehand, Hahrana Ironhide)
UPDATE `trainer_spell` SET `MoneyCost`=4500 WHERE `SpellId`=10558 AND `TrainerId` IN (1011097,1011098); -- Nightscape Boots: live 4500, ours [4600] (seen at Drakk Stonehand, Hahrana Ironhide)
UPDATE `trainer_spell` SET `MoneyCost`=12000 WHERE `SpellId`=11465 AND `TrainerId` IN (1001386,1007948); -- Elixir of Greater Intellect: live 12000, ours [18000] (seen at Master Mycologist Shurome; same old price, not seen live: 7948)
UPDATE `trainer_spell` SET `MoneyCost`=12000 WHERE `SpellId`=11467 AND `TrainerId` IN (1001386,1007948); -- Elixir of Greater Agility: live 12000, ours [18000] (seen at Master Mycologist Shurome; same old price, not seen live: 7948)
UPDATE `trainer_spell` SET `MoneyCost`=3600 WHERE `SpellId`=14930 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Quickdraw Quiver: live 3600, ours [4000] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=3600 WHERE `SpellId`=14932 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Thick Leather Ammo Pouch: live 3600, ours [4000] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=5000 WHERE `SpellId`=19047 AND `TrainerId` IN (1011097,1011098); -- Cured Rugged Hide: live 5000, ours [4300] (seen at Drakk Stonehand, Hahrana Ironhide)
UPDATE `trainer_spell` SET `MoneyCost`=5000 WHERE `SpellId`=19058 AND `TrainerId` IN (1011097,1011098); -- Rugged Armor Kit: live 5000, ours [4300] (seen at Drakk Stonehand, Hahrana Ironhide)
UPDATE `trainer_spell` SET `MoneyCost`=4000 WHERE `SpellId`=20650 AND `TrainerId` IN (1003007,1004212,1011097,1011098); -- Thick Leather: live 4000, ours [2800] (seen at Drakk Stonehand, Hahrana Ironhide, Telonis, Una)
UPDATE `trainer_spell` SET `MoneyCost`=5000 WHERE `SpellId`=22331 AND `TrainerId` IN (1011097,1011098); -- Rugged Leather: live 5000, ours [4300] (seen at Drakk Stonehand, Hahrana Ironhide)

-- 2) Drakk Stonehand (Aerie Peak leatherworking) also teaches these on live; copied from Hahrana Ironhide's rows (same prices live).
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011097 AND `SpellId` IN (1229432,1255075,1255076,1255077,1255078,1255079,1255080,1255081,1255143,1255144,1255145,1255146);
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`)
SELECT 1011097,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,0 FROM `trainer_spell` WHERE `TrainerId`=1011098 AND `SpellId` IN (1229432,1255075,1255076,1255077,1255078,1255079,1255080,1255081,1255143,1255144,1255145,1255146); -- Camp Tent, Mender's Leather Belt, Skycaller's Leather Belt, Skirmisher's Leather Belt, Warden's Leather Belt, Stalker's Leather Belt, Skulker's Leather Belt, Prowler's Leather Belt, Moonglow Boots, Murloc Scale Shoes, Dark Leather Boots, Black Whelp Slippers

-- 3) Expert Leatherworking needs skill 100 (not 125) at Drakk Stonehand and Hahrana Ironhide on live (Una and Telonis stay 125, as live).
UPDATE `trainer_spell` SET `ReqSkillRank`=100 WHERE `SpellId`=3811 AND `TrainerId` IN (1011097,1011098);
