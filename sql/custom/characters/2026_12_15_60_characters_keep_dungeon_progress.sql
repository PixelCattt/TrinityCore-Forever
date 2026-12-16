-- Instance.KeepDungeonProgress (worldserver.conf, off by default): dungeons without a reset schedule (the Classic 5-man dungeons)
-- keep their instance, boss states and dead creatures (respawn table) across a server shutdown or restart.
-- With the option off the worldserver empties both tables at startup. Safe to run again.
CREATE TABLE IF NOT EXISTS `instance_dungeon_progress` (
  `instanceId` int unsigned NOT NULL,
  `mapId` int unsigned NOT NULL,
  `difficulty` tinyint unsigned NOT NULL DEFAULT '0',
  `data` text NOT NULL COMMENT 'InstanceScript save data (boss states, script values)',
  `savedTime` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`instanceId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='dungeon instances kept over a restart (Instance.KeepDungeonProgress)';

CREATE TABLE IF NOT EXISTS `instance_dungeon_progress_owner` (
  `guid` bigint unsigned NOT NULL COMMENT 'characters.guid',
  `mapId` int unsigned NOT NULL,
  `instanceId` int unsigned NOT NULL COMMENT 'instance_dungeon_progress.instanceId',
  PRIMARY KEY (`guid`,`mapId`),
  KEY `idx_instance` (`instanceId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='kept dungeon instance each character was last in, per map';
