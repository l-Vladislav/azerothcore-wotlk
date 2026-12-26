-- Книги эскизов лат Бронника: поножи
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 14829 AND `stat_type2` = 3 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value1` = 20 WHERE `entry` = 14840 AND `stat_type1` = 4 AND `stat_value1` = 19;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1936110, 1936170, 1936240, 1936270, 1936290);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1936110, 193611, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Golem Shard Leggings'),
(1936110, 3860, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Bar'),
(1936110, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1936110, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1936170, 193617, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Breakwater Legguards'),
(1936170, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1936170, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1936240, 193624, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Cloudkeeper Legplates'),
(1936240, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1936240, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1936240, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1936240, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1936270, 193627, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Direwing Legguards'),
(1936270, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1936270, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1936270, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1936270, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1936290, 193629, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Strangely Glyphed Legplates'),
(1936290, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1936290, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1936290, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1936290, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8162, 193606, 'Recipe: Jouster''s Legplates'),
(7921, 193607, 'Recipe: Heavy Mithril Pants'),
(14829, 193608, 'Recipe: Symbolic Legplates'),
(7926, 193609, 'Recipe: Ornate Mithril Pants'),
(8143, 193610, 'Recipe: Chromite Legplates'),
(13074, 193611, 'Recipe: Golem Shard Leggings'),
(14840, 193612, 'Recipe: Tyrant''s Legplates'),
(8280, 193613, 'Recipe: Valorous Legguards'),
(14850, 193614, 'Recipe: Sunscale Legplates'),
(8318, 193615, 'Recipe: Alabaster Plate Leggings'),
(14859, 193616, 'Recipe: Vanguard Legplates'),
(18305, 193617, 'Recipe: Breakwater Legguards'),
(12414, 193618, 'Recipe: Thorium Leggings'),
(17013, 193619, 'Recipe: Dark Iron Leggings'),
(22385, 193620, 'Recipe: Titanic Leggings'),
(10373, 193621, 'Recipe: Imbued Plate Leggings'),
(12429, 193622, 'Recipe: Imperial Plate Leggings'),
(12614, 193623, 'Recipe: Runic Plate Leggings'),
(14554, 193624, 'Recipe: Cloudkeeper Legplates'),
(14867, 193625, 'Recipe: Warleader''s Leggings'),
(12619, 193626, 'Recipe: Enchanted Thorium Leggings'),
(13075, 193627, 'Recipe: Direwing Legguards'),
(19694, 193628, 'Recipe: Darksoul Leggings'),
(20639, 193629, 'Recipe: Strangely Glyphed Legplates');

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
(14900, 193630, 'Recipe: Saltstone Legplates of the Whale'),
(14900, 193631, 'Recipe: Saltstone Legplates of the Eagle'),
(14900, 193632, 'Recipe: Saltstone Legplates of the Bear'),
(9291, 193633, 'Recipe: Field Plate Leggings of the Monkey'),
(9291, 193634, 'Recipe: Field Plate Leggings of the Boar'),
(9291, 193635, 'Recipe: Field Plate Leggings of the Eagle'),
(9970, 193636, 'Recipe: Embossed Plate Leggings of the Tiger'),
(9970, 193637, 'Recipe: Embossed Plate Leggings of the Gorilla'),
(9970, 193638, 'Recipe: Embossed Plate Leggings of the Whale'),
(14945, 193639, 'Recipe: Warbringer''s Legguards of the Gorilla'),
(14945, 193640, 'Recipe: Warbringer''s Legguards of the Bear'),
(14945, 193641, 'Recipe: Warbringer''s Legguards of the Monkey'),
(10091, 193642, 'Recipe: Gothic Plate Leggings of the Whale'),
(10091, 193643, 'Recipe: Gothic Plate Leggings of the Bear'),
(10091, 193644, 'Recipe: Gothic Plate Leggings of the Eagle'),
(14908, 193645, 'Recipe: Brutish Legguards of the Boar'),
(14908, 193646, 'Recipe: Brutish Legguards of the Gorilla'),
(14908, 193647, 'Recipe: Brutish Legguards of the Tiger'),
(14953, 193648, 'Recipe: Bloodforged Legplates of Strength'),
(14953, 193649, 'Recipe: Bloodforged Legplates of the Bear'),
(14953, 193650, 'Recipe: Bloodforged Legplates of the Tiger'),
(10208, 193651, 'Recipe: Overlord''s Legplates of the Whale'),
(10208, 193652, 'Recipe: Overlord''s Legplates of the Monkey'),
(10208, 193653, 'Recipe: Overlord''s Legplates of the Eagle'),
(14920, 193654, 'Recipe: Jade Legplates of the Gorilla'),
(14920, 193655, 'Recipe: Jade Legplates of the Whale'),
(14920, 193656, 'Recipe: Jade Legplates of the Monkey'),
(10133, 193657, 'Recipe: Revenant Leggings of the Whale'),
(10133, 193658, 'Recipe: Revenant Leggings of the Bear'),
(10133, 193659, 'Recipe: Revenant Leggings of the Monkey'),
(10244, 193660, 'Recipe: Heavy Lamellar Leggings of the Whale'),
(10244, 193661, 'Recipe: Heavy Lamellar Leggings of the Boar'),
(10244, 193662, 'Recipe: Heavy Lamellar Leggings of the Tiger'),
(14962, 193663, 'Recipe: High Chief''s Legguards of the Tiger'),
(14962, 193664, 'Recipe: High Chief''s Legguards of Strength'),
(14962, 193665, 'Recipe: High Chief''s Legguards of the Boar'),
(14928, 193666, 'Recipe: Lofty Legguards of the Eagle'),
(14928, 193667, 'Recipe: Lofty Legguards of the Gorilla'),
(14928, 193668, 'Recipe: Lofty Legguards of the Monkey'),
(10169, 193669, 'Recipe: Templar Legplates of the Gorilla'),
(10169, 193670, 'Recipe: Templar Legplates of the Eagle'),
(10169, 193671, 'Recipe: Templar Legplates of the Tiger'),
(14970, 193672, 'Recipe: Glorious Legplates of the Boar'),
(14970, 193673, 'Recipe: Glorious Legplates of the Tiger'),
(14970, 193674, 'Recipe: Glorious Legplates of Strength'),
(10280, 193675, 'Recipe: Emerald Legplates of the Bear'),
(10280, 193676, 'Recipe: Emerald Legplates of the Monkey'),
(10280, 193677, 'Recipe: Emerald Legplates of Strength'),
(14936, 193678, 'Recipe: Heroic Legplates of the Monkey'),
(14936, 193679, 'Recipe: Heroic Legplates of the Gorilla'),
(14936, 193680, 'Recipe: Heroic Legplates of the Whale'),
(10382, 193681, 'Recipe: Commander''s Leggings of the Eagle'),
(10382, 193682, 'Recipe: Commander''s Leggings of the Gorilla'),
(10382, 193683, 'Recipe: Commander''s Leggings of the Owl'),
(14980, 193684, 'Recipe: Exalted Legplates of the Bear'),
(14980, 193685, 'Recipe: Exalted Legplates of the Monkey'),
(14980, 193686, 'Recipe: Exalted Legplates of the Eagle'),
(10389, 193687, 'Recipe: Hyperion Legplates of the Whale'),
(10389, 193688, 'Recipe: Hyperion Legplates of the Monkey'),
(10389, 193689, 'Recipe: Hyperion Legplates of the Tiger');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14900, 9291, 9970, 14945, 10091, 14908, 14953, 10208, 14920, 10133, 10244, 14962, 14928, 10169, 14970, 10280, 14936, 10382, 14980, 10389) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
