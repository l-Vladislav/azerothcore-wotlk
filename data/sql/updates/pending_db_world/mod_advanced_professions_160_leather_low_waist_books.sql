-- Книги эскизов Кожевника: кожа 1-35, пояс
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 5975 AND `stat_type1` = 4 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 6421 AND `stat_type1` = 3 AND `stat_value1` = 6;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1948520, 1948530, 1948540, 1948550, 1948620, 1948630);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1948520, 194852, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Belt of the Fang'),
(1948520, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1948520, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1948520, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1948530, 194853, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Support Girdle'),
(1948530, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1948530, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1948540, 194854, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Blackened Defias Belt'),
(1948540, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1948540, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1948550, 194855, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ruffian Belt'),
(1948550, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1948550, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1948620, 194862, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Girdle of the Blindwatcher'),
(1948620, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1948620, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1948630, 194863, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Silver-lined Belt'),
(1948630, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1948630, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(2899, 194848, 'Recipe: Wendigo Collar'),
(6379, 194849, 'Recipe: Inscribed Leather Belt'),
(5780, 194850, 'Recipe: Murloc Scale Belt'),
(14559, 194851, 'Recipe: Prospector''s Sash'),
(10412, 194852, 'Recipe: Belt of the Fang'),
(1215, 194853, 'Recipe: Support Girdle'),
(10403, 194854, 'Recipe: Blackened Defias Belt'),
(5975, 194855, 'Recipe: Ruffian Belt'),
(6382, 194856, 'Recipe: Forest Leather Belt'),
(6468, 194857, 'Recipe: Deviate Scale Belt'),
(14567, 194858, 'Recipe: Bristlebark Belt'),
(3429, 194859, 'Recipe: Guardsman Belt'),
(4249, 194860, 'Recipe: Dark Leather Belt'),
(4250, 194861, 'Recipe: Hillman''s Belt'),
(6319, 194862, 'Recipe: Girdle of the Blindwatcher'),
(13011, 194863, 'Recipe: Silver-lined Belt'),
(6398, 194864, 'Recipe: Emblazoned Belt'),
(14578, 194865, 'Recipe: Dokebi Cord'),
(4257, 194866, 'Recipe: Green Leather Belt'),
(4456, 194867, 'Recipe: Raptor Hide Belt'),
(4258, 194868, 'Recipe: Guardian Belt'),
(6409, 194869, 'Recipe: Insignia Belt'),
(14588, 194870, 'Recipe: Hawkeye''s Cord'),
(4262, 194871, 'Recipe: Gem-studded Leather Belt'),
(6421, 194872, 'Recipe: Glyphed Belt'),
(7387, 194873, 'Recipe: Dusky Belt');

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
(6558, 194874, 'Recipe: Bard''s Belt of the Wolf'),
(6558, 194875, 'Recipe: Bard''s Belt of the Gorilla'),
(6558, 194876, 'Recipe: Bard''s Belt of the Tiger'),
(15011, 194877, 'Recipe: Lupine Cord of the Boar'),
(15011, 194878, 'Recipe: Lupine Cord of the Bear'),
(15011, 194879, 'Recipe: Lupine Cord of the Falcon'),
(15308, 194880, 'Recipe: Feral Cord of the Wolf'),
(15308, 194881, 'Recipe: Feral Cord of the Eagle'),
(15308, 194882, 'Recipe: Feral Cord of the Owl'),
(9775, 194883, 'Recipe: Bandit Cinch of the Whale'),
(9775, 194884, 'Recipe: Bandit Cinch of the Monkey'),
(9775, 194885, 'Recipe: Bandit Cinch of the Falcon'),
(15110, 194886, 'Recipe: Rigid Belt of the Wolf'),
(15110, 194887, 'Recipe: Rigid Belt of Strength'),
(15110, 194888, 'Recipe: Rigid Belt of the Owl'),
(6581, 194889, 'Recipe: Scouting Belt of Intellect'),
(6581, 194890, 'Recipe: Scouting Belt of the Falcon'),
(6581, 194891, 'Recipe: Scouting Belt of the Tiger'),
(15329, 194892, 'Recipe: Wrangler''s Belt of the Boar'),
(15329, 194893, 'Recipe: Wrangler''s Belt of Intellect'),
(15329, 194894, 'Recipe: Wrangler''s Belt of the Owl'),
(9801, 194895, 'Recipe: Superior Belt of the Wolf'),
(9801, 194896, 'Recipe: Superior Belt of the Eagle'),
(9801, 194897, 'Recipe: Superior Belt of the Falcon'),
(15120, 194898, 'Recipe: Robust Girdle of the Boar'),
(15120, 194899, 'Recipe: Robust Girdle of the Wolf'),
(15120, 194900, 'Recipe: Robust Girdle of the Falcon'),
(6600, 194901, 'Recipe: Dervish Belt of the Eagle'),
(6600, 194902, 'Recipe: Dervish Belt of the Owl'),
(6600, 194903, 'Recipe: Dervish Belt of the Tiger'),
(15347, 194904, 'Recipe: Pathfinder Belt of the Boar'),
(15347, 194905, 'Recipe: Pathfinder Belt of the Wolf'),
(15347, 194906, 'Recipe: Pathfinder Belt of Intellect'),
(9827, 194907, 'Recipe: Scaled Leather Belt of Intellect'),
(9827, 194908, 'Recipe: Scaled Leather Belt of the Falcon'),
(9827, 194909, 'Recipe: Scaled Leather Belt of the Tiger'),
(15136, 194910, 'Recipe: Cutthroat''s Belt of the Boar'),
(15136, 194911, 'Recipe: Cutthroat''s Belt of the Monkey'),
(15136, 194912, 'Recipe: Cutthroat''s Belt of the Eagle'),
(7406, 194913, 'Recipe: Infiltrator Cord of the Whale'),
(7406, 194914, 'Recipe: Infiltrator Cord of the Eagle'),
(7406, 194915, 'Recipe: Infiltrator Cord of the Tiger'),
(15349, 194916, 'Recipe: Headhunter''s Belt of the Boar'),
(15349, 194917, 'Recipe: Headhunter''s Belt of the Monkey'),
(15349, 194918, 'Recipe: Headhunter''s Belt of the Falcon'),
(15148, 194919, 'Recipe: Ghostwalker Belt of the Boar'),
(15148, 194920, 'Recipe: Ghostwalker Belt of Intellect'),
(15148, 194921, 'Recipe: Ghostwalker Belt of the Tiger'),
(9855, 194922, 'Recipe: Archer''s Belt of the Whale'),
(9855, 194923, 'Recipe: Archer''s Belt of the Bear'),
(9855, 194924, 'Recipe: Archer''s Belt of the Owl'),
(7448, 194925, 'Recipe: Sentinel Girdle of the Wolf'),
(7448, 194926, 'Recipe: Sentinel Girdle of the Owl'),
(7448, 194927, 'Recipe: Sentinel Girdle of the Tiger'),
(15361, 194928, 'Recipe: Trickster''s Sash of the Wolf'),
(15361, 194929, 'Recipe: Trickster''s Sash of Intellect'),
(15361, 194930, 'Recipe: Trickster''s Sash of the Falcon'),
(15154, 194931, 'Recipe: Nocturnal Sash of the Wolf'),
(15154, 194932, 'Recipe: Nocturnal Sash of the Bear'),
(15154, 194933, 'Recipe: Nocturnal Sash of the Tiger'),
(9891, 194934, 'Recipe: Huntsman''s Belt of the Monkey'),
(9891, 194935, 'Recipe: Huntsman''s Belt of the Eagle'),
(9891, 194936, 'Recipe: Huntsman''s Belt of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (6558, 15011, 15308, 9775, 15110, 6581, 15329, 9801, 15120, 6600, 15347, 9827, 15136, 7406, 15349, 15148, 9855, 7448, 15361, 15154, 9891) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
