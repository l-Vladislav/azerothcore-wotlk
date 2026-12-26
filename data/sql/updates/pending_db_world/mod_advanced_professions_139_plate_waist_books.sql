-- Книги эскизов лат Бронника: пояс
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value1` = 11 WHERE `entry` = 8159 AND `stat_type1` = 4 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 8159 AND `stat_type2` = 7 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 13145 AND `stat_type2` = 7 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 13145 AND `stat_type3` = 6 AND `stat_value3` = 5;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14847 AND `stat_type2` = 7 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 14856 AND `stat_type1` = 6 AND `stat_value1` = 9;
UPDATE `item_template` SET `stat_value3` = 12 WHERE `entry` = 13077 AND `stat_type3` = 6 AND `stat_value3` = 10;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14864 AND `stat_type2` = 7 AND `stat_value2` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1935260, 1935370, 1935420);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1935260, 193526, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Enormous Ogre Belt'),
(1935260, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1935260, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1935260, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1935370, 193537, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Girdle of Uther'),
(1935370, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1935370, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1935420, 193542, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Unmelting Ice Girdle'),
(1935420, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1935420, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1935420, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1935420, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8159, 193525, 'Recipe: Jouster''s Girdle'),
(13145, 193526, 'Recipe: Enormous Ogre Belt'),
(14827, 193527, 'Recipe: Symbolic Belt'),
(8140, 193528, 'Recipe: Chromite Girdle'),
(14838, 193529, 'Recipe: Tyrant''s Belt'),
(8277, 193530, 'Recipe: Valorous Girdle'),
(14847, 193531, 'Recipe: Sunscale Belt'),
(12406, 193532, 'Recipe: Thorium Belt'),
(8315, 193533, 'Recipe: Alabaster Plate Girdle'),
(12424, 193534, 'Recipe: Imperial Plate Belt'),
(14856, 193535, 'Recipe: Vanguard Girdle'),
(10370, 193536, 'Recipe: Imbued Plate Girdle'),
(13077, 193537, 'Recipe: Girdle of Uther'),
(19051, 193538, 'Recipe: Girdle of the Dawn'),
(14864, 193539, 'Recipe: Warleader''s Belt'),
(22197, 193540, 'Recipe: Heavy Obsidian Belt'),
(22764, 193541, 'Recipe: Ironvine Belt'),
(18547, 193542, 'Recipe: Unmelting Ice Girdle');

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
(14898, 193543, 'Recipe: Saltstone Girdle of the Gorilla'),
(14898, 193544, 'Recipe: Saltstone Girdle of the Monkey'),
(14898, 193545, 'Recipe: Saltstone Girdle of the Tiger'),
(9288, 193546, 'Recipe: Field Plate Girdle of the Monkey'),
(9288, 193547, 'Recipe: Field Plate Girdle of the Tiger'),
(9288, 193548, 'Recipe: Field Plate Girdle of the Eagle'),
(9968, 193549, 'Recipe: Embossed Plate Girdle of the Tiger'),
(9968, 193550, 'Recipe: Embossed Plate Girdle of the Gorilla'),
(9968, 193551, 'Recipe: Embossed Plate Girdle of the Whale'),
(14943, 193552, 'Recipe: Warbringer''s Belt of the Eagle'),
(14943, 193553, 'Recipe: Warbringer''s Belt of the Boar'),
(14943, 193554, 'Recipe: Warbringer''s Belt of the Monkey'),
(14906, 193555, 'Recipe: Brutish Belt of the Whale'),
(14906, 193556, 'Recipe: Brutish Belt of the Eagle'),
(14906, 193557, 'Recipe: Brutish Belt of the Gorilla'),
(10088, 193558, 'Recipe: Gothic Plate Girdle of the Boar'),
(10088, 193559, 'Recipe: Gothic Plate Girdle of the Bear'),
(10088, 193560, 'Recipe: Gothic Plate Girdle of the Whale'),
(14950, 193561, 'Recipe: Bloodforged Belt of the Whale'),
(14950, 193562, 'Recipe: Bloodforged Belt of the Eagle'),
(14950, 193563, 'Recipe: Bloodforged Belt of the Tiger'),
(14918, 193564, 'Recipe: Jade Belt of the Boar'),
(14918, 193565, 'Recipe: Jade Belt of the Monkey'),
(14918, 193566, 'Recipe: Jade Belt of the Whale'),
(10206, 193567, 'Recipe: Overlord''s Girdle of the Tiger'),
(10206, 193568, 'Recipe: Overlord''s Girdle of the Monkey'),
(10206, 193569, 'Recipe: Overlord''s Girdle of the Eagle'),
(10130, 193570, 'Recipe: Revenant Girdle of the Gorilla'),
(10130, 193571, 'Recipe: Revenant Girdle of Strength'),
(10130, 193572, 'Recipe: Revenant Girdle of the Eagle'),
(10243, 193573, 'Recipe: Heavy Lamellar Girdle of Strength'),
(10243, 193574, 'Recipe: Heavy Lamellar Girdle of the Monkey'),
(10243, 193575, 'Recipe: Heavy Lamellar Girdle of the Tiger'),
(14960, 193576, 'Recipe: High Chief''s Belt of Strength'),
(14960, 193577, 'Recipe: High Chief''s Belt of the Boar'),
(14960, 193578, 'Recipe: High Chief''s Belt of the Monkey'),
(10788, 193579, 'Recipe: Atal''ai Girdle of the Whale'),
(10788, 193580, 'Recipe: Atal''ai Girdle of the Boar'),
(10788, 193581, 'Recipe: Atal''ai Girdle of the Eagle'),
(14927, 193582, 'Recipe: Lofty Belt of the Gorilla'),
(14927, 193583, 'Recipe: Lofty Belt of the Boar'),
(14927, 193584, 'Recipe: Lofty Belt of the Whale'),
(10166, 193585, 'Recipe: Templar Girdle of the Bear'),
(10166, 193586, 'Recipe: Templar Girdle of the Monkey'),
(10166, 193587, 'Recipe: Templar Girdle of the Tiger'),
(10278, 193588, 'Recipe: Emerald Girdle of the Gorilla'),
(10278, 193589, 'Recipe: Emerald Girdle of the Monkey'),
(10278, 193590, 'Recipe: Emerald Girdle of the Eagle'),
(14968, 193591, 'Recipe: Glorious Belt of the Eagle'),
(14968, 193592, 'Recipe: Glorious Belt of the Boar'),
(14968, 193593, 'Recipe: Glorious Belt of the Whale'),
(14934, 193594, 'Recipe: Heroic Girdle of the Gorilla'),
(14934, 193595, 'Recipe: Heroic Girdle of the Whale'),
(14934, 193596, 'Recipe: Heroic Girdle of the Tiger'),
(10381, 193597, 'Recipe: Commander''s Girdle of the Gorilla'),
(10381, 193598, 'Recipe: Commander''s Girdle of the Whale'),
(10381, 193599, 'Recipe: Commander''s Girdle of the Boar'),
(14977, 193600, 'Recipe: Exalted Girdle of the Monkey'),
(14977, 193601, 'Recipe: Exalted Girdle of the Eagle'),
(14977, 193602, 'Recipe: Exalted Girdle of the Tiger'),
(10387, 193603, 'Recipe: Hyperion Girdle of the Tiger'),
(10387, 193604, 'Recipe: Hyperion Girdle of the Monkey'),
(10387, 193605, 'Recipe: Hyperion Girdle of the Eagle');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14898, 9288, 9968, 14943, 14906, 10088, 14950, 14918, 10206, 10130, 10243, 14960, 10788, 14927, 10166, 10278, 14968, 14934, 10381, 14977, 10387) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
