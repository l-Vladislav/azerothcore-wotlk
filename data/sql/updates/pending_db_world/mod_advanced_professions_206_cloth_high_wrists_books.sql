-- Книги эскизов Портного: ткань 36+, наручи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14429 AND `stat_type2` = 5 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 9433 AND `stat_type2` = 7 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8108 AND `stat_type2` = 5 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 13107 AND `stat_type1` = 5 AND `stat_value1` = 17;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1982750, 1982830, 1982840, 1982850, 1982870, 1982880);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1982750, 198275, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Forgotten Wraps'),
(1982750, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1982750, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1982830, 198283, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Orphic Bracers'),
(1982830, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1982830, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1982840, 198284, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Magiskull Cuffs'),
(1982840, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1982840, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1982850, 198285, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Bracers of Undead Cleansing'),
(1982850, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1982850, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1982870, 198287, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Blacklight Bracer'),
(1982870, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1982870, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1982870, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1982870, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1982880, 198288, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Black Bark Wristbands'),
(1982880, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1982880, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1982880, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4045, 198273, 'Recipe: Mistscape Bracers'),
(14429, 198274, 'Recipe: Windchaser Cuffs'),
(9433, 198275, 'Recipe: Forgotten Wraps'),
(8108, 198276, 'Recipe: Hibernal Bracers'),
(14439, 198277, 'Recipe: Venomshroud Armguards'),
(18709, 198278, 'Recipe: Arena Wristguards'),
(8247, 198279, 'Recipe: Imperial Red Bracers'),
(14448, 198280, 'Recipe: Highborne Bracelets'),
(8285, 198281, 'Recipe: Arcane Bands'),
(14457, 198282, 'Recipe: Elunarian Cuffs'),
(18337, 198283, 'Recipe: Orphic Bracers'),
(13107, 198284, 'Recipe: Magiskull Cuffs'),
(23091, 198285, 'Recipe: Bracers of Undead Cleansing'),
(18263, 198286, 'Recipe: Flarecore Wraps'),
(19135, 198287, 'Recipe: Blacklight Bracer'),
(20626, 198288, 'Recipe: Black Bark Wristbands');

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
(14240, 198289, 'Recipe: Darkmist Bands of Intellect'),
(14240, 198290, 'Recipe: Darkmist Bands of the Whale'),
(14240, 198291, 'Recipe: Darkmist Bands of the Eagle'),
(7475, 198292, 'Recipe: Regal Cuffs of Spirit'),
(7475, 198293, 'Recipe: Regal Cuffs of Intellect'),
(7475, 198294, 'Recipe: Regal Cuffs of the Owl'),
(14248, 198295, 'Recipe: Lunar Bindings of Spirit'),
(14248, 198296, 'Recipe: Lunar Bindings of Intellect'),
(14248, 198297, 'Recipe: Lunar Bindings of the Whale'),
(9909, 198298, 'Recipe: Royal Bands of Spirit'),
(9909, 198299, 'Recipe: Royal Bands of the Eagle'),
(9909, 198300, 'Recipe: Royal Bands of the Owl'),
(14260, 198301, 'Recipe: Bloodwoven Bracers of Spirit'),
(14260, 198302, 'Recipe: Bloodwoven Bracers of the Whale'),
(14260, 198303, 'Recipe: Bloodwoven Bracers of the Eagle'),
(7525, 198304, 'Recipe: Gossamer Bracers of Spirit'),
(7525, 198305, 'Recipe: Gossamer Bracers of the Whale'),
(7525, 198306, 'Recipe: Gossamer Bracers of the Owl'),
(14268, 198307, 'Recipe: Gaea''s Cuffs of Spirit'),
(14268, 198308, 'Recipe: Gaea''s Cuffs of the Eagle'),
(14268, 198309, 'Recipe: Gaea''s Cuffs of the Owl'),
(9937, 198310, 'Recipe: Abjurer''s Bands of Intellect'),
(9937, 198311, 'Recipe: Abjurer''s Bands of the Eagle'),
(9937, 198312, 'Recipe: Abjurer''s Bands of the Owl'),
(14279, 198313, 'Recipe: Opulent Bracers of Spirit'),
(14279, 198314, 'Recipe: Opulent Bracers of the Eagle'),
(14279, 198315, 'Recipe: Opulent Bracers of Stamina'),
(10059, 198316, 'Recipe: Duskwoven Bracers of Spirit'),
(10059, 198317, 'Recipe: Duskwoven Bracers of Intellect'),
(10059, 198318, 'Recipe: Duskwoven Bracers of the Owl'),
(14291, 198319, 'Recipe: Arachnidian Bracelets of Spirit'),
(14291, 198320, 'Recipe: Arachnidian Bracelets of Intellect'),
(14291, 198321, 'Recipe: Arachnidian Bracelets of the Whale'),
(10173, 198322, 'Recipe: Mystical Bracers of Intellect'),
(10173, 198323, 'Recipe: Mystical Bracers of the Whale'),
(10173, 198324, 'Recipe: Mystical Bracers of the Eagle'),
(14301, 198325, 'Recipe: Bonecaster''s Bindings of Spirit'),
(14301, 198326, 'Recipe: Bonecaster''s Bindings of Intellect'),
(14301, 198327, 'Recipe: Bonecaster''s Bindings of the Whale'),
(10096, 198328, 'Recipe: Councillor''s Cuffs of Spirit'),
(10096, 198329, 'Recipe: Councillor''s Cuffs of Stamina'),
(10096, 198330, 'Recipe: Councillor''s Cuffs of the Owl'),
(14311, 198331, 'Recipe: Celestial Bindings of Spirit'),
(14311, 198332, 'Recipe: Celestial Bindings of the Eagle'),
(14311, 198333, 'Recipe: Celestial Bindings of the Owl'),
(14320, 198334, 'Recipe: Resplendent Bracelets of the Whale'),
(14320, 198335, 'Recipe: Resplendent Bracelets of Stamina'),
(14320, 198336, 'Recipe: Resplendent Bracelets of the Owl'),
(10213, 198337, 'Recipe: Elegant Bracers of the Whale'),
(10213, 198338, 'Recipe: Elegant Bracers of the Eagle'),
(10213, 198339, 'Recipe: Elegant Bracers of the Owl'),
(10136, 198340, 'Recipe: High Councillor''s Bracers of Intellect'),
(10136, 198341, 'Recipe: High Councillor''s Bracers of the Eagle'),
(10136, 198342, 'Recipe: High Councillor''s Bracers of the Owl'),
(14330, 198343, 'Recipe: Eternal Bindings of the Whale'),
(14330, 198344, 'Recipe: Eternal Bindings of the Eagle'),
(14330, 198345, 'Recipe: Eternal Bindings of the Owl'),
(10248, 198346, 'Recipe: Master''s Bracers of Spirit'),
(10248, 198347, 'Recipe: Master''s Bracers of the Whale'),
(10248, 198348, 'Recipe: Master''s Bracers of the Eagle'),
(20690, 198349, 'Recipe: Abyssal Cloth Wristbands of Restoration'),
(20690, 198350, 'Recipe: Abyssal Cloth Wristbands of Sorcery');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14240, 7475, 14248, 9909, 14260, 7525, 14268, 9937, 14279, 10059, 14291, 10173, 14301, 10096, 14311, 14320, 10213, 10136, 14330, 10248, 20690) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
