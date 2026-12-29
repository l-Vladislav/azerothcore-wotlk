-- Бот аукциона: основы, сломанные основы и вещи с NPC (#461)
-- Номер 912: файл применяется после миграций, которые заполняют рецепты и предметы.
-- Таблицы модуля mod-ah-bot-plus.
CREATE TABLE IF NOT EXISTS `mod_auctionhousebot_listing_group` (
  `id` tinyint unsigned NOT NULL,
  `name` varchar(64) NOT NULL DEFAULT '',
  `max_auctions` int unsigned NOT NULL DEFAULT 0 COMMENT 'Simultaneous auctions per auction house',
  `price_multiplier_min` float NOT NULL DEFAULT 1,
  `price_multiplier_max` float NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mod_auctionhousebot_listing_item` (
  `item` int unsigned NOT NULL,
  `group_id` tinyint unsigned NOT NULL,
  `cost_id` int unsigned NOT NULL COMMENT 'mod_auctionhousebot_listing_cost.cost_id',
  PRIMARY KEY (`item`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mod_auctionhousebot_listing_cost` (
  `cost_id` int unsigned NOT NULL,
  `material` int unsigned NOT NULL,
  `count` float NOT NULL DEFAULT 1,
  PRIMARY KEY (`cost_id`, `material`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `mod_auctionhousebot_listing_group` WHERE `id` BETWEEN 1 AND 5;
INSERT INTO `mod_auctionhousebot_listing_group` (`id`, `name`, `max_auctions`, `price_multiplier_min`, `price_multiplier_max`) VALUES
(1, 'Основы', 50, 1.5, 2),
(2, 'Сломанные основы', 10, 3, 3.5),
(3, 'Вещи с NPC, белые', 20, 1.5, 2),
(4, 'Вещи с NPC, зеленые', 12, 3, 4),
(5, 'Вещи с NPC, синие', 2, 6, 8);

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_base`;
CREATE TEMPORARY TABLE `ap_tmp_base` (`recipe` int unsigned PRIMARY KEY, `skill` int unsigned, `item` int unsigned, `ilvl` int unsigned);
INSERT INTO `ap_tmp_base`
SELECT r.`id`, r.`req_skill`, x.`result_entry`, i.`ItemLevel`
FROM `ap_recipe` r
JOIN `ap_recipe_result` x ON x.`recipe_id` = r.`id` AND x.`quality` = r.`quality_min`
JOIN `item_template` i ON i.`entry` = x.`result_entry`
WHERE r.`enabled` = 1 AND r.`slots_enabled` = 1 AND r.`acquire` = 'forge';

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_tier`;
CREATE TEMPORARY TABLE `ap_tmp_tier` (`skill` int unsigned PRIMARY KEY, `ilvl` int unsigned, `bases` int unsigned);
INSERT INTO `ap_tmp_tier` SELECT `skill`, IF(`skill` = 0, 0, MIN(`ilvl`)), COUNT(*) FROM `ap_tmp_base` GROUP BY `skill`;

-- Стоимость: набор материалов основы, для остальных вещей - средний набор основ ступени (`cost_id` равен навыку).
DELETE FROM `mod_auctionhousebot_listing_cost`;
INSERT INTO `mod_auctionhousebot_listing_cost` (`cost_id`, `material`, `count`)
SELECT b.`recipe`, m.`item_entry`, SUM(m.`count`)
FROM `ap_tmp_base` b JOIN `ap_recipe_item` m ON m.`recipe_id` = b.`recipe`
GROUP BY b.`recipe`, m.`item_entry`;
INSERT INTO `mod_auctionhousebot_listing_cost` (`cost_id`, `material`, `count`)
SELECT b.`skill`, m.`item_entry`, SUM(m.`count`) / MAX(t.`bases`)
FROM `ap_tmp_base` b JOIN `ap_tmp_tier` t ON t.`skill` = b.`skill` JOIN `ap_recipe_item` m ON m.`recipe_id` = b.`recipe`
GROUP BY b.`skill`, m.`item_entry`;

DELETE FROM `mod_auctionhousebot_listing_item`;
INSERT INTO `mod_auctionhousebot_listing_item` (`item`, `group_id`, `cost_id`)
SELECT b.`item`, 1, b.`recipe`
FROM `ap_tmp_base` b JOIN `item_template` i ON i.`entry` = b.`item`
WHERE i.`bonding` NOT IN (1, 4, 5);

INSERT INTO `mod_auctionhousebot_listing_item` (`item`, `group_id`, `cost_id`)
SELECT i.`entry`, 2, MAX(t.`skill`)
FROM `ap_recipe` r
JOIN `ap_recipe_result` x ON x.`recipe_id` = r.`id`
JOIN `item_template` i ON i.`entry` = x.`result_entry`
JOIN `ap_tmp_tier` t ON t.`ilvl` <= i.`ItemLevel`
WHERE r.`enabled` = 1 AND r.`acquire` = 'drop' AND i.`bonding` NOT IN (1, 4, 5)
GROUP BY i.`entry`;

INSERT INTO `mod_auctionhousebot_listing_item` (`item`, `group_id`, `cost_id`)
SELECT i.`entry`, i.`Quality` + 2, MAX(t.`skill`)
FROM `worn_drop_item` w
JOIN `item_template` i ON i.`entry` = w.`item_entry`
JOIN `ap_tmp_tier` t ON t.`ilvl` <= i.`ItemLevel`
WHERE i.`Quality` BETWEEN 1 AND 3 AND w.`band` BETWEEN 5 AND 59 AND i.`bonding` NOT IN (1, 4, 5)
GROUP BY i.`entry`, i.`Quality`;

DROP TEMPORARY TABLE `ap_tmp_base`;
DROP TEMPORARY TABLE `ap_tmp_tier`;
