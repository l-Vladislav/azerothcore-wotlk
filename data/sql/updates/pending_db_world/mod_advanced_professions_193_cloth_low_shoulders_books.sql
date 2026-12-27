-- Книги эскизов Портного: ткань 1-35, наплечники
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 6395 AND `stat_type2` = 7 AND `stat_value2` = 2;
UPDATE `item_template` SET `stat_value1` = 7 WHERE `entry` = 4718 AND `stat_type1` = 5 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 13103 AND `stat_type1` = 7 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 13103 AND `stat_type2` = 6 AND `stat_value2` = 6;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1972720, 1972760, 1972790, 1972840, 1972850);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1972720, 197272, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Magician''s Mantle'),
(1972720, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1972720, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1972760, 197276, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Death Speaker Mantle'),
(1972760, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1972760, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1972790, 197279, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Bloodmage Mantle'),
(1972790, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1972790, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1972840, 197284, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Mantle of Doan'),
(1972840, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1972840, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1972850, 197285, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Pads of the Venom Spider'),
(1972850, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1972850, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1972850, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(12998, 197272, 'Recipe: Magician''s Mantle'),
(4661, 197273, 'Recipe: Bright Mantle'),
(14378, 197274, 'Recipe: Sanguine Mantle'),
(6395, 197275, 'Recipe: Silver-thread Amice'),
(6685, 197276, 'Recipe: Death Speaker Mantle'),
(14397, 197277, 'Recipe: Resilient Mantle'),
(4718, 197278, 'Recipe: Nightsky Mantle'),
(7684, 197279, 'Recipe: Bloodmage Mantle'),
(7057, 197280, 'Recipe: Green Silken Shoulders'),
(14412, 197281, 'Recipe: Stonecloth Epaulets'),
(7059, 197282, 'Recipe: Crimson Silk Shoulders'),
(7060, 197283, 'Recipe: Azure Shoulders'),
(7712, 197284, 'Recipe: Mantle of Doan'),
(13103, 197285, 'Recipe: Pads of the Venom Spider'),
(4729, 197286, 'Recipe: Aurora Mantle');

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_share`;
CREATE TEMPORARY TABLE `ap_tmp_share` (`tbl` varchar(16), `Entry` int unsigned, `Item` int unsigned, `share` float);
INSERT INTO `ap_tmp_share`
SELECT 'creature', o.`Entry`, o.`Item`, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`)
FROM `creature_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
WHERE o.`Item` IN (SELECT `original` FROM `ap_tmp_single`) AND o.`Reference` = 0;
INSERT INTO `ap_tmp_share`
SELECT 'reference', o.`Entry`, o.`Item`, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`)
FROM `reference_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
WHERE o.`Item` IN (SELECT `original` FROM `ap_tmp_single`) AND o.`Reference` = 0;

UPDATE `creature_loot_template` o
JOIN `ap_tmp_share` s ON s.`tbl` = 'creature' AND s.`Entry` = o.`Entry` AND s.`Item` = o.`Item`
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book` * 10, o.`Reference` = b.`book` * 10, o.`Comment` = CONCAT(b.`comment`, ' and materials')
WHERE o.`Reference` = 0 AND s.`share` >= 4;
UPDATE `reference_loot_template` o
JOIN `ap_tmp_share` s ON s.`tbl` = 'reference' AND s.`Entry` = o.`Entry` AND s.`Item` = o.`Item`
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book` * 10, o.`Reference` = b.`book` * 10, o.`Comment` = CONCAT(b.`comment`, ' and materials')
WHERE o.`Reference` = 0 AND s.`share` >= 4;
UPDATE `creature_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `reference_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `gameobject_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `item_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `pickpocketing_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `fishing_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_share`;
DROP TEMPORARY TABLE `ap_tmp_single`;

-- Оригинал со случайным суффиксом: шанс делится поровну между книгами его копий.
-- Доля в группе с равными шансами записывается явным шансом.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book`;
CREATE TEMPORARY TABLE `ap_tmp_book` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_book` VALUES
(10287, 197287, 'Recipe: Greenweave Mantle of the Whale'),
(10287, 197288, 'Recipe: Greenweave Mantle of the Eagle'),
(10287, 197289, 'Recipe: Greenweave Mantle of the Owl'),
(9796, 197290, 'Recipe: Ivycloth Mantle of Intellect'),
(9796, 197291, 'Recipe: Ivycloth Mantle of the Eagle'),
(9796, 197292, 'Recipe: Ivycloth Mantle of the Owl'),
(14182, 197293, 'Recipe: Watcher''s Mantle of Intellect'),
(14182, 197294, 'Recipe: Watcher''s Mantle of the Eagle'),
(14182, 197295, 'Recipe: Watcher''s Mantle of the Owl'),
(14186, 197296, 'Recipe: Raincaller Mantle of Intellect'),
(14186, 197297, 'Recipe: Raincaller Mantle of the Whale'),
(14186, 197298, 'Recipe: Raincaller Mantle of the Eagle'),
(6617, 197299, 'Recipe: Sage''s Mantle of the Wolf'),
(6617, 197300, 'Recipe: Sage''s Mantle of Intellect'),
(6617, 197301, 'Recipe: Sage''s Mantle of the Owl'),
(9824, 197302, 'Recipe: Durable Shoulders of the Whale'),
(9824, 197303, 'Recipe: Durable Shoulders of the Eagle'),
(9824, 197304, 'Recipe: Durable Shoulders of the Owl'),
(7367, 197305, 'Recipe: Elder''s Mantle of the Whale'),
(7367, 197306, 'Recipe: Elder''s Mantle of the Eagle'),
(7367, 197307, 'Recipe: Elder''s Mantle of the Owl'),
(14201, 197308, 'Recipe: Thistlefur Mantle of the Wolf'),
(14201, 197309, 'Recipe: Thistlefur Mantle of the Whale'),
(14201, 197310, 'Recipe: Thistlefur Mantle of Stamina'),
(14212, 197311, 'Recipe: Vital Shoulders of the Wolf'),
(14212, 197312, 'Recipe: Vital Shoulders of the Whale'),
(14212, 197313, 'Recipe: Vital Shoulders of the Owl'),
(9850, 197314, 'Recipe: Conjurer''s Mantle of the Wolf'),
(9850, 197315, 'Recipe: Conjurer''s Mantle of Intellect'),
(9850, 197316, 'Recipe: Conjurer''s Mantle of the Eagle'),
(7435, 197317, 'Recipe: Twilight Mantle of the Wolf'),
(7435, 197318, 'Recipe: Twilight Mantle of the Eagle'),
(7435, 197319, 'Recipe: Twilight Mantle of Arcane Wrath'),
(14223, 197320, 'Recipe: Geomancer''s Spaulders of the Wolf'),
(14223, 197321, 'Recipe: Geomancer''s Spaulders of the Whale'),
(14223, 197322, 'Recipe: Geomancer''s Spaulders of the Owl'),
(14232, 197323, 'Recipe: Embersilk Mantle of the Wolf'),
(14232, 197324, 'Recipe: Embersilk Mantle of the Whale'),
(14232, 197325, 'Recipe: Embersilk Mantle of Shadow Wrath');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (10287, 9796, 14182, 14186, 6617, 9824, 7367, 14201, 14212, 9850, 7435, 14223, 14232) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
