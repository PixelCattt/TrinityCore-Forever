-- .go creature <spawnId>: teleport to the currently spawned creature.
-- .go creature spawn <spawnId>: teleport to the database spawn point with spawn ID #spawnId.
-- .go creature id <entry> [record]: teleport to the currently spawned creature for entry #entry.
-- .go creature spawn id <entry> [record]: teleport to the database spawn point for entry #entry.
-- The optional record is 1-based and sorted by spawn ID; it defaults to 1.
DELETE FROM `command` WHERE `name` IN ('go creature id', 'go creature spawn', 'go creature spawn id');
INSERT INTO `command` (`name`, `help`) VALUES
('go creature id', 'Syntax: .go creature id #entry [record]\r\n\r\nTeleport to a currently spawned creature for entry #entry on the current map.\r\nOptional [record] selects which live creature to teleport to (1-based, sorted by spawn ID; defaults to 1).'),
('go creature spawn', 'Syntax: .go creature spawn #spawnId\r\n\r\nTeleport to the database spawn point with spawn ID #spawnId.'),
('go creature spawn id', 'Syntax: .go creature spawn id #entry [record]\r\n\r\nTeleport to the database spawn point for creature entry #entry.\r\nOptional [record] selects which spawn point to teleport to (1-based, sorted by spawn ID; defaults to 1).');