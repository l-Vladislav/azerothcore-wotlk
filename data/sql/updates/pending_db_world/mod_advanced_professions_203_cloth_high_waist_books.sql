-- Книги эскизов Портного: ткань 36+, пояс
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 4736 AND `stat_type2` = 5 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 4736 AND `stat_type1` = 7 AND `stat_value1` = 4;
UPDATE `item_template` SET `stat_value2` = 16 WHERE `entry` = 8114 AND `stat_type2` = 5 AND `stat_value2` = 13;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1980950, 1981030, 1981040, 1981100, 1981130);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1980950, 198095, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Monogrammed Sash'),
(1980950, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1980950, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1981030, 198103, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Chloromesh Girdle'),
(1981030, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1981030, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1981040, 198104, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Serenity Belt'),
(1981040, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1981040, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1981100, 198110, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Oddly Magical Belt'),
(1981100, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1981100, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1981130, 198113, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Belt of the Dark Bog'),
(1981130, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1981130, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1981130, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3985, 198095, 'Recipe: Monogrammed Sash'),
(4329, 198096, 'Recipe: Star Belt'),
(4736, 198097, 'Recipe: Mistscape Sash'),
(14435, 198098, 'Recipe: Windchaser Cinch'),
(8114, 198099, 'Recipe: Hibernal Sash'),
(14446, 198100, 'Recipe: Venomshroud Belt'),
(8253, 198101, 'Recipe: Imperial Red Sash'),
(13856, 198102, 'Recipe: Runecloth Belt'),
(17750, 198103, 'Recipe: Chloromesh Girdle'),
(13144, 198104, 'Recipe: Serenity Belt'),
(14143, 198105, 'Recipe: Ghostweave Belt'),
(14454, 198106, 'Recipe: Highborne Cord'),
(8291, 198107, 'Recipe: Arcane Sash'),
(19047, 198108, 'Recipe: Wisdom of the Timbermaw'),
(14465, 198109, 'Recipe: Elunarian Belt'),
(18475, 198110, 'Recipe: Oddly Magical Belt'),
(18405, 198111, 'Recipe: Belt of the Archmage'),
(20539, 198112, 'Recipe: Runed Stygian Belt'),
(20625, 198113, 'Recipe: Belt of the Dark Bog');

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
(7476, 198114, 'Recipe: Regal Sash of the Whale'),
(7476, 198115, 'Recipe: Regal Sash of the Eagle'),
(7476, 198116, 'Recipe: Regal Sash of the Owl'),
(14245, 198117, 'Recipe: Darkmist Girdle of the Wolf'),
(14245, 198118, 'Recipe: Darkmist Girdle of the Whale'),
(14245, 198119, 'Recipe: Darkmist Girdle of the Eagle'),
(14255, 198120, 'Recipe: Lunar Belt of the Wolf'),
(14255, 198121, 'Recipe: Lunar Belt of Intellect'),
(14255, 198122, 'Recipe: Lunar Belt of the Whale'),
(9906, 198123, 'Recipe: Royal Sash of the Whale'),
(9906, 198124, 'Recipe: Royal Sash of the Eagle'),
(9906, 198125, 'Recipe: Royal Sash of the Owl'),
(14258, 198126, 'Recipe: Bloodwoven Cord of the Whale'),
(14258, 198127, 'Recipe: Bloodwoven Cord of the Eagle'),
(14258, 198128, 'Recipe: Bloodwoven Cord of the Owl'),
(7526, 198129, 'Recipe: Gossamer Belt of the Whale'),
(7526, 198130, 'Recipe: Gossamer Belt of the Eagle'),
(7526, 198131, 'Recipe: Gossamer Belt of Healing'),
(14276, 198132, 'Recipe: Gaea''s Belt of the Wolf'),
(14276, 198133, 'Recipe: Gaea''s Belt of the Whale'),
(14276, 198134, 'Recipe: Gaea''s Belt of the Owl'),
(9945, 198135, 'Recipe: Abjurer''s Sash of the Whale'),
(9945, 198136, 'Recipe: Abjurer''s Sash of the Eagle'),
(9945, 198137, 'Recipe: Abjurer''s Sash of the Owl'),
(10066, 198138, 'Recipe: Duskwoven Sash of Intellect'),
(10066, 198139, 'Recipe: Duskwoven Sash of the Eagle'),
(10066, 198140, 'Recipe: Duskwoven Sash of the Owl'),
(14286, 198141, 'Recipe: Opulent Belt of the Wolf'),
(14286, 198142, 'Recipe: Opulent Belt of Intellect'),
(14286, 198143, 'Recipe: Opulent Belt of the Whale'),
(14289, 198144, 'Recipe: Arachnidian Girdle of Intellect'),
(14289, 198145, 'Recipe: Arachnidian Girdle of the Whale'),
(14289, 198146, 'Recipe: Arachnidian Girdle of Fiery Wrath'),
(10180, 198147, 'Recipe: Mystical Belt of the Wolf'),
(10180, 198148, 'Recipe: Mystical Belt of the Eagle'),
(10180, 198149, 'Recipe: Mystical Belt of the Owl'),
(10103, 198150, 'Recipe: Councillor''s Sash of the Wolf'),
(10103, 198151, 'Recipe: Councillor''s Sash of Intellect'),
(10103, 198152, 'Recipe: Councillor''s Sash of the Eagle'),
(14304, 198153, 'Recipe: Bonecaster''s Belt of the Wolf'),
(14304, 198154, 'Recipe: Bonecaster''s Belt of the Whale'),
(14304, 198155, 'Recipe: Bonecaster''s Belt of the Owl'),
(14309, 198156, 'Recipe: Celestial Belt of the Wolf'),
(14309, 198157, 'Recipe: Celestial Belt of the Whale'),
(14309, 198158, 'Recipe: Celestial Belt of the Owl'),
(10216, 198159, 'Recipe: Elegant Belt of the Wolf'),
(10216, 198160, 'Recipe: Elegant Belt of the Whale'),
(10216, 198161, 'Recipe: Elegant Belt of the Eagle'),
(14327, 198162, 'Recipe: Resplendent Belt of the Wolf'),
(14327, 198163, 'Recipe: Resplendent Belt of Intellect'),
(14327, 198164, 'Recipe: Resplendent Belt of the Eagle'),
(10144, 198165, 'Recipe: High Councillor''s Sash of the Whale'),
(10144, 198166, 'Recipe: High Councillor''s Sash of the Eagle'),
(10144, 198167, 'Recipe: High Councillor''s Sash of the Owl'),
(14337, 198168, 'Recipe: Eternal Cord of Restoration'),
(14337, 198169, 'Recipe: Eternal Cord of the Whale'),
(14337, 198170, 'Recipe: Eternal Cord of the Eagle'),
(10255, 198171, 'Recipe: Master''s Belt of Restoration'),
(10255, 198172, 'Recipe: Master''s Belt of the Owl'),
(10255, 198173, 'Recipe: Master''s Belt of the Falcon'),
(20664, 198174, 'Recipe: Abyssal Cloth Sash of Restoration'),
(20664, 198175, 'Recipe: Abyssal Cloth Sash of Sorcery');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7476, 14245, 14255, 9906, 14258, 7526, 14276, 9945, 10066, 14286, 14289, 10180, 10103, 14304, 14309, 10216, 14327, 10144, 14337, 10255, 20664) AND `Reference` = 0;

-- Условие добычи оригинала переходит на каждую его книгу.
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
  `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT c.`SourceTypeOrReferenceId`, c.`SourceGroup`, b.`book`, c.`SourceId`, c.`ElseGroup`, c.`ConditionTypeOrReference`,
  c.`ConditionTarget`, c.`ConditionValue1`, c.`ConditionValue2`, c.`ConditionValue3`, c.`NegativeCondition`, c.`ErrorType`, c.`ErrorTextId`, c.`ScriptName`, b.`comment`
FROM `conditions` c
JOIN `ap_tmp_book` b ON b.`original` = c.`SourceEntry`
JOIN `creature_loot_template` l ON l.`Entry` = c.`SourceGroup` AND l.`Item` = b.`book`
WHERE c.`SourceTypeOrReferenceId` = 1;
DELETE c FROM `conditions` c
JOIN `ap_tmp_book` b ON b.`original` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` = 1;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
