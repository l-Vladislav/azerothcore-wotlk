-- Книги эскизов Кожевника: кожа 1-35, наплечники
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 7727 AND `stat_type2` = 7 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value3` = 3 WHERE `entry` = 7727 AND `stat_type3` = 6 AND `stat_value3` = 4;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 7727 AND `stat_type1` = 4 AND `stat_value1` = 3;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1947980, 1948030);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1947980, 194798, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Forest Tracker Epaulets'),
(1947980, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1947980, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1947980, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1948030, 194803, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Boulder Pads'),
(1948030, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1948030, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4709, 194791, 'Recipe: Forest Leather Mantle'),
(14566, 194792, 'Recipe: Prospector''s Pads'),
(4251, 194793, 'Recipe: Hillman''s Shoulders'),
(7352, 194794, 'Recipe: Earthen Leather Shoulders'),
(14573, 194795, 'Recipe: Bristlebark Amice'),
(4252, 194796, 'Recipe: Dark Leather Shoulders'),
(6399, 194797, 'Recipe: Emblazoned Shoulders'),
(2278, 194798, 'Recipe: Forest Tracker Epaulets'),
(7727, 194799, 'Recipe: Watchman Pauldrons'),
(14587, 194800, 'Recipe: Dokebi Mantle'),
(4721, 194801, 'Recipe: Insignia Mantle'),
(5964, 194802, 'Recipe: Barbaric Shoulders'),
(4810, 194803, 'Recipe: Boulder Pads'),
(14596, 194804, 'Recipe: Hawkeye''s Epaulets'),
(4731, 194805, 'Recipe: Glyphed Epaulets');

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
(15116, 194806, 'Recipe: Rigid Shoulders of the Monkey'),
(15116, 194807, 'Recipe: Rigid Shoulders of the Eagle'),
(15116, 194808, 'Recipe: Rigid Shoulders of the Owl'),
(9807, 194809, 'Recipe: Superior Shoulders of the Boar'),
(9807, 194810, 'Recipe: Superior Shoulders of the Whale'),
(9807, 194811, 'Recipe: Superior Shoulders of Agility'),
(15338, 194812, 'Recipe: Wrangler''s Mantle of the Wolf'),
(15338, 194813, 'Recipe: Wrangler''s Mantle of Agility'),
(15338, 194814, 'Recipe: Wrangler''s Mantle of the Falcon'),
(7415, 194815, 'Recipe: Dervish Spaulders of the Boar'),
(7415, 194816, 'Recipe: Dervish Spaulders of Intellect'),
(7415, 194817, 'Recipe: Dervish Spaulders of Stamina'),
(15127, 194818, 'Recipe: Robust Shoulders of Intellect'),
(15127, 194819, 'Recipe: Robust Shoulders of Agility'),
(15127, 194820, 'Recipe: Robust Shoulders of Stamina'),
(15345, 194821, 'Recipe: Pathfinder Shoulder Pads of the Wolf'),
(15345, 194822, 'Recipe: Pathfinder Shoulder Pads of the Monkey'),
(15345, 194823, 'Recipe: Pathfinder Shoulder Pads of the Falcon'),
(9834, 194824, 'Recipe: Scaled Leather Shoulders of the Wolf'),
(9834, 194825, 'Recipe: Scaled Leather Shoulders of the Monkey'),
(9834, 194826, 'Recipe: Scaled Leather Shoulders of the Eagle'),
(7408, 194827, 'Recipe: Infiltrator Shoulders of the Wolf'),
(7408, 194828, 'Recipe: Infiltrator Shoulders of the Eagle'),
(7408, 194829, 'Recipe: Infiltrator Shoulders of the Falcon'),
(15140, 194830, 'Recipe: Cutthroat''s Mantle of Intellect'),
(15140, 194831, 'Recipe: Cutthroat''s Mantle of Stamina'),
(15140, 194832, 'Recipe: Cutthroat''s Mantle of the Owl'),
(15357, 194833, 'Recipe: Headhunter''s Spaulders of the Boar'),
(15357, 194834, 'Recipe: Headhunter''s Spaulders of Agility'),
(15357, 194835, 'Recipe: Headhunter''s Spaulders of the Falcon'),
(15150, 194836, 'Recipe: Ghostwalker Pads of the Boar'),
(15150, 194837, 'Recipe: Ghostwalker Pads of the Monkey'),
(15150, 194838, 'Recipe: Ghostwalker Pads of the Eagle'),
(9863, 194839, 'Recipe: Archer''s Shoulderpads of the Whale'),
(9863, 194840, 'Recipe: Archer''s Shoulderpads of Agility'),
(9863, 194841, 'Recipe: Archer''s Shoulderpads of Stamina'),
(7445, 194842, 'Recipe: Sentinel Shoulders of Intellect'),
(7445, 194843, 'Recipe: Sentinel Shoulders of Stamina'),
(7445, 194844, 'Recipe: Sentinel Shoulders of the Falcon'),
(15368, 194845, 'Recipe: Trickster''s Pauldrons of the Boar'),
(15368, 194846, 'Recipe: Trickster''s Pauldrons of the Owl'),
(15368, 194847, 'Recipe: Trickster''s Pauldrons of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15116, 9807, 15338, 7415, 15127, 15345, 9834, 7408, 15140, 15357, 15150, 9863, 7445, 15368) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
