-- Update the auto-updater include path for world after renaming sql/old/7 to sql/old/7.x.
-- Safe to run more than once: creates/updates the new path, then removes the old path.
-- Picked up by the sql/custom/world/ auto-updater folder.

INSERT INTO `updates_include` (`path`, `state`)
VALUES ('$/sql/old/7.x/world', 'ARCHIVED')
ON DUPLICATE KEY UPDATE `state` = 'ARCHIVED';

DELETE FROM `updates_include` WHERE `path` = '$/sql/old/7/world';

-- Verification: should return only the 7.x world path.
SELECT `path`, `state` FROM `updates_include` WHERE `path` LIKE '$/sql/old/7%' ORDER BY `path`;
