-- Update the auto-updater include path for auth after renaming sql/old/7 to sql/old/7.x.
-- Safe to run more than once: creates/updates the new path, then removes the old path.
-- Picked up by the sql/custom/auth/ auto-updater folder.

INSERT INTO `updates_include` (`path`, `state`)
VALUES ('$/sql/old/7.x/auth', 'ARCHIVED')
ON DUPLICATE KEY UPDATE `state` = 'ARCHIVED';

DELETE FROM `updates_include` WHERE `path` = '$/sql/old/7/auth';

-- Verification: should return only the 7.x auth path.
SELECT `path`, `state` FROM `updates_include` WHERE `path` LIKE '$/sql/old/7%' ORDER BY `path`;
