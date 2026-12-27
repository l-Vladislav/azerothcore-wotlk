-- Книги эскизов Портного: мантии 22-40
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 6465 AND `stat_type1` = 4 AND `stat_value1` = 2;
UPDATE `item_template` SET `stat_value2` = 1 WHERE `entry` = 6264 AND `stat_type2` = 5 AND `stat_value2` = 2;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 14371 AND `stat_type1` = 3 AND `stat_value1` = 3;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 3569 AND `stat_type2` = 6 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 3569 AND `stat_type1` = 7 AND `stat_value1` = 4;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 3069 AND `stat_type1` = 6 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 14405 AND `stat_type2` = 5 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 14405 AND `stat_type1` = 3 AND `stat_value1` = 4;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 4476 AND `stat_type2` = 3 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 7728 AND `stat_type3` = 5 AND `stat_value3` = 12;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 7728 AND `stat_type1` = 6 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value3` = 4 WHERE `entry` = 4038 AND `stat_type3` = 6 AND `stat_value3` = 8;
UPDATE `item_template` SET `stat_value1` = 11 WHERE `entry` = 7054 AND `stat_type1` = 5 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 7054 AND `stat_type2` = 6 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value3` = 13 WHERE `entry` = 14413 AND `stat_type3` = 6 AND `stat_value3` = 15;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 14413 AND `stat_type2` = 4 AND `stat_value2` = 2;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 7063 AND `stat_type1` = 5 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 7063 AND `stat_type2` = 6 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 10001 AND `stat_type2` = 5 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value2` = 15 WHERE `entry` = 14425 AND `stat_type2` = 5 AND `stat_value2` = 16;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1987160, 1987170, 1987210, 1987310, 1987340, 1987350, 1987380, 1987400);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1987160, 198716, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Robe of the Moccasin'),
(1987160, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1987160, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1987160, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1987170, 198717, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Bloody Apron'),
(1987170, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1987170, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1987210, 198721, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Black Velvet Robes'),
(1987210, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1987210, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1987310, 198731, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Death Speaker Robes'),
(1987310, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1987310, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1987310, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1987340, 198734, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Beastwalker Robe'),
(1987340, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1987340, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1987340, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1987350, 198735, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Beguiler Robes'),
(1987350, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1987350, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1987350, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1987380, 198738, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Robe of Doan'),
(1987380, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1987380, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1987400, 198740, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Robe of the Magi'),
(1987400, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1987400, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(6465, 198716, 'Recipe: Robe of the Moccasin'),
(6226, 198717, 'Recipe: Bloody Apron'),
(6264, 198718, 'Recipe: Greater Adept''s Robe'),
(14371, 198719, 'Recipe: Mystic''s Robe'),
(2034, 198720, 'Recipe: Scholarly Robes'),
(2800, 198721, 'Recipe: Black Velvet Robes'),
(3072, 198722, 'Recipe: Smoldering Robe'),
(3569, 198723, 'Recipe: Vicar''s Robe'),
(2566, 198724, 'Recipe: Sacrificial Robes'),
(3069, 198725, 'Recipe: Bright Robe'),
(5766, 198726, 'Recipe: Lesser Wizard''s Robe'),
(14380, 198727, 'Recipe: Sanguine Robe'),
(5770, 198728, 'Recipe: Robes of Arcana'),
(1297, 198729, 'Recipe: Robes of the Shadowcaster'),
(4035, 198730, 'Recipe: Silver-thread Robe'),
(6682, 198731, 'Recipe: Death Speaker Robes'),
(14405, 198732, 'Recipe: Resilient Robe'),
(1997, 198733, 'Recipe: Pressed Felt Robe'),
(4476, 198734, 'Recipe: Beastwalker Robe'),
(7728, 198735, 'Recipe: Beguiler Robes'),
(4038, 198736, 'Recipe: Nightsky Robe'),
(7054, 198737, 'Recipe: Robe of Power'),
(7711, 198738, 'Recipe: Robe of Doan'),
(14413, 198739, 'Recipe: Stonecloth Robe'),
(1716, 198740, 'Recipe: Robe of the Magi'),
(6415, 198741, 'Recipe: Aurora Robe'),
(7063, 198742, 'Recipe: Crimson Silk Robe'),
(10001, 198743, 'Recipe: Black Mageweave Robe'),
(10004, 198744, 'Recipe: Shadoweave Robe'),
(14425, 198745, 'Recipe: Silksand Wraps'),
(10042, 198746, 'Recipe: Cindercloth Robe');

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
(14172, 198747, 'Recipe: Buccaneer''s Robes of Intellect'),
(14172, 198748, 'Recipe: Buccaneer''s Robes of the Whale'),
(14172, 198749, 'Recipe: Buccaneer''s Robes of the Owl'),
(14127, 198750, 'Recipe: Ritual Shroud of Intellect'),
(14127, 198751, 'Recipe: Ritual Shroud of the Eagle'),
(14127, 198752, 'Recipe: Ritual Shroud of Shadow Wrath'),
(6569, 198753, 'Recipe: Shimmering Robe of the Whale'),
(6569, 198754, 'Recipe: Shimmering Robe of the Eagle'),
(6569, 198755, 'Recipe: Shimmering Robe of the Owl'),
(14163, 198756, 'Recipe: Pagan Wraps of Spirit'),
(14163, 198757, 'Recipe: Pagan Wraps of Intellect'),
(14163, 198758, 'Recipe: Pagan Wraps of the Eagle'),
(9773, 198759, 'Recipe: Greenweave Robe of Intellect'),
(9773, 198760, 'Recipe: Greenweave Robe of the Eagle'),
(9773, 198761, 'Recipe: Greenweave Robe of Stamina'),
(9798, 198762, 'Recipe: Ivycloth Robe of the Whale'),
(9798, 198763, 'Recipe: Ivycloth Robe of the Eagle'),
(9798, 198764, 'Recipe: Ivycloth Robe of the Owl'),
(14184, 198765, 'Recipe: Watcher''s Robes of Spirit'),
(14184, 198766, 'Recipe: Watcher''s Robes of the Whale'),
(14184, 198767, 'Recipe: Watcher''s Robes of the Eagle'),
(14192, 198768, 'Recipe: Raincaller Robes of the Whale'),
(14192, 198769, 'Recipe: Raincaller Robes of the Eagle'),
(14192, 198770, 'Recipe: Raincaller Robes of the Owl'),
(6610, 198771, 'Recipe: Sage''s Robe of the Whale'),
(6610, 198772, 'Recipe: Sage''s Robe of the Eagle'),
(6610, 198773, 'Recipe: Sage''s Robe of Arcane Wrath'),
(9826, 198774, 'Recipe: Durable Robe of Intellect'),
(9826, 198775, 'Recipe: Durable Robe of Shadow Wrath'),
(9826, 198776, 'Recipe: Durable Robe of Stamina'),
(7369, 198777, 'Recipe: Elder''s Robe of Spirit'),
(7369, 198778, 'Recipe: Elder''s Robe of Intellect'),
(7369, 198779, 'Recipe: Elder''s Robe of the Eagle'),
(14204, 198780, 'Recipe: Thistlefur Robe of Intellect'),
(14204, 198781, 'Recipe: Thistlefur Robe of Arcane Wrath'),
(14204, 198782, 'Recipe: Thistlefur Robe of Stamina'),
(14213, 198783, 'Recipe: Vital Raiment of Intellect'),
(14213, 198784, 'Recipe: Vital Raiment of Arcane Wrath'),
(14213, 198785, 'Recipe: Vital Raiment of Shadow Wrath'),
(9852, 198786, 'Recipe: Conjurer''s Robe of Spirit'),
(9852, 198787, 'Recipe: Conjurer''s Robe of the Whale'),
(9852, 198788, 'Recipe: Conjurer''s Robe of the Owl'),
(7430, 198789, 'Recipe: Twilight Robe of Spirit'),
(7430, 198790, 'Recipe: Twilight Robe of the Whale'),
(7430, 198791, 'Recipe: Twilight Robe of the Eagle'),
(14225, 198792, 'Recipe: Geomancer''s Wraps of Intellect'),
(14225, 198793, 'Recipe: Geomancer''s Wraps of the Eagle'),
(14225, 198794, 'Recipe: Geomancer''s Wraps of the Owl'),
(14234, 198795, 'Recipe: Embersilk Robes of Intellect'),
(14234, 198796, 'Recipe: Embersilk Robes of the Whale'),
(14234, 198797, 'Recipe: Embersilk Robes of the Eagle'),
(9884, 198798, 'Recipe: Sorcerer Robe of Spirit'),
(9884, 198799, 'Recipe: Sorcerer Robe of Intellect'),
(9884, 198800, 'Recipe: Sorcerer Robe of the Whale'),
(7468, 198801, 'Recipe: Regal Robe of Spirit'),
(7468, 198802, 'Recipe: Regal Robe of Intellect'),
(7468, 198803, 'Recipe: Regal Robe of the Eagle');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14172, 14127, 6569, 14163, 9773, 9798, 14184, 14192, 6610, 9826, 7369, 14204, 14213, 9852, 7430, 14225, 14234, 9884, 7468) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
