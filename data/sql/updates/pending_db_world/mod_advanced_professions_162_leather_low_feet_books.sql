-- Книги эскизов Кожевника: кожа 1-35, сапоги
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 11 WHERE `entry` = 2276 AND `stat_type1` = 3 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 2276 AND `stat_type2` = 7 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 14589 AND `stat_type2` = 3 AND `stat_value2` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1950350, 1950370, 1950420, 1950440);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1950350, 195035, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Footpads of the Fang'),
(1950350, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1950350, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1950350, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1950370, 195037, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Feet of the Lynx'),
(1950370, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1950370, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1950420, 195042, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gnomebot Operating Boots'),
(1950420, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1950420, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1950440, 195044, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Swampwalker Boots'),
(1950440, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1950440, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(2309, 195031, 'Recipe: Embossed Leather Boots'),
(2987, 195032, 'Recipe: Inscribed Leather Boots'),
(10402, 195033, 'Recipe: Blackened Defias Boots'),
(14560, 195034, 'Recipe: Prospector''s Boots'),
(10411, 195035, 'Recipe: Footpads of the Fang'),
(14568, 195036, 'Recipe: Bristlebark Boots'),
(1121, 195037, 'Recipe: Feet of the Lynx'),
(3057, 195038, 'Recipe: Forest Leather Boots'),
(4051, 195039, 'Recipe: Emblazoned Boots'),
(7754, 195040, 'Recipe: Harbinger Boots'),
(14579, 195041, 'Recipe: Dokebi Boots'),
(9450, 195042, 'Recipe: Gnomebot Operating Boots'),
(4055, 195043, 'Recipe: Insignia Boots'),
(2276, 195044, 'Recipe: Swampwalker Boots'),
(14589, 195045, 'Recipe: Hawkeye''s Shoes'),
(9382, 195046, 'Recipe: Tromping Miner''s Boots'),
(6420, 195047, 'Recipe: Glyphed Boots');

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
(6557, 195048, 'Recipe: Bard''s Boots of the Wolf'),
(6557, 195049, 'Recipe: Bard''s Boots of the Gorilla'),
(6557, 195050, 'Recipe: Bard''s Boots of Agility'),
(15012, 195051, 'Recipe: Lupine Slippers of the Whale'),
(15012, 195052, 'Recipe: Lupine Slippers of Stamina'),
(15012, 195053, 'Recipe: Lupine Slippers of the Falcon'),
(15305, 195054, 'Recipe: Feral Shoes of the Gorilla'),
(15305, 195055, 'Recipe: Feral Shoes of Spirit'),
(15305, 195056, 'Recipe: Feral Shoes of the Owl'),
(9776, 195057, 'Recipe: Bandit Boots of the Whale'),
(9776, 195058, 'Recipe: Bandit Boots of the Eagle'),
(9776, 195059, 'Recipe: Bandit Boots of the Tiger'),
(15111, 195060, 'Recipe: Rigid Moccasins of the Eagle'),
(15111, 195061, 'Recipe: Rigid Moccasins of Strength'),
(15111, 195062, 'Recipe: Rigid Moccasins of the Tiger'),
(6582, 195063, 'Recipe: Scouting Boots of the Boar'),
(6582, 195064, 'Recipe: Scouting Boots of the Whale'),
(6582, 195065, 'Recipe: Scouting Boots of the Falcon'),
(15330, 195066, 'Recipe: Wrangler''s Boots of the Monkey'),
(15330, 195067, 'Recipe: Wrangler''s Boots of the Eagle'),
(15330, 195068, 'Recipe: Wrangler''s Boots of the Owl'),
(9802, 195069, 'Recipe: Superior Boots of the Gorilla'),
(9802, 195070, 'Recipe: Superior Boots of the Whale'),
(9802, 195071, 'Recipe: Superior Boots of the Eagle'),
(6601, 195072, 'Recipe: Dervish Boots of the Wolf'),
(6601, 195073, 'Recipe: Dervish Boots of Agility'),
(6601, 195074, 'Recipe: Dervish Boots of the Falcon'),
(15121, 195075, 'Recipe: Robust Boots of the Wolf'),
(15121, 195076, 'Recipe: Robust Boots of Spirit'),
(15121, 195077, 'Recipe: Robust Boots of Stamina'),
(15341, 195078, 'Recipe: Pathfinder Footpads of Spirit'),
(15341, 195079, 'Recipe: Pathfinder Footpads of Agility'),
(15341, 195080, 'Recipe: Pathfinder Footpads of Stamina'),
(9828, 195081, 'Recipe: Scaled Leather Boots of the Gorilla'),
(9828, 195082, 'Recipe: Scaled Leather Boots of Stamina'),
(9828, 195083, 'Recipe: Scaled Leather Boots of the Owl'),
(15131, 195084, 'Recipe: Cutthroat''s Boots of the Gorilla'),
(15131, 195085, 'Recipe: Cutthroat''s Boots of the Monkey'),
(15131, 195086, 'Recipe: Cutthroat''s Boots of the Eagle'),
(7409, 195087, 'Recipe: Infiltrator Boots of the Wolf'),
(7409, 195088, 'Recipe: Infiltrator Boots of the Gorilla'),
(7409, 195089, 'Recipe: Infiltrator Boots of the Whale'),
(15350, 195090, 'Recipe: Headhunter''s Slippers of the Gorilla'),
(15350, 195091, 'Recipe: Headhunter''s Slippers of Agility'),
(15350, 195092, 'Recipe: Headhunter''s Slippers of the Falcon'),
(15142, 195093, 'Recipe: Ghostwalker Boots of Spirit'),
(15142, 195094, 'Recipe: Ghostwalker Boots of the Owl'),
(15142, 195095, 'Recipe: Ghostwalker Boots of the Falcon'),
(9856, 195096, 'Recipe: Archer''s Boots of the Whale'),
(9856, 195097, 'Recipe: Archer''s Boots of the Eagle'),
(9856, 195098, 'Recipe: Archer''s Boots of the Owl'),
(7444, 195099, 'Recipe: Sentinel Boots of Spirit'),
(7444, 195100, 'Recipe: Sentinel Boots of Agility'),
(7444, 195101, 'Recipe: Sentinel Boots of the Eagle'),
(15362, 195102, 'Recipe: Trickster''s Boots of the Wolf'),
(15362, 195103, 'Recipe: Trickster''s Boots of the Gorilla'),
(15362, 195104, 'Recipe: Trickster''s Boots of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (6557, 15012, 15305, 9776, 15111, 6582, 15330, 9802, 6601, 15121, 15341, 9828, 15131, 7409, 15350, 15142, 9856, 7444, 15362) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
