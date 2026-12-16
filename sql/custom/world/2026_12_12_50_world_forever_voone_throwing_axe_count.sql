-- War Master Voone 9237 (Lower Blackrock Spire): the VMaNGOS 1.12 row gives 50-199 Flightblade Throwing Axes 13173. In 1.12 thrown
-- weapons stacked to 200; in this client the axe stacks to 1 (thrown weapons are single items, like Heavy Throwing Dagger 3108), so
-- the loot window filled with one axe per slot (9 seen). One axe, as the client item allows.
UPDATE `creature_loot_template` SET `MinCount`=1, `MaxCount`=1
 WHERE `Entry`=9237 AND `ItemType`=0 AND `Item`=13173 AND `MinCount`=50 AND `MaxCount`=199;
