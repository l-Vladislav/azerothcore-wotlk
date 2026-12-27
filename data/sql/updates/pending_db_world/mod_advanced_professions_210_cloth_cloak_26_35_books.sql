-- Книги эскизов Портного: плащи 26-35
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 13108 AND `stat_type2` = 7 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 5257 AND `stat_type1` = 3 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value3` = 4 WHERE `entry` = 14602 AND `stat_type3` = 7 AND `stat_value3` = 5;
UPDATE `item_template` SET `stat_value1` = 7 WHERE `entry` = 14771 AND `stat_type1` = 7 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 14771 AND `stat_type2` = 4 AND `stat_value2` = 2;
UPDATE `item_template` SET `stat_value3` = 3 WHERE `entry` = 14763 AND `stat_type3` = 4 AND `stat_value3` = 2;
UPDATE `item_template` SET `stat_value3` = 3 WHERE `entry` = 14409 AND `stat_type3` = 4 AND `stat_value3` = 1;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 13121 AND `stat_type1` = 7 AND `stat_value1` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1989450, 1989490, 1989530, 1989550, 1989610);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1989450, 198945, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Tigerstrike Mantle'),
(1989450, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1989450, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1989490, 198949, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dark Hooded Cape'),
(1989490, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1989490, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1989490, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1989530, 198953, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Cloak of Rot'),
(1989530, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1989530, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1989550, 198955, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Vibrant Silk Cape'),
(1989550, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1989550, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1989610, 198961, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wing of the Whelpling'),
(1989610, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1989610, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1989610, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4716, 198942, 'Recipe: Combat Cloak'),
(4719, 198943, 'Recipe: Nightsky Cloak'),
(4722, 198944, 'Recipe: Insignia Cloak'),
(13108, 198945, 'Recipe: Tigerstrike Mantle'),
(4726, 198946, 'Recipe: Chief Brigadier Cloak'),
(4326, 198947, 'Recipe: Long Silken Cloak'),
(4732, 198948, 'Recipe: Glyphed Cloak'),
(5257, 198949, 'Recipe: Dark Hooded Cape'),
(14420, 198950, 'Recipe: Silksand Cape'),
(14602, 198951, 'Recipe: Warden''s Cloak'),
(14771, 198952, 'Recipe: Ravager''s Cloak'),
(4462, 198953, 'Recipe: Cloak of Rot'),
(14763, 198954, 'Recipe: Enduring Cape'),
(5181, 198955, 'Recipe: Vibrant Silk Cape'),
(14409, 198956, 'Recipe: Stonecloth Cape'),
(7053, 198957, 'Recipe: Azure Silk Cloak'),
(14593, 198958, 'Recipe: Hawkeye''s Cloak'),
(7056, 198959, 'Recipe: Crimson Silk Cloak'),
(6417, 198960, 'Recipe: Aurora Cloak'),
(13121, 198961, 'Recipe: Wing of the Whelpling');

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
(7356, 198962, 'Recipe: Elder''s Cloak of the Whale'),
(7356, 198963, 'Recipe: Elder''s Cloak of the Eagle'),
(7356, 198964, 'Recipe: Elder''s Cloak of the Owl'),
(7411, 198965, 'Recipe: Infiltrator Cloak of the Wolf'),
(7411, 198966, 'Recipe: Infiltrator Cloak of Spirit'),
(7411, 198967, 'Recipe: Infiltrator Cloak of the Falcon'),
(14198, 198968, 'Recipe: Thistlefur Cloak of Spirit'),
(14198, 198969, 'Recipe: Thistlefur Cloak of Intellect'),
(14198, 198970, 'Recipe: Thistlefur Cloak of Healing'),
(15559, 198971, 'Recipe: Pillager''s Cloak of the Whale'),
(15559, 198972, 'Recipe: Pillager''s Cloak of the Eagle'),
(15559, 198973, 'Recipe: Pillager''s Cloak of Strength'),
(14210, 198974, 'Recipe: Vital Cape of Spirit'),
(14210, 198975, 'Recipe: Vital Cape of Intellect'),
(14210, 198976, 'Recipe: Vital Cape of Stamina'),
(15147, 198977, 'Recipe: Ghostwalker Cloak of the Wolf'),
(15147, 198978, 'Recipe: Ghostwalker Cloak of Agility'),
(15147, 198979, 'Recipe: Ghostwalker Cloak of the Falcon'),
(15568, 198980, 'Recipe: Marauder''s Cloak of the Boar'),
(15568, 198981, 'Recipe: Marauder''s Cloak of the Gorilla'),
(15568, 198982, 'Recipe: Marauder''s Cloak of the Bear'),
(9860, 198983, 'Recipe: Archer''s Cloak of the Wolf'),
(9860, 198984, 'Recipe: Archer''s Cloak of the Eagle'),
(9860, 198985, 'Recipe: Archer''s Cloak of the Falcon'),
(14219, 198986, 'Recipe: Geomancer''s Cloak of Intellect'),
(14219, 198987, 'Recipe: Geomancer''s Cloak of Arcane Wrath'),
(14219, 198988, 'Recipe: Geomancer''s Cloak of the Owl'),
(15579, 198989, 'Recipe: Sparkleshell Cloak of the Whale'),
(15579, 198990, 'Recipe: Sparkleshell Cloak of Healing'),
(15579, 198991, 'Recipe: Sparkleshell Cloak of the Tiger'),
(15364, 198992, 'Recipe: Trickster''s Cloak of the Wolf'),
(15364, 198993, 'Recipe: Trickster''s Cloak of the Whale'),
(15364, 198994, 'Recipe: Trickster''s Cloak of the Falcon'),
(15594, 198995, 'Recipe: Steadfast Cloak of the Whale'),
(15594, 198996, 'Recipe: Steadfast Cloak of the Eagle'),
(15594, 198997, 'Recipe: Steadfast Cloak of Strength'),
(9898, 198998, 'Recipe: Jazeraint Cloak of the Whale'),
(9898, 198999, 'Recipe: Jazeraint Cloak of the Bear'),
(9898, 199000, 'Recipe: Jazeraint Cloak of the Eagle'),
(7419, 199001, 'Recipe: Phalanx Cloak of the Whale'),
(7419, 199002, 'Recipe: Phalanx Cloak of the Eagle'),
(7419, 199003, 'Recipe: Phalanx Cloak of the Tiger'),
(15135, 199004, 'Recipe: Cutthroat''s Cape of the Wolf'),
(15135, 199005, 'Recipe: Cutthroat''s Cape of the Whale'),
(15135, 199006, 'Recipe: Cutthroat''s Cape of the Falcon'),
(15354, 199007, 'Recipe: Headhunter''s Cloak of the Wolf'),
(15354, 199008, 'Recipe: Headhunter''s Cloak of Spirit'),
(15354, 199009, 'Recipe: Headhunter''s Cloak of the Falcon'),
(9847, 199010, 'Recipe: Conjurer''s Cloak of Spirit'),
(9847, 199011, 'Recipe: Conjurer''s Cloak of Intellect'),
(9847, 199012, 'Recipe: Conjurer''s Cloak of Stamina'),
(9867, 199013, 'Recipe: Renegade Cloak of the Bear'),
(9867, 199014, 'Recipe: Renegade Cloak of Healing'),
(9867, 199015, 'Recipe: Renegade Cloak of Strength'),
(7460, 199016, 'Recipe: Knight''s Cloak of the Eagle'),
(7460, 199017, 'Recipe: Knight''s Cloak of Strength'),
(7460, 199018, 'Recipe: Knight''s Cloak of the Tiger'),
(7436, 199019, 'Recipe: Twilight Cape of the Whale'),
(7436, 199020, 'Recipe: Twilight Cape of the Eagle'),
(7436, 199021, 'Recipe: Twilight Cape of Frozen Wrath'),
(7446, 199022, 'Recipe: Sentinel Cloak of the Wolf'),
(7446, 199023, 'Recipe: Sentinel Cloak of the Owl'),
(7446, 199024, 'Recipe: Sentinel Cloak of the Falcon'),
(14229, 199025, 'Recipe: Embersilk Cloak of the Whale'),
(14229, 199026, 'Recipe: Embersilk Cloak of the Eagle'),
(14229, 199027, 'Recipe: Embersilk Cloak of the Owl'),
(15153, 199028, 'Recipe: Nocturnal Cloak of the Wolf'),
(15153, 199029, 'Recipe: Nocturnal Cloak of the Whale'),
(15153, 199030, 'Recipe: Nocturnal Cloak of the Falcon'),
(9877, 199031, 'Recipe: Sorcerer Cloak of Intellect'),
(9877, 199032, 'Recipe: Sorcerer Cloak of the Eagle'),
(9877, 199033, 'Recipe: Sorcerer Cloak of the Owl'),
(9890, 199034, 'Recipe: Huntsman''s Cape of the Wolf'),
(9890, 199035, 'Recipe: Huntsman''s Cape of the Whale'),
(9890, 199036, 'Recipe: Huntsman''s Cape of the Falcon'),
(7492, 199037, 'Recipe: Captain''s Cloak of the Boar'),
(7492, 199038, 'Recipe: Captain''s Cloak of the Gorilla'),
(7492, 199039, 'Recipe: Captain''s Cloak of the Whale'),
(14239, 199040, 'Recipe: Darkmist Cape of Spirit'),
(14239, 199041, 'Recipe: Darkmist Cape of Intellect'),
(14239, 199042, 'Recipe: Darkmist Cape of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7356, 7411, 14198, 15559, 14210, 15147, 15568, 9860, 14219, 15579, 15364, 15594, 9898, 7419, 15135, 15354, 9847, 9867, 7460, 7436, 7446, 14229, 15153, 9877, 9890, 7492, 14239) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
