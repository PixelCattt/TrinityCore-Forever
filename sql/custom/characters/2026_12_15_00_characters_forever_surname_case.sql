-- Surnames are title case, like character names: first letter upper case, the rest lower case ("BEar" -> "Bear").
-- Source: Blizzard formats every character name this way whatever is typed, and the core already does it for the
-- name (normalizePlayerName); the surname chosen at creation, rename, customize and faction change now follows the
-- same rule (normalizeSurname). This fixes the surnames saved as typed before that.
-- Safe to run twice: a second run matches no rows.
UPDATE `characters`
SET `surname` = CONCAT(UPPER(LEFT(TRIM(`surname`), 1)), LOWER(SUBSTRING(TRIM(`surname`), 2)))
WHERE `surname` <> ''
  AND BINARY `surname` <> BINARY CONCAT(UPPER(LEFT(TRIM(`surname`), 1)), LOWER(SUBSTRING(TRIM(`surname`), 2)));
