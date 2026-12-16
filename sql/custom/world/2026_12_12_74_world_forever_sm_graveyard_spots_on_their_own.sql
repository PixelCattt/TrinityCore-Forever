-- Takes back the mother pool of 2026_12_12_73. Each of the seven Scarlet Monastery Graveyard spots (pools 18901-18907) holds a
-- normal mob (chance 0) and the three rares at 2% each: with the PoolMgr fix the spot rolls its rare at 6% and the normal mob
-- stands there otherwise. Under one mother pool (max 1) only one of the seven spots spawned anything, so six normal mobs went
-- missing. The spots roll on their own again, as in TrinityCore. Safe to run more than once.
DELETE FROM `pool_members` WHERE `type`=2 AND `poolSpawnId`=48192000;
DELETE FROM `pool_template` WHERE `entry`=48192000;
