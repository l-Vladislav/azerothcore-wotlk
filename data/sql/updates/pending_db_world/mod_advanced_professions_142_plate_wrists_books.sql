-- Книги эскизов лат Бронника: наручи
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 14832 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 8137 AND `stat_type2` = 3 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value3` = 6 WHERE `entry` = 14834 AND `stat_type3` = 4 AND `stat_value3` = 4;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 8273 AND `stat_type2` = 7 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 13076 AND `stat_type2` = 3 AND `stat_value2` = 5;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1937780, 1937880, 1937890, 1937900, 1937910, 1937920);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1937780, 193778, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Giantslayer Bracers'),
(1937780, 3860, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Bar'),
(1937780, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1937780, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1937780, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1937880, 193788, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gallant''s Wristguards'),
(1937880, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1937880, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1937890, 193789, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Magically Sealed Bracers'),
(1937890, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1937890, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1937900, 193790, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Frozen Steel Vambraces'),
(1937900, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1937900, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1937900, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1937910, 193791, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Bracers of Undead Slaying'),
(1937910, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1937910, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1937910, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1937920, 193792, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dragonbone Wristguards'),
(1937920, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1937920, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1937920, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8156, 193773, 'Recipe: Jouster''s Wristguards'),
(14832, 193774, 'Recipe: Symbolic Vambraces'),
(8137, 193775, 'Recipe: Chromite Bracers'),
(14834, 193776, 'Recipe: Tyrant''s Armguards'),
(8273, 193777, 'Recipe: Valorous Wristguards'),
(13076, 193778, 'Recipe: Giantslayer Bracers'),
(14853, 193779, 'Recipe: Sunscale Wristguards'),
(18712, 193780, 'Recipe: Arena Vambraces'),
(12408, 193781, 'Recipe: Thorium Bracers'),
(14861, 193782, 'Recipe: Vanguard Vambraces'),
(8311, 193783, 'Recipe: Alabaster Plate Vambraces'),
(12425, 193784, 'Recipe: Imperial Plate Bracers'),
(10375, 193785, 'Recipe: Imbued Plate Vambraces'),
(14869, 193786, 'Recipe: Warleader''s Bracers'),
(17014, 193787, 'Recipe: Dark Iron Bracers'),
(18459, 193788, 'Recipe: Gallant''s Wristguards'),
(18351, 193789, 'Recipe: Magically Sealed Bracers'),
(19112, 193790, 'Recipe: Frozen Steel Vambraces'),
(23090, 193791, 'Recipe: Bracers of Undead Slaying'),
(20616, 193792, 'Recipe: Dragonbone Wristguards');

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
(14903, 193793, 'Recipe: Saltstone Armsplints of the Gorilla'),
(14903, 193794, 'Recipe: Saltstone Armsplints of the Whale'),
(14903, 193795, 'Recipe: Saltstone Armsplints of Strength'),
(9285, 193796, 'Recipe: Field Plate Vambraces of the Boar'),
(9285, 193797, 'Recipe: Field Plate Vambraces of Strength'),
(9285, 193798, 'Recipe: Field Plate Vambraces of Stamina'),
(9972, 193799, 'Recipe: Embossed Plate Bracers of the Eagle'),
(9972, 193800, 'Recipe: Embossed Plate Bracers of the Tiger'),
(9972, 193801, 'Recipe: Embossed Plate Bracers of the Boar'),
(14941, 193802, 'Recipe: Warbringer''s Armsplints of the Bear'),
(14941, 193803, 'Recipe: Warbringer''s Armsplints of the Gorilla'),
(14941, 193804, 'Recipe: Warbringer''s Armsplints of the Tiger'),
(14910, 193805, 'Recipe: Brutish Armguards of the Monkey'),
(14910, 193806, 'Recipe: Brutish Armguards of the Bear'),
(14910, 193807, 'Recipe: Brutish Armguards of the Whale'),
(10094, 193808, 'Recipe: Gothic Plate Vambraces of the Gorilla'),
(10094, 193809, 'Recipe: Gothic Plate Vambraces of the Monkey'),
(10094, 193810, 'Recipe: Gothic Plate Vambraces of the Eagle'),
(14956, 193811, 'Recipe: Bloodforged Bindings of the Boar'),
(14956, 193812, 'Recipe: Bloodforged Bindings of the Tiger'),
(14956, 193813, 'Recipe: Bloodforged Bindings of Strength'),
(14914, 193814, 'Recipe: Jade Bracers of the Bear'),
(14914, 193815, 'Recipe: Jade Bracers of the Eagle'),
(14914, 193816, 'Recipe: Jade Bracers of the Gorilla'),
(10202, 193817, 'Recipe: Overlord''s Vambraces of the Boar'),
(10202, 193818, 'Recipe: Overlord''s Vambraces of the Monkey'),
(10202, 193819, 'Recipe: Overlord''s Vambraces of the Whale'),
(10127, 193820, 'Recipe: Revenant Bracers of Strength'),
(10127, 193821, 'Recipe: Revenant Bracers of the Tiger'),
(10127, 193822, 'Recipe: Revenant Bracers of the Eagle'),
(14965, 193823, 'Recipe: High Chief''s Bindings of the Whale'),
(14965, 193824, 'Recipe: High Chief''s Bindings of Stamina'),
(14965, 193825, 'Recipe: High Chief''s Bindings of the Boar'),
(14923, 193826, 'Recipe: Lofty Armguards of the Gorilla'),
(14923, 193827, 'Recipe: Lofty Armguards of the Monkey'),
(14923, 193828, 'Recipe: Lofty Armguards of the Tiger'),
(10239, 193829, 'Recipe: Heavy Lamellar Vambraces of the Whale'),
(10239, 193830, 'Recipe: Heavy Lamellar Vambraces of the Monkey'),
(10239, 193831, 'Recipe: Heavy Lamellar Vambraces of the Eagle'),
(10171, 193832, 'Recipe: Templar Bracers of Stamina'),
(10171, 193833, 'Recipe: Templar Bracers of Strength'),
(10171, 193834, 'Recipe: Templar Bracers of the Tiger'),
(14974, 193835, 'Recipe: Glorious Bindings of Strength'),
(14974, 193836, 'Recipe: Glorious Bindings of the Gorilla'),
(14974, 193837, 'Recipe: Glorious Bindings of the Tiger'),
(10282, 193838, 'Recipe: Emerald Vambraces of the Boar'),
(10282, 193839, 'Recipe: Emerald Vambraces of the Gorilla'),
(10282, 193840, 'Recipe: Emerald Vambraces of the Whale'),
(14938, 193841, 'Recipe: Heroic Bracers of the Boar'),
(14938, 193842, 'Recipe: Heroic Bracers of the Gorilla'),
(14938, 193843, 'Recipe: Heroic Bracers of the Monkey'),
(10377, 193844, 'Recipe: Commander''s Vambraces of the Whale'),
(10377, 193845, 'Recipe: Commander''s Vambraces of the Tiger'),
(10377, 193846, 'Recipe: Commander''s Vambraces of the Wolf'),
(14983, 193847, 'Recipe: Exalted Armsplints of the Bear'),
(14983, 193848, 'Recipe: Exalted Armsplints of the Monkey'),
(14983, 193849, 'Recipe: Exalted Armsplints of the Eagle'),
(10391, 193850, 'Recipe: Hyperion Vambraces of the Boar'),
(10391, 193851, 'Recipe: Hyperion Vambraces of the Wolf'),
(10391, 193852, 'Recipe: Hyperion Vambraces of the Gorilla');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14903, 9285, 9972, 14941, 14910, 10094, 14956, 14914, 10202, 10127, 14965, 14923, 10239, 10171, 14974, 10282, 14938, 10377, 14983, 10391) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
