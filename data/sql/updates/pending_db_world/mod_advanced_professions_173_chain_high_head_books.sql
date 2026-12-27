-- Книги эскизов Кожевника: кольчуга 36+, шлем
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 3837 AND `stat_type1` = 4 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 14765 AND `stat_type2` = 4 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 4078 AND `stat_type2` = 3 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 1624 AND `stat_type2` = 3 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value1` = 14 WHERE `entry` = 14774 AND `stat_type1` = 7 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 14774 AND `stat_type2` = 4 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 4080 AND `stat_type2` = 5 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 8191 AND `stat_type1` = 7 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value3` = 12 WHERE `entry` = 8191 AND `stat_type3` = 5 AND `stat_value3` = 10;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 13128 AND `stat_type2` = 7 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 14785 AND `stat_type2` = 3 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8131 AND `stat_type2` = 5 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 8270 AND `stat_type1` = 7 AND `stat_value1` = 16;
UPDATE `item_template` SET `stat_value3` = 36 WHERE `entry` = 2245 AND `stat_type3` = 7 AND `stat_value3` = 32;
UPDATE `item_template` SET `stat_value3` = 18 WHERE `entry` = 8308 AND `stat_type3` = 6 AND `stat_value3` = 17;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1960210, 1960280, 1960320, 1960350);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1960210, 196021, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: High Bergg Helm'),
(1960210, 4304, 0, 33.3333, 0, 1, 1, 1, 1, 'Thick Leather'),
(1960210, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1960210, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1960210, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1960280, 196028, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Helm of Narv'),
(1960280, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1960280, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1960280, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1960320, 196032, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Carrion Scorpid Helm'),
(1960320, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1960320, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1960350, 196035, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Infernal Headcage'),
(1960350, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1960350, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1960350, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3837, 196012, 'Recipe: Golden Scale Coif'),
(14765, 196013, 'Recipe: Enduring Circlet'),
(4078, 196014, 'Recipe: Chief Brigadier Coif'),
(10542, 196015, 'Recipe: Goblin Mining Helmet'),
(1624, 196016, 'Recipe: Skullsplitter Helm'),
(14774, 196017, 'Recipe: Ravager''s Crown'),
(4080, 196018, 'Recipe: Blackforge Cowl'),
(7931, 196019, 'Recipe: Mithril Coif'),
(8191, 196020, 'Recipe: Turtle Scale Helm'),
(13128, 196021, 'Recipe: High Bergg Helm'),
(14785, 196022, 'Recipe: Khan''s Helmet'),
(8131, 196023, 'Recipe: Myrmidon''s Helm'),
(8208, 196024, 'Recipe: Tough Scorpid Helm'),
(14795, 196025, 'Recipe: Protector Helm'),
(8270, 196026, 'Recipe: Ebonhold Helmet'),
(14804, 196027, 'Recipe: Bloodlust Helm'),
(2245, 196028, 'Recipe: Helm of Narv'),
(12417, 196029, 'Recipe: Radiant Circlet'),
(15080, 196030, 'Recipe: Heavy Scorpid Helm'),
(8308, 196031, 'Recipe: Hero''s Band'),
(18479, 196032, 'Recipe: Carrion Scorpid Helm'),
(12636, 196033, 'Recipe: Helm of the Great Chief'),
(14814, 196034, 'Recipe: Warstrike Helmet'),
(18546, 196035, 'Recipe: Infernal Headcage'),
(23493, 196036, 'Recipe: Fel Iron Chain Coif');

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
(9870, 196037, 'Recipe: Renegade Circlet of the Boar'),
(9870, 196038, 'Recipe: Renegade Circlet of the Whale'),
(9870, 196039, 'Recipe: Renegade Circlet of the Monkey'),
(15558, 196040, 'Recipe: Pillager''s Crown of the Boar'),
(15558, 196041, 'Recipe: Pillager''s Crown of the Eagle'),
(15558, 196042, 'Recipe: Pillager''s Crown of the Tiger'),
(7456, 196043, 'Recipe: Knight''s Headguard of the Gorilla'),
(7456, 196044, 'Recipe: Knight''s Headguard of the Whale'),
(7456, 196045, 'Recipe: Knight''s Headguard of the Bear'),
(15572, 196046, 'Recipe: Marauder''s Circlet of the Boar'),
(15572, 196047, 'Recipe: Marauder''s Circlet of the Gorilla'),
(15572, 196048, 'Recipe: Marauder''s Circlet of the Monkey'),
(15580, 196049, 'Recipe: Sparkleshell Headwrap of the Wolf'),
(15580, 196050, 'Recipe: Sparkleshell Headwrap of Intellect'),
(15580, 196051, 'Recipe: Sparkleshell Headwrap of the Falcon'),
(9902, 196052, 'Recipe: Jazeraint Helm of the Wolf'),
(9902, 196053, 'Recipe: Jazeraint Helm of the Owl'),
(9902, 196054, 'Recipe: Jazeraint Helm of the Tiger'),
(7488, 196055, 'Recipe: Captain''s Circlet of the Whale'),
(7488, 196056, 'Recipe: Captain''s Circlet of the Bear'),
(7488, 196057, 'Recipe: Captain''s Circlet of the Eagle'),
(15593, 196058, 'Recipe: Steadfast Coronet of Intellect'),
(15593, 196059, 'Recipe: Steadfast Coronet of the Monkey'),
(15593, 196060, 'Recipe: Steadfast Coronet of the Falcon'),
(9932, 196061, 'Recipe: Brigade Circlet of the Whale'),
(9932, 196062, 'Recipe: Brigade Circlet of the Eagle'),
(9932, 196063, 'Recipe: Brigade Circlet of the Falcon'),
(15602, 196064, 'Recipe: Ancient Crown of the Wolf'),
(15602, 196065, 'Recipe: Ancient Crown of the Owl'),
(15602, 196066, 'Recipe: Ancient Crown of the Tiger'),
(15615, 196067, 'Recipe: Bonelink Helmet of the Wolf'),
(15615, 196068, 'Recipe: Bonelink Helmet of the Bear'),
(15615, 196069, 'Recipe: Bonelink Helmet of the Falcon'),
(7540, 196070, 'Recipe: Champion''s Helmet of the Bear'),
(7540, 196071, 'Recipe: Champion''s Helmet of the Monkey'),
(7540, 196072, 'Recipe: Champion''s Helmet of the Eagle'),
(9963, 196073, 'Recipe: Warmonger''s Circlet of Stamina'),
(9963, 196074, 'Recipe: Warmonger''s Circlet of the Falcon'),
(9963, 196075, 'Recipe: Warmonger''s Circlet of the Tiger'),
(15623, 196076, 'Recipe: Gryphon Mail Crown of Intellect'),
(15623, 196077, 'Recipe: Gryphon Mail Crown of the Monkey'),
(15623, 196078, 'Recipe: Gryphon Mail Crown of the Owl'),
(10083, 196079, 'Recipe: Lord''s Crown of Intellect'),
(10083, 196080, 'Recipe: Lord''s Crown of the Whale'),
(10083, 196081, 'Recipe: Lord''s Crown of Stamina'),
(15634, 196082, 'Recipe: Formidable Circlet of the Wolf'),
(15634, 196083, 'Recipe: Formidable Circlet of the Eagle'),
(15634, 196084, 'Recipe: Formidable Circlet of the Tiger'),
(10198, 196085, 'Recipe: Crusader''s Helm of Intellect'),
(10198, 196086, 'Recipe: Crusader''s Helm of the Bear'),
(10198, 196087, 'Recipe: Crusader''s Helm of the Owl'),
(15645, 196088, 'Recipe: Ironhide Helmet of the Boar'),
(15645, 196089, 'Recipe: Ironhide Helmet of Intellect'),
(15645, 196090, 'Recipe: Ironhide Helmet of the Tiger'),
(15651, 196091, 'Recipe: Merciless Crown of the Boar'),
(15651, 196092, 'Recipe: Merciless Crown of the Wolf'),
(15651, 196093, 'Recipe: Merciless Crown of the Tiger'),
(10123, 196094, 'Recipe: Ornate Circlet of the Boar'),
(10123, 196095, 'Recipe: Ornate Circlet of the Monkey'),
(10123, 196096, 'Recipe: Ornate Circlet of the Tiger'),
(10235, 196097, 'Recipe: Engraved Helm of the Whale'),
(10235, 196098, 'Recipe: Engraved Helm of the Monkey'),
(10235, 196099, 'Recipe: Engraved Helm of the Falcon'),
(15664, 196100, 'Recipe: Impenetrable Helmet of the Bear'),
(15664, 196101, 'Recipe: Impenetrable Helmet of the Monkey'),
(15664, 196102, 'Recipe: Impenetrable Helmet of the Falcon'),
(15670, 196103, 'Recipe: Magnificent Helmet of the Whale'),
(15670, 196104, 'Recipe: Magnificent Helmet of the Monkey'),
(15670, 196105, 'Recipe: Magnificent Helmet of the Tiger'),
(10160, 196106, 'Recipe: Mercurial Circlet of the Wolf'),
(10160, 196107, 'Recipe: Mercurial Circlet of the Bear'),
(10160, 196108, 'Recipe: Mercurial Circlet of the Owl'),
(10272, 196109, 'Recipe: Masterwork Circlet of the Boar'),
(10272, 196110, 'Recipe: Masterwork Circlet of the Eagle'),
(10272, 196111, 'Recipe: Masterwork Circlet of the Falcon'),
(15684, 196112, 'Recipe: Triumphant Skullcap of the Whale'),
(15684, 196113, 'Recipe: Triumphant Skullcap of the Falcon'),
(15684, 196114, 'Recipe: Triumphant Skullcap of the Tiger');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9870, 15558, 7456, 15572, 15580, 9902, 7488, 15593, 9932, 15602, 15615, 7540, 9963, 15623, 10083, 15634, 10198, 15645, 15651, 10123, 10235, 15664, 15670, 10160, 10272, 15684) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
