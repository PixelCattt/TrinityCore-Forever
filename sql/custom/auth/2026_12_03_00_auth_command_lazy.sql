-- .lazy [dps|tank|heal] (src/modules/LazyKey, built with -DBUILD_LAZY_KEY=1): every player may use the one-button rotation.
-- 1005 = Command: lazy (RBAC_PERM_COMMAND_LAZY), 195 = Role: Player. Safe to run again; harmless without the module.
INSERT IGNORE INTO `rbac_permissions` (`id`, `name`) VALUES (1005, 'Command: lazy');
INSERT IGNORE INTO `rbac_linked_permissions` (`id`, `linkedId`) VALUES (195, 1005);
