-- WoW Forever: follow-up to 2026_12_11_53 and 2026_12_11_54 after their dev run (12 Dec).
-- 1) The givers whose greeting menus came with 2026_12_11_54 lacked the gossip flag (npcflag 0x1), so players' clients asked
--    only for the quest list and never saw the menu (Leonid, who offers nothing to most players, did not answer at all). Live
--    lists them all as "Gossip" (EG Link npcs.json interactions, CC BY 4.0, github.com/JIVESCORP/eg-link-output-wowf), except
--    Krom'rosh, last seen in build 71037 without it; live still sent his greeting text, so he gets the flag too.
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (268,3608,4453,5819,11188,256222,256418,267008);
-- 2) The writs' live reward spell 1334692 (2026_12_11_53) is not on our server (live push 114518 is not imported), so each
--    writ logged "spell does not exist". Taken out until that push is in.
UPDATE `quest_template` SET `RewardSpell`=0 WHERE `RewardSpell`=1334692 AND `LogTitle` LIKE 'Craftsman%Writ%';
-- Safe to run again.
