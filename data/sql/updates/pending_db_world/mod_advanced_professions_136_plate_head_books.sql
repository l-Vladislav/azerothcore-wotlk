-- Книги эскизов лат Бронника: шлем
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 8161 AND `stat_type1` = 7 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8161 AND `stat_type2` = 3 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 14843 AND `stat_type2` = 4 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 13073 AND `stat_type1` = 6 AND `stat_value1` = 17;
UPDATE `item_template` SET `stat_value3` = 18 WHERE `entry` = 13073 AND `stat_type3` = 7 AND `stat_value3` = 17;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 14849 AND `stat_type1` = 4 AND `stat_value1` = 16;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 8317 AND `stat_type1` = 7 AND `stat_value1` = 16;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 10372 AND `stat_type1` = 3 AND `stat_value1` = 17;
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 10372 AND `stat_type2` = 7 AND `stat_value2` = 17;
UPDATE `item_template` SET `stat_value1` = 19 WHERE `entry` = 12427 AND `stat_type1` = 4 AND `stat_value1` = 18;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 12633 AND `stat_type1` = 6 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 14866 AND `stat_type2` = 7 AND `stat_value2` = 16;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1932830, 1932910);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1932830, 193283, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Mugthol''s Helm'),
(1932830, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1932830, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1932830, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1932910, 193291, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Scarab Plate Helm'),
(1932910, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1932910, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8161, 193276, 'Recipe: Jouster''s Visor'),
(14831, 193277, 'Recipe: Symbolic Crown'),
(8142, 193278, 'Recipe: Chromite Barbute'),
(14843, 193279, 'Recipe: Tyrant''s Helm'),
(7934, 193280, 'Recipe: Heavy Mithril Helm'),
(8279, 193281, 'Recipe: Valorous Helm'),
(7937, 193282, 'Recipe: Ornate Mithril Helm'),
(13073, 193283, 'Recipe: Mugthol''s Helm'),
(14849, 193284, 'Recipe: Sunscale Helmet'),
(8317, 193285, 'Recipe: Alabaster Plate Helmet'),
(12410, 193286, 'Recipe: Thorium Helm'),
(14858, 193287, 'Recipe: Vanguard Headdress'),
(10372, 193288, 'Recipe: Imbued Plate Helmet'),
(12427, 193289, 'Recipe: Imperial Plate Helm'),
(12633, 193290, 'Recipe: Whitesoul Helm'),
(18480, 193291, 'Recipe: Scarab Plate Helm'),
(12612, 193292, 'Recipe: Runic Plate Helm'),
(12640, 193293, 'Recipe: Lionheart Helm'),
(12620, 193294, 'Recipe: Enchanted Thorium Helm'),
(14866, 193295, 'Recipe: Warleader''s Crown'),
(20551, 193296, 'Recipe: Darkrune Helm'),
(19148, 193297, 'Recipe: Dark Iron Helm');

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
(14899, 193298, 'Recipe: Saltstone Helm of the Gorilla'),
(14899, 193299, 'Recipe: Saltstone Helm of the Whale'),
(14899, 193300, 'Recipe: Saltstone Helm of the Monkey'),
(9290, 193301, 'Recipe: Field Plate Helmet of Stamina'),
(9290, 193302, 'Recipe: Field Plate Helmet of the Gorilla'),
(9290, 193303, 'Recipe: Field Plate Helmet of the Tiger'),
(9969, 193304, 'Recipe: Embossed Plate Helmet of the Bear'),
(9969, 193305, 'Recipe: Embossed Plate Helmet of the Eagle'),
(9969, 193306, 'Recipe: Embossed Plate Helmet of the Boar'),
(14944, 193307, 'Recipe: Warbringer''s Crown of the Boar'),
(14944, 193308, 'Recipe: Warbringer''s Crown of the Whale'),
(14944, 193309, 'Recipe: Warbringer''s Crown of the Eagle'),
(10090, 193310, 'Recipe: Gothic Plate Helmet of the Boar'),
(10090, 193311, 'Recipe: Gothic Plate Helmet of the Tiger'),
(10090, 193312, 'Recipe: Gothic Plate Helmet of the Bear'),
(14907, 193313, 'Recipe: Brutish Helmet of the Whale'),
(14907, 193314, 'Recipe: Brutish Helmet of the Bear'),
(14907, 193315, 'Recipe: Brutish Helmet of the Eagle'),
(10207, 193316, 'Recipe: Overlord''s Crown of the Gorilla'),
(10207, 193317, 'Recipe: Overlord''s Crown of the Boar'),
(10207, 193318, 'Recipe: Overlord''s Crown of the Monkey'),
(14952, 193319, 'Recipe: Bloodforged Helmet of the Eagle'),
(14952, 193320, 'Recipe: Bloodforged Helmet of the Gorilla'),
(14952, 193321, 'Recipe: Bloodforged Helmet of the Whale'),
(10132, 193322, 'Recipe: Revenant Helmet of Stamina'),
(10132, 193323, 'Recipe: Revenant Helmet of the Boar'),
(10132, 193324, 'Recipe: Revenant Helmet of the Monkey'),
(14919, 193325, 'Recipe: Jade Circlet of the Bear'),
(14919, 193326, 'Recipe: Jade Circlet of the Monkey'),
(14919, 193327, 'Recipe: Jade Circlet of the Tiger'),
(10241, 193328, 'Recipe: Heavy Lamellar Helm of Stamina'),
(10241, 193329, 'Recipe: Heavy Lamellar Helm of the Boar'),
(10241, 193330, 'Recipe: Heavy Lamellar Helm of the Eagle'),
(14961, 193331, 'Recipe: High Chief''s Crown of the Eagle'),
(14961, 193332, 'Recipe: High Chief''s Crown of Stamina'),
(14961, 193333, 'Recipe: High Chief''s Crown of the Tiger'),
(10168, 193334, 'Recipe: Templar Crown of the Gorilla'),
(10168, 193335, 'Recipe: Templar Crown of the Eagle'),
(10168, 193336, 'Recipe: Templar Crown of the Tiger'),
(14925, 193337, 'Recipe: Lofty Helm of the Gorilla'),
(14925, 193338, 'Recipe: Lofty Helm of the Whale'),
(14925, 193339, 'Recipe: Lofty Helm of the Bear'),
(10279, 193340, 'Recipe: Emerald Helm of the Owl'),
(10279, 193341, 'Recipe: Emerald Helm of the Whale'),
(10279, 193342, 'Recipe: Emerald Helm of the Tiger'),
(14969, 193343, 'Recipe: Glorious Headdress of the Whale'),
(14969, 193344, 'Recipe: Glorious Headdress of the Boar'),
(14969, 193345, 'Recipe: Glorious Headdress of the Owl'),
(14935, 193346, 'Recipe: Heroic Skullcap of the Gorilla'),
(14935, 193347, 'Recipe: Heroic Skullcap of the Owl'),
(14935, 193348, 'Recipe: Heroic Skullcap of the Tiger'),
(10379, 193349, 'Recipe: Commander''s Helm of the Boar'),
(10379, 193350, 'Recipe: Commander''s Helm of the Eagle'),
(10379, 193351, 'Recipe: Commander''s Helm of Strength'),
(10388, 193352, 'Recipe: Hyperion Helm of the Gorilla'),
(10388, 193353, 'Recipe: Hyperion Helm of the Bear'),
(10388, 193354, 'Recipe: Hyperion Helm of the Tiger'),
(14979, 193355, 'Recipe: Exalted Helmet of the Bear'),
(14979, 193356, 'Recipe: Exalted Helmet of the Boar'),
(14979, 193357, 'Recipe: Exalted Helmet of the Gorilla');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14899, 9290, 9969, 14944, 10090, 14907, 10207, 14952, 10132, 14919, 10241, 14961, 10168, 14925, 10279, 14969, 14935, 10379, 10388, 14979) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
