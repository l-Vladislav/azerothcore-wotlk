-- Книги эскизов Кожевника: кожа 1-35, шлем
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value3` = 6 WHERE `entry` = 14584 AND `stat_type3` = 4 AND `stat_value3` = 4;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1947510, 1947540, 1947550, 1947560, 1947570, 1947600, 1947620);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1947510, 194751, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ringed Helm'),
(1947510, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1947510, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1947510, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1947540, 194754, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ruffled Chaplet'),
(1947540, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1947540, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1947550, 194755, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Tribal Worg Helm'),
(1947550, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1947550, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1947550, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1947560, 194756, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Whisperwind Headdress'),
(1947560, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1947560, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1947560, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1947570, 194757, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Enduring Cap'),
(1947570, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1947570, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1947600, 194760, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Feathered Headdress'),
(1947600, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1947600, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1947600, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1947620, 194762, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Expert Goldminer''s Helmet'),
(1947620, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1947620, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3392, 194751, 'Recipe: Ringed Helm'),
(4724, 194752, 'Recipe: Humbert''s Helm'),
(4048, 194753, 'Recipe: Emblazoned Hat'),
(5753, 194754, 'Recipe: Ruffled Chaplet'),
(6204, 194755, 'Recipe: Tribal Worg Helm'),
(6688, 194756, 'Recipe: Whisperwind Headdress'),
(3020, 194757, 'Recipe: Enduring Cap'),
(4052, 194758, 'Recipe: Insignia Cap'),
(14584, 194759, 'Recipe: Dokebi Hat'),
(3011, 194760, 'Recipe: Feathered Headdress'),
(1280, 194761, 'Recipe: Cloaked Hood'),
(9375, 194762, 'Recipe: Expert Goldminer''s Helmet'),
(6422, 194763, 'Recipe: Glyphed Helm');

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
(15129, 194764, 'Recipe: Robust Helm of the Wolf'),
(15129, 194765, 'Recipe: Robust Helm of Stamina'),
(15129, 194766, 'Recipe: Robust Helm of the Tiger'),
(10406, 194767, 'Recipe: Scaled Leather Headband of Intellect'),
(10406, 194768, 'Recipe: Scaled Leather Headband of the Bear'),
(10406, 194769, 'Recipe: Scaled Leather Headband of Stamina'),
(7413, 194770, 'Recipe: Infiltrator Cap of the Bear'),
(7413, 194771, 'Recipe: Infiltrator Cap of the Eagle'),
(7413, 194772, 'Recipe: Infiltrator Cap of the Falcon'),
(15339, 194773, 'Recipe: Pathfinder Hat of the Wolf'),
(15339, 194774, 'Recipe: Pathfinder Hat of the Whale'),
(15339, 194775, 'Recipe: Pathfinder Hat of the Bear'),
(9859, 194776, 'Recipe: Archer''s Cap of the Monkey'),
(9859, 194777, 'Recipe: Archer''s Cap of the Falcon'),
(9859, 194778, 'Recipe: Archer''s Cap of the Tiger'),
(15134, 194779, 'Recipe: Cutthroat''s Hat of the Bear'),
(15134, 194780, 'Recipe: Cutthroat''s Hat of the Falcon'),
(15134, 194781, 'Recipe: Cutthroat''s Hat of the Tiger'),
(7441, 194782, 'Recipe: Sentinel Cap of the Eagle'),
(7441, 194783, 'Recipe: Sentinel Cap of Stamina'),
(7441, 194784, 'Recipe: Sentinel Cap of the Tiger'),
(15353, 194785, 'Recipe: Headhunter''s Headdress of Intellect'),
(15353, 194786, 'Recipe: Headhunter''s Headdress of the Owl'),
(15353, 194787, 'Recipe: Headhunter''s Headdress of the Tiger'),
(15146, 194788, 'Recipe: Ghostwalker Crown of Intellect'),
(15146, 194789, 'Recipe: Ghostwalker Crown of Stamina'),
(15146, 194790, 'Recipe: Ghostwalker Crown of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15129, 10406, 7413, 15339, 9859, 15134, 7441, 15353, 15146) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
