-- Update the auto-updater include path after renaming sql/old/7 to sql/old/7.x.
-- Safe to run more than once: creates/updates the new path, then removes the old path.
-- This is a manual cross-database maintenance script and is not picked up by the
-- per-database sql/custom/<db> auto-updater folders.

START TRANSACTION;

INSERT INTO `auth`.`updates_include` (`path`, `state`)
VALUES ('$/sql/old/7.x/auth', 'ARCHIVED')
ON DUPLICATE KEY UPDATE `state` = 'ARCHIVED';
DELETE FROM `auth`.`updates_include` WHERE `path` = '$/sql/old/7/auth';

INSERT INTO `characters`.`updates_include` (`path`, `state`)
VALUES ('$/sql/old/7.x/characters', 'ARCHIVED')
ON DUPLICATE KEY UPDATE `state` = 'ARCHIVED';
DELETE FROM `characters`.`updates_include` WHERE `path` = '$/sql/old/7/characters';

INSERT INTO `hotfixes`.`updates_include` (`path`, `state`)
VALUES ('$/sql/old/7.x/hotfixes', 'ARCHIVED')
ON DUPLICATE KEY UPDATE `state` = 'ARCHIVED';
DELETE FROM `hotfixes`.`updates_include` WHERE `path` = '$/sql/old/7/hotfixes';

INSERT INTO `world`.`updates_include` (`path`, `state`)
VALUES ('$/sql/old/7.x/world', 'ARCHIVED')
ON DUPLICATE KEY UPDATE `state` = 'ARCHIVED';
DELETE FROM `world`.`updates_include` WHERE `path` = '$/sql/old/7/world';

COMMIT;

-- Verification: should return only the four 7.x paths.
SELECT 'auth' AS `db`, `path`, `state` FROM `auth`.`updates_include` WHERE `path` LIKE '$/sql/old/7%'
UNION ALL
SELECT 'characters' AS `db`, `path`, `state` FROM `characters`.`updates_include` WHERE `path` LIKE '$/sql/old/7%'
UNION ALL
SELECT 'hotfixes' AS `db`, `path`, `state` FROM `hotfixes`.`updates_include` WHERE `path` LIKE '$/sql/old/7%'
UNION ALL
SELECT 'world' AS `db`, `path`, `state` FROM `world`.`updates_include` WHERE `path` LIKE '$/sql/old/7%'
ORDER BY `db`, `path`;
