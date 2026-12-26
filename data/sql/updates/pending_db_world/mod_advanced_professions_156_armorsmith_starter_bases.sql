-- Бронник: чертежи стартовых основ у торговцев и в сундуках первой ступени (#314)
-- Продавцы - торговцы всех товаров первой ступени и бронники начальных городов.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190163, 'Recipe: Unadorned Chain Bracers'),
(190164, 'Recipe: Unadorned Chain Gloves'),
(190165, 'Recipe: Unadorned Chain Belt'),
(190166, 'Recipe: Large Wooden Shield');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY);
INSERT INTO `ap_tmp_seller`
SELECT `entry` FROM `npc_vendor` WHERE `item` = 190018
UNION SELECT `entry` FROM `npc_vendor` WHERE `item` = 190129 AND `entry` IN (5164, 7230, 11177);
DELETE FROM `npc_vendor` WHERE `item` BETWEEN 190163 AND 190166;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, b.`item`, 0, 0, 0, 0 FROM `ap_tmp_seller` s JOIN `ap_tmp_blueprint` b;
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN 1899001 AND 1899011 AND `Item` BETWEEN 190163 AND 190166;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 1899001, b.`item`, 0, 0, 0, 1, 1, 1, 1, b.`comment` FROM `ap_tmp_blueprint` b;
DROP TEMPORARY TABLE `ap_tmp_seller`;
DROP TEMPORARY TABLE `ap_tmp_blueprint`;
