-- Книги эскизов Кожевника: кожа 1-35, наручи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 14569 AND `stat_type2` = 4 AND `stat_value2` = 2;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 3230 AND `stat_type1` = 7 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 2017 AND `stat_type1` = 7 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 18948 AND `stat_type1` = 7 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 18948 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 4259 AND `stat_type1` = 3 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 4259 AND `stat_type2` = 6 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value1` = 7 WHERE `entry` = 7378 AND `stat_type1` = 3 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 4260 AND `stat_type2` = 6 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 4260 AND `stat_type1` = 5 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 13119 AND `stat_type1` = 6 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 13119 AND `stat_type2` = 5 AND `stat_value2` = 4;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1951090, 1951110, 1951120, 1951170, 1951270);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1951090, 195109, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Drakewing Bands'),
(1951090, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1951090, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1951110, 195111, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Black Wolf Bracers'),
(1951110, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1951110, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1951120, 195112, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Bands of Serra''kis'),
(1951120, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1951120, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1951170, 195117, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Jurassic Wristguards'),
(1951170, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1951170, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1951270, 195127, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Enchanted Kodo Bracers'),
(1951270, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1951270, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1951270, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3205, 195105, 'Recipe: Inscribed Leather Bracers'),
(14561, 195106, 'Recipe: Prospector''s Cuffs'),
(14569, 195107, 'Recipe: Bristlebark Bindings'),
(3202, 195108, 'Recipe: Forest Leather Bracers'),
(12999, 195109, 'Recipe: Drakewing Bands'),
(3204, 195110, 'Recipe: Deepwood Bracers'),
(3230, 195111, 'Recipe: Black Wolf Bracers'),
(6902, 195112, 'Recipe: Bands of Serra''kis'),
(14580, 195113, 'Recipe: Dokebi Bracers'),
(2017, 195114, 'Recipe: Glowing Leather Bracers'),
(4049, 195115, 'Recipe: Emblazoned Bracers'),
(897, 195116, 'Recipe: Madwolf Bracers'),
(6198, 195117, 'Recipe: Jurassic Wristguards'),
(18948, 195118, 'Recipe: Barbaric Bracers'),
(6410, 195119, 'Recipe: Insignia Bracers'),
(14590, 195120, 'Recipe: Hawkeye''s Bracers'),
(4259, 195121, 'Recipe: Green Leather Bracers'),
(4059, 195122, 'Recipe: Glyphed Bracers'),
(7378, 195123, 'Recipe: Dusky Bracers'),
(5783, 195124, 'Recipe: Murloc Scale Bracers'),
(7386, 195125, 'Recipe: Green Whelp Bracers'),
(4260, 195126, 'Recipe: Guardian Leather Bracers'),
(13119, 195127, 'Recipe: Enchanted Kodo Bracers');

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
(6556, 195128, 'Recipe: Bard''s Bracers of the Wolf'),
(6556, 195129, 'Recipe: Bard''s Bracers of the Whale'),
(6556, 195130, 'Recipe: Bard''s Bracers of the Eagle'),
(15306, 195131, 'Recipe: Feral Bindings of the Eagle'),
(15306, 195132, 'Recipe: Feral Bindings of the Owl'),
(15306, 195133, 'Recipe: Feral Bindings of the Falcon'),
(9777, 195134, 'Recipe: Bandit Bracers of the Whale'),
(9777, 195135, 'Recipe: Bandit Bracers of Agility'),
(9777, 195136, 'Recipe: Bandit Bracers of Stamina'),
(15112, 195137, 'Recipe: Rigid Bracelets of Spirit'),
(15112, 195138, 'Recipe: Rigid Bracelets of Intellect'),
(15112, 195139, 'Recipe: Rigid Bracelets of the Monkey'),
(6583, 195140, 'Recipe: Scouting Bracers of the Wolf'),
(6583, 195141, 'Recipe: Scouting Bracers of Intellect'),
(6583, 195142, 'Recipe: Scouting Bracers of Agility'),
(15331, 195143, 'Recipe: Wrangler''s Wristbands of Spirit'),
(15331, 195144, 'Recipe: Wrangler''s Wristbands of Intellect'),
(15331, 195145, 'Recipe: Wrangler''s Wristbands of Agility'),
(15122, 195146, 'Recipe: Robust Bracers of the Whale'),
(15122, 195147, 'Recipe: Robust Bracers of the Eagle'),
(15122, 195148, 'Recipe: Robust Bracers of the Falcon'),
(9803, 195149, 'Recipe: Superior Bracers of the Wolf'),
(9803, 195150, 'Recipe: Superior Bracers of the Whale'),
(9803, 195151, 'Recipe: Superior Bracers of the Monkey'),
(15348, 195152, 'Recipe: Pathfinder Bracers of the Whale'),
(15348, 195153, 'Recipe: Pathfinder Bracers of the Eagle'),
(15348, 195154, 'Recipe: Pathfinder Bracers of the Owl'),
(6602, 195155, 'Recipe: Dervish Bracers of the Monkey'),
(6602, 195156, 'Recipe: Dervish Bracers of the Owl'),
(6602, 195157, 'Recipe: Dervish Bracers of the Falcon'),
(9829, 195158, 'Recipe: Scaled Leather Bracers of the Wolf'),
(9829, 195159, 'Recipe: Scaled Leather Bracers of Spirit'),
(9829, 195160, 'Recipe: Scaled Leather Bracers of Agility'),
(15132, 195161, 'Recipe: Cutthroat''s Armguards of Intellect'),
(15132, 195162, 'Recipe: Cutthroat''s Armguards of Stamina'),
(15132, 195163, 'Recipe: Cutthroat''s Armguards of the Falcon'),
(15351, 195164, 'Recipe: Headhunter''s Bands of Intellect'),
(15351, 195165, 'Recipe: Headhunter''s Bands of the Owl'),
(15351, 195166, 'Recipe: Headhunter''s Bands of the Falcon'),
(7410, 195167, 'Recipe: Infiltrator Bracers of the Wolf'),
(7410, 195168, 'Recipe: Infiltrator Bracers of the Whale'),
(7410, 195169, 'Recipe: Infiltrator Bracers of Stamina'),
(15143, 195170, 'Recipe: Ghostwalker Bindings of the Whale'),
(15143, 195171, 'Recipe: Ghostwalker Bindings of the Monkey'),
(15143, 195172, 'Recipe: Ghostwalker Bindings of the Eagle'),
(9857, 195173, 'Recipe: Archer''s Bracers of Spirit'),
(9857, 195174, 'Recipe: Archer''s Bracers of the Eagle'),
(9857, 195175, 'Recipe: Archer''s Bracers of the Falcon'),
(7447, 195176, 'Recipe: Sentinel Bracers of the Wolf'),
(7447, 195177, 'Recipe: Sentinel Bracers of the Monkey'),
(7447, 195178, 'Recipe: Sentinel Bracers of the Owl'),
(15360, 195179, 'Recipe: Trickster''s Bindings of the Wolf'),
(15360, 195180, 'Recipe: Trickster''s Bindings of the Monkey'),
(15360, 195181, 'Recipe: Trickster''s Bindings of the Eagle'),
(9886, 195182, 'Recipe: Huntsman''s Bands of the Whale'),
(9886, 195183, 'Recipe: Huntsman''s Bands of Stamina'),
(9886, 195184, 'Recipe: Huntsman''s Bands of the Falcon'),
(15160, 195185, 'Recipe: Nocturnal Wristbands of Intellect'),
(15160, 195186, 'Recipe: Nocturnal Wristbands of the Monkey'),
(15160, 195187, 'Recipe: Nocturnal Wristbands of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (6556, 15306, 9777, 15112, 6583, 15331, 15122, 9803, 15348, 6602, 9829, 15132, 15351, 7410, 15143, 9857, 7447, 15360, 9886, 15160) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
