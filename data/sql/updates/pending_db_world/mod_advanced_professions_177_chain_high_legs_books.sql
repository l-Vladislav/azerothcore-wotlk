-- Книги эскизов Кожевника: кольчуга 36+, поножи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 6402 AND `stat_type2` = 6 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 14766 AND `stat_type1` = 4 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value3` = 10 WHERE `entry` = 14766 AND `stat_type3` = 3 AND `stat_value3` = 8;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 14775 AND `stat_type2` = 6 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 8185 AND `stat_type1` = 7 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value2` = 15 WHERE `entry` = 8132 AND `stat_type2` = 6 AND `stat_value2` = 14;
UPDATE `item_template` SET `stat_value1` = 15 WHERE `entry` = 8271 AND `stat_type1` = 7 AND `stat_value1` = 14;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1964300, 1964350, 1964440, 1964520, 1964530);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1964300, 196430, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Firemane Leggings'),
(1964300, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1964300, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1964300, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1964350, 196435, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Iridescent Scale Leggings'),
(1964350, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1964350, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1964440, 196444, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Windrunner Legguards'),
(1964440, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1964440, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1964520, 196452, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ancient Corroded Leggings'),
(1964520, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1964520, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1964520, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1964520, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1964530, 196453, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Leggings of the Demented Mind'),
(1964530, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1964530, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1964530, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1964530, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(6402, 196428, 'Recipe: Mail Combat Leggings'),
(14766, 196429, 'Recipe: Enduring Breeches'),
(13129, 196430, 'Recipe: Firemane Leggings'),
(4079, 196431, 'Recipe: Chief Brigadier Leggings'),
(7920, 196432, 'Recipe: Mithril Scale Pants'),
(7929, 196433, 'Recipe: Orcish War Leggings'),
(14775, 196434, 'Recipe: Ravager''s Woolies'),
(4478, 196435, 'Recipe: Iridescent Scale Leggings'),
(4084, 196436, 'Recipe: Blackforge Leggings'),
(8185, 196437, 'Recipe: Turtle Scale Leggings'),
(14786, 196438, 'Recipe: Khan''s Legguards'),
(8206, 196439, 'Recipe: Tough Scorpid Leggings'),
(8132, 196440, 'Recipe: Myrmidon''s Leggings'),
(14796, 196441, 'Recipe: Protector Legguards'),
(15046, 196442, 'Recipe: Green Dragonscale Leggings'),
(8271, 196443, 'Recipe: Ebonhold Leggings'),
(13130, 196444, 'Recipe: Windrunner Legguards'),
(14805, 196445, 'Recipe: Bloodlust Britches'),
(15079, 196446, 'Recipe: Heavy Scorpid Leggings'),
(20295, 196447, 'Recipe: Blue Dragonscale Leggings'),
(8309, 196448, 'Recipe: Hero''s Leggings'),
(12420, 196449, 'Recipe: Radiant Leggings'),
(14816, 196450, 'Recipe: Warstrike Legguards'),
(15052, 196451, 'Recipe: Black Dragonscale Leggings'),
(20617, 196452, 'Recipe: Ancient Corroded Leggings'),
(20638, 196453, 'Recipe: Leggings of the Demented Mind');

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
(15561, 196454, 'Recipe: Pillager''s Leggings of the Eagle'),
(15561, 196455, 'Recipe: Pillager''s Leggings of Strength'),
(15561, 196456, 'Recipe: Pillager''s Leggings of the Tiger'),
(9871, 196457, 'Recipe: Renegade Leggings of the Boar'),
(9871, 196458, 'Recipe: Renegade Leggings of Strength'),
(9871, 196459, 'Recipe: Renegade Leggings of the Tiger'),
(15573, 196460, 'Recipe: Marauder''s Leggings of the Gorilla'),
(15573, 196461, 'Recipe: Marauder''s Leggings of the Eagle'),
(15573, 196462, 'Recipe: Marauder''s Leggings of the Tiger'),
(7455, 196463, 'Recipe: Knight''s Legguards of the Bear'),
(7455, 196464, 'Recipe: Knight''s Legguards of the Monkey'),
(7455, 196465, 'Recipe: Knight''s Legguards of the Eagle'),
(15582, 196466, 'Recipe: Sparkleshell Legguards of the Wolf'),
(15582, 196467, 'Recipe: Sparkleshell Legguards of Spirit'),
(15582, 196468, 'Recipe: Sparkleshell Legguards of the Owl'),
(15596, 196469, 'Recipe: Steadfast Legplates of Agility'),
(15596, 196470, 'Recipe: Steadfast Legplates of the Owl'),
(15596, 196471, 'Recipe: Steadfast Legplates of the Falcon'),
(9903, 196472, 'Recipe: Jazeraint Leggings of the Gorilla'),
(9903, 196473, 'Recipe: Jazeraint Leggings of the Monkey'),
(9903, 196474, 'Recipe: Jazeraint Leggings of the Falcon'),
(7487, 196475, 'Recipe: Captain''s Leggings of the Gorilla'),
(7487, 196476, 'Recipe: Captain''s Leggings of Agility'),
(7487, 196477, 'Recipe: Captain''s Leggings of the Monkey'),
(15607, 196478, 'Recipe: Ancient Legguards of Spirit'),
(15607, 196479, 'Recipe: Ancient Legguards of the Bear'),
(15607, 196480, 'Recipe: Ancient Legguards of the Eagle'),
(9933, 196481, 'Recipe: Brigade Leggings of the Wolf'),
(9933, 196482, 'Recipe: Brigade Leggings of the Whale'),
(9933, 196483, 'Recipe: Brigade Leggings of the Eagle'),
(15616, 196484, 'Recipe: Bonelink Legplates of the Wolf'),
(15616, 196485, 'Recipe: Bonelink Legplates of Spirit'),
(15616, 196486, 'Recipe: Bonelink Legplates of the Eagle'),
(7539, 196487, 'Recipe: Champion''s Leggings of the Wolf'),
(7539, 196488, 'Recipe: Champion''s Leggings of the Gorilla'),
(7539, 196489, 'Recipe: Champion''s Leggings of the Bear'),
(9964, 196490, 'Recipe: Warmonger''s Leggings of the Gorilla'),
(9964, 196491, 'Recipe: Warmonger''s Leggings of the Bear'),
(9964, 196492, 'Recipe: Warmonger''s Leggings of the Falcon'),
(15627, 196493, 'Recipe: Gryphon Mail Legguards of the Whale'),
(15627, 196494, 'Recipe: Gryphon Mail Legguards of Agility'),
(15627, 196495, 'Recipe: Gryphon Mail Legguards of the Eagle'),
(15637, 196496, 'Recipe: Formidable Legguards of Spirit'),
(15637, 196497, 'Recipe: Formidable Legguards of Agility'),
(15637, 196498, 'Recipe: Formidable Legguards of the Owl'),
(10084, 196499, 'Recipe: Lord''s Legguards of the Wolf'),
(10084, 196500, 'Recipe: Lord''s Legguards of the Gorilla'),
(10084, 196501, 'Recipe: Lord''s Legguards of the Bear'),
(10199, 196502, 'Recipe: Crusader''s Leggings of the Gorilla'),
(10199, 196503, 'Recipe: Crusader''s Leggings of the Bear'),
(10199, 196504, 'Recipe: Crusader''s Leggings of the Falcon'),
(15646, 196505, 'Recipe: Ironhide Legguards of the Bear'),
(15646, 196506, 'Recipe: Ironhide Legguards of the Monkey'),
(15646, 196507, 'Recipe: Ironhide Legguards of the Eagle'),
(15655, 196508, 'Recipe: Merciless Legguards of the Gorilla'),
(15655, 196509, 'Recipe: Merciless Legguards of the Owl'),
(15655, 196510, 'Recipe: Merciless Legguards of the Falcon'),
(10124, 196511, 'Recipe: Ornate Legguards of the Monkey'),
(10124, 196512, 'Recipe: Ornate Legguards of the Eagle'),
(10124, 196513, 'Recipe: Ornate Legguards of the Falcon'),
(10236, 196514, 'Recipe: Engraved Leggings of the Gorilla'),
(10236, 196515, 'Recipe: Engraved Leggings of the Whale'),
(10236, 196516, 'Recipe: Engraved Leggings of the Monkey'),
(15665, 196517, 'Recipe: Impenetrable Legguards of the Gorilla'),
(15665, 196518, 'Recipe: Impenetrable Legguards of the Whale'),
(15665, 196519, 'Recipe: Impenetrable Legguards of the Monkey'),
(15676, 196520, 'Recipe: Magnificent Leggings of the Gorilla'),
(15676, 196521, 'Recipe: Magnificent Leggings of the Bear'),
(15676, 196522, 'Recipe: Magnificent Leggings of the Eagle'),
(20668, 196523, 'Recipe: Abyssal Mail Legguards of Restoration'),
(20668, 196524, 'Recipe: Abyssal Mail Legguards of Sorcery'),
(20668, 196525, 'Recipe: Abyssal Mail Legguards of Striking'),
(10162, 196526, 'Recipe: Mercurial Legguards of the Boar'),
(10162, 196527, 'Recipe: Mercurial Legguards of the Bear'),
(10162, 196528, 'Recipe: Mercurial Legguards of the Eagle'),
(15685, 196529, 'Recipe: Triumphant Legplates of the Monkey'),
(15685, 196530, 'Recipe: Triumphant Legplates of the Owl'),
(15685, 196531, 'Recipe: Triumphant Legplates of the Falcon'),
(10273, 196532, 'Recipe: Masterwork Legplates of the Wolf'),
(10273, 196533, 'Recipe: Masterwork Legplates of the Owl'),
(10273, 196534, 'Recipe: Masterwork Legplates of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15561, 9871, 15573, 7455, 15582, 15596, 9903, 7487, 15607, 9933, 15616, 7539, 9964, 15627, 15637, 10084, 10199, 15646, 15655, 10124, 10236, 15665, 15676, 20668, 10162, 15685, 10273) AND `Reference` = 0;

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
