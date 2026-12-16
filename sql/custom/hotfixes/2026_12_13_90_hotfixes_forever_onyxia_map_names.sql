-- Onyxia's Lair map name in every client language. 2026_12_10_61 hotfixes the `map` row of 249 (live 71346 values) with only the
-- English name, so a Russian, German, French... client showed "Onyxia's Lair" in English in the Group Finder and the raid
-- lists (GitHub #53). The localized names are the client's own.
DELETE FROM `map_locale` WHERE `ID` = 249 AND `VerifiedBuild` = 71346;
INSERT INTO `map_locale` (`ID`,`locale`,`MapName_lang`,`MapDescription0_lang`,`MapDescription1_lang`,`PvpShortDescription_lang`,`PvpLongDescription_lang`,`VerifiedBuild`) VALUES
(249,'deDE','Onyxias Hort','','','','',71346),
(249,'esES','Guarida de Onyxia','','','','',71346),
(249,'esMX','Guarida de Onyxia','','','','',71346),
(249,'frFR','Repaire d''Onyxia','','','','',71346),
(249,'itIT','Covo di Onyxia','','','','',71346),
(249,'koKR','오닉시아의 둥지','','','','',71346),
(249,'ptBR','Covil da Onyxia','','','','',71346),
(249,'ruRU','Логово Ониксии','','','','',71346),
(249,'zhCN','奥妮克希亚的巢穴','','','','',71346),
(249,'zhTW','奧妮克希亞的巢穴','','','','',71346);
