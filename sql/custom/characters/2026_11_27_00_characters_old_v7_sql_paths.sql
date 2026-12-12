-- Update the auto-updater include path for characters after renaming sql/old/7 to sql/old/7.x.
-- Safe to run more than once: creates/updates the new path, then removes the old path.
-- Picked up by the sql/custom/characters/ auto-updater folder.

INSERT INTO `updates_include` (`path`, `state`)
VALUES ('$/sql/old/7.x/characters', 'ARCHIVED')
ON DUPLICATE KEY UPDATE `state` = 'ARCHIVED';

DELETE FROM `updates_include` WHERE `path` = '$/sql/old/7/characters';

-- Verification: should return only the 7.x characters path.
SELECT `path`, `state` FROM `updates_include` WHERE `path` LIKE '$/sql/old/7%' ORDER BY `path`;
