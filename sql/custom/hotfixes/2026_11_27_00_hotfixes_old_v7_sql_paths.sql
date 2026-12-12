-- Update the auto-updater include path for hotfixes after renaming sql/old/7 to sql/old/7.x.
-- Safe to run more than once: creates/updates the new path, then removes the old path.
-- Picked up by the sql/custom/hotfixes/ auto-updater folder.

INSERT INTO `updates_include` (`path`, `state`)
VALUES ('$/sql/old/7.x/hotfixes', 'ARCHIVED')
ON DUPLICATE KEY UPDATE `state` = 'ARCHIVED';

DELETE FROM `updates_include` WHERE `path` = '$/sql/old/7/hotfixes';

-- Verification: should return only the 7.x hotfixes path.
SELECT `path`, `state` FROM `updates_include` WHERE `path` LIKE '$/sql/old/7%' ORDER BY `path`;
