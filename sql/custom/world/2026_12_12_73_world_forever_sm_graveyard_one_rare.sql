-- Scarlet Monastery Graveyard: Azshir 6490, Fallen Champion 6488 and Ironspine 6489 share seven spots (pools 18901-18907, each
-- spot one of the three at 2%). The seven spots rolled on their own, so one run could hold several rares (Discord 12-12: three
-- in one run). One mother pool over the seven spots: at most one spot rolls, so at most one rare per run, as on live.
-- Pairs with the PoolMgr fix (a chanced member comes out of its roll or not at all). Safe to run more than once.
DELETE FROM `pool_members` WHERE `type`=2 AND `poolSpawnId`=48192000;
DELETE FROM `pool_template` WHERE `entry`=48192000;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES
(48192000,1,'Scarlet Monastery Graveyard - one rare spot per run');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES
(2,18901,48192000,0,'Graveyard Random Rare Boss spawn 1'),
(2,18902,48192000,0,'Graveyard Random Rare Boss spawn 2'),
(2,18903,48192000,0,'Graveyard Random Rare Boss spawn 3'),
(2,18904,48192000,0,'Graveyard Random Rare Boss spawn 4'),
(2,18905,48192000,0,'Graveyard Random Rare Boss spawn 5'),
(2,18906,48192000,0,'Graveyard Random Rare Boss spawn 6'),
(2,18907,48192000,0,'Graveyard Random Rare Boss spawn 7');
