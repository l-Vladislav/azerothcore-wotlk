-- Книги эскизов Кожевника: кожа 1-35, поножи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 2962 AND `stat_type1` = 3 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 7280 AND `stat_type1` = 7 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 3287 AND `stat_type1` = 4 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 3287 AND `stat_type2` = 3 AND `stat_value2` = 1;
UPDATE `item_template` SET `stat_value1` = 7 WHERE `entry` = 3022 AND `stat_type1` = 3 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 13114 AND `stat_type1` = 3 AND `stat_value1` = 14;
UPDATE `item_template` SET `stat_value3` = 3 WHERE `entry` = 13114 AND `stat_type3` = 7 AND `stat_value3` = 4;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 13114 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value1` = 7 WHERE `entry` = 5962 AND `stat_type1` = 5 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value3` = 6 WHERE `entry` = 5963 AND `stat_type3` = 3 AND `stat_value3` = 7;
UPDATE `item_template` SET `stat_value2` = 7 WHERE `entry` = 4054 AND `stat_type2` = 6 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 4054 AND `stat_type1` = 3 AND `stat_value1` = 9;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1949370, 1949450, 1949470, 1949480, 1949560, 1949620);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1949370, 194937, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Burnt Leather Breeches'),
(1949370, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1949370, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1949450, 194945, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Stonemason Trousers'),
(1949450, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1949450, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1949470, 194947, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Brambleweed Leggings'),
(1949470, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1949470, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1949480, 194948, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Smelting Pants'),
(1949480, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1949480, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1949480, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1949560, 194956, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Troll''s Bane Leggings'),
(1949560, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1949560, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1949560, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1949620, 194962, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ferine Leggings'),
(1949620, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1949620, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1949620, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(2962, 194937, 'Recipe: Burnt Leather Breeches'),
(7280, 194938, 'Recipe: Rugged Leather Pants'),
(3287, 194939, 'Recipe: Tribal Pants'),
(4242, 194940, 'Recipe: Embossed Leather Pants'),
(2974, 194941, 'Recipe: Hunting Pants'),
(3315, 194942, 'Recipe: Ceremonial Leather Loincloth'),
(10400, 194943, 'Recipe: Blackened Defias Leggings'),
(7282, 194944, 'Recipe: Light Leather Pants'),
(1934, 194945, 'Recipe: Stonemason Trousers'),
(2986, 194946, 'Recipe: Inscribed Leather Pants'),
(5422, 194947, 'Recipe: Brambleweed Leggings'),
(5199, 194948, 'Recipe: Smelting Pants'),
(5958, 194949, 'Recipe: Fine Leather Pants'),
(14565, 194950, 'Recipe: Prospector''s Woolies'),
(3022, 194951, 'Recipe: Bluegill Breeches'),
(5961, 194952, 'Recipe: Dark Leather Pants'),
(3056, 194953, 'Recipe: Forest Leather Pants'),
(14574, 194954, 'Recipe: Bristlebark Britches'),
(2233, 194955, 'Recipe: Shadow Weaver Leggings'),
(13114, 194956, 'Recipe: Troll''s Bane Leggings'),
(4050, 194957, 'Recipe: Emblazoned Leggings'),
(5962, 194958, 'Recipe: Guardian Pants'),
(14585, 194959, 'Recipe: Dokebi Leggings'),
(7373, 194960, 'Recipe: Dusky Leather Leggings'),
(5963, 194961, 'Recipe: Barbaric Leggings'),
(6690, 194962, 'Recipe: Ferine Leggings'),
(4054, 194963, 'Recipe: Insignia Leggings'),
(14595, 194964, 'Recipe: Hawkeye''s Breeches');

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
(15009, 194965, 'Recipe: Primal Leggings of Spirit'),
(15009, 194966, 'Recipe: Primal Leggings of the Bear'),
(15009, 194967, 'Recipe: Primal Leggings of the Owl'),
(6269, 194968, 'Recipe: Pioneer Trousers of Agility'),
(6269, 194969, 'Recipe: Pioneer Trousers of the Bear'),
(6269, 194970, 'Recipe: Pioneer Trousers of the Owl'),
(9756, 194971, 'Recipe: Gypsy Trousers of the Gorilla'),
(9756, 194972, 'Recipe: Gypsy Trousers of the Eagle'),
(9756, 194973, 'Recipe: Gypsy Trousers of the Falcon'),
(15303, 194974, 'Recipe: Grizzly Pants of the Wolf'),
(15303, 194975, 'Recipe: Grizzly Pants of Spirit'),
(15303, 194976, 'Recipe: Grizzly Pants of the Monkey'),
(6553, 194977, 'Recipe: Bard''s Trousers of the Gorilla'),
(6553, 194978, 'Recipe: Bard''s Trousers of the Eagle'),
(6553, 194979, 'Recipe: Bard''s Trousers of the Owl'),
(15017, 194980, 'Recipe: Lupine Leggings of Spirit'),
(15017, 194981, 'Recipe: Lupine Leggings of the Bear'),
(15017, 194982, 'Recipe: Lupine Leggings of the Monkey'),
(15312, 194983, 'Recipe: Feral Leggings of the Gorilla'),
(15312, 194984, 'Recipe: Feral Leggings of the Bear'),
(15312, 194985, 'Recipe: Feral Leggings of the Falcon'),
(9781, 194986, 'Recipe: Bandit Pants of the Bear'),
(9781, 194987, 'Recipe: Bandit Pants of the Eagle'),
(9781, 194988, 'Recipe: Bandit Pants of the Falcon'),
(6587, 194989, 'Recipe: Scouting Trousers of Spirit'),
(6587, 194990, 'Recipe: Scouting Trousers of the Monkey'),
(6587, 194991, 'Recipe: Scouting Trousers of the Owl'),
(15117, 194992, 'Recipe: Rigid Leggings of the Gorilla'),
(15117, 194993, 'Recipe: Rigid Leggings of the Whale'),
(15117, 194994, 'Recipe: Rigid Leggings of the Monkey'),
(15336, 194995, 'Recipe: Wrangler''s Leggings of the Gorilla'),
(15336, 194996, 'Recipe: Wrangler''s Leggings of Spirit'),
(15336, 194997, 'Recipe: Wrangler''s Leggings of the Bear'),
(9808, 194998, 'Recipe: Superior Leggings of Spirit'),
(9808, 194999, 'Recipe: Superior Leggings of Agility'),
(9808, 195000, 'Recipe: Superior Leggings of the Falcon'),
(15126, 195001, 'Recipe: Robust Leggings of the Whale'),
(15126, 195002, 'Recipe: Robust Leggings of the Bear'),
(15126, 195003, 'Recipe: Robust Leggings of the Falcon'),
(6607, 195004, 'Recipe: Dervish Leggings of the Wolf'),
(6607, 195005, 'Recipe: Dervish Leggings of the Whale'),
(6607, 195006, 'Recipe: Dervish Leggings of the Monkey'),
(15344, 195007, 'Recipe: Pathfinder Pants of the Bear'),
(15344, 195008, 'Recipe: Pathfinder Pants of the Eagle'),
(15344, 195009, 'Recipe: Pathfinder Pants of the Owl'),
(9833, 195010, 'Recipe: Scaled Leather Leggings of Spirit'),
(9833, 195011, 'Recipe: Scaled Leather Leggings of the Eagle'),
(9833, 195012, 'Recipe: Scaled Leather Leggings of the Falcon'),
(15139, 195013, 'Recipe: Cutthroat''s Pants of the Gorilla'),
(15139, 195014, 'Recipe: Cutthroat''s Pants of the Bear'),
(15139, 195015, 'Recipe: Cutthroat''s Pants of the Falcon'),
(7414, 195016, 'Recipe: Infiltrator Pants of the Gorilla'),
(7414, 195017, 'Recipe: Infiltrator Pants of Agility'),
(7414, 195018, 'Recipe: Infiltrator Pants of the Monkey'),
(15358, 195019, 'Recipe: Headhunter''s Woolies of Spirit'),
(15358, 195020, 'Recipe: Headhunter''s Woolies of the Eagle'),
(15358, 195021, 'Recipe: Headhunter''s Woolies of the Falcon'),
(15151, 195022, 'Recipe: Ghostwalker Legguards of the Gorilla'),
(15151, 195023, 'Recipe: Ghostwalker Legguards of Agility'),
(15151, 195024, 'Recipe: Ghostwalker Legguards of the Monkey'),
(9862, 195025, 'Recipe: Archer''s Trousers of the Gorilla'),
(9862, 195026, 'Recipe: Archer''s Trousers of the Monkey'),
(9862, 195027, 'Recipe: Archer''s Trousers of the Falcon'),
(7440, 195028, 'Recipe: Sentinel Trousers of the Wolf'),
(7440, 195029, 'Recipe: Sentinel Trousers of Spirit'),
(7440, 195030, 'Recipe: Sentinel Trousers of the Bear');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15009, 6269, 9756, 15303, 6553, 15017, 15312, 9781, 6587, 15117, 15336, 9808, 15126, 6607, 15344, 9833, 15139, 7414, 15358, 15151, 9862, 7440) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
