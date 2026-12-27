-- Книги эскизов Портного: ткань 36+, наплечники
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 4734 AND `stat_type2` = 6 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 14432 AND `stat_type1` = 5 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 14443 AND `stat_type1` = 5 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14139 AND `stat_type2` = 6 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 14463 AND `stat_type1` = 7 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14463 AND `stat_type2` = 5 AND `stat_value2` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1980080, 1980190, 1980210);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1980080, 198008, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Inquisitor''s Shawl'),
(1980080, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1980080, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1980190, 198019, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Elder Wizard''s Mantle'),
(1980190, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1980190, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1980210, 198021, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Twilight Cultist Mantle'),
(1980210, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1980210, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(14423, 198007, 'Recipe: Silksand Shoulder Pads'),
(19507, 198008, 'Recipe: Inquisitor''s Shawl'),
(4734, 198009, 'Recipe: Mistscape Mantle'),
(14432, 198010, 'Recipe: Windchaser Amice'),
(10027, 198011, 'Recipe: Black Mageweave Shoulders'),
(10028, 198012, 'Recipe: Shadoweave Shoulders'),
(10029, 198013, 'Recipe: Red Mageweave Shoulders'),
(8111, 198014, 'Recipe: Hibernal Mantle'),
(10038, 198015, 'Recipe: Stormcloth Shoulders'),
(14443, 198016, 'Recipe: Venomshroud Mantle'),
(8250, 198017, 'Recipe: Imperial Red Mantle'),
(14452, 198018, 'Recipe: Highborne Pauldrons'),
(13013, 198019, 'Recipe: Elder Wizard''s Mantle'),
(8288, 198020, 'Recipe: Arcane Pads'),
(20406, 198021, 'Recipe: Twilight Cultist Mantle'),
(13867, 198022, 'Recipe: Runecloth Shoulders'),
(14139, 198023, 'Recipe: Mooncloth Shoulders'),
(16980, 198024, 'Recipe: Flarecore Mantle'),
(14112, 198025, 'Recipe: Felcloth Shoulders'),
(14463, 198026, 'Recipe: Elunarian Spaulders'),
(19050, 198027, 'Recipe: Mantle of the Timbermaw'),
(19059, 198028, 'Recipe: Argent Shoulders'),
(22758, 198029, 'Recipe: Sylvan Shoulders');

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
(9881, 198030, 'Recipe: Sorcerer Mantle of Intellect'),
(9881, 198031, 'Recipe: Sorcerer Mantle of the Eagle'),
(9881, 198032, 'Recipe: Sorcerer Mantle of Frozen Wrath'),
(7473, 198033, 'Recipe: Regal Mantle of the Whale'),
(7473, 198034, 'Recipe: Regal Mantle of the Eagle'),
(7473, 198035, 'Recipe: Regal Mantle of Stamina'),
(14243, 198036, 'Recipe: Darkmist Mantle of the Wolf'),
(14243, 198037, 'Recipe: Darkmist Mantle of the Whale'),
(14243, 198038, 'Recipe: Darkmist Mantle of the Owl'),
(14247, 198039, 'Recipe: Lunar Mantle of the Whale'),
(14247, 198040, 'Recipe: Lunar Mantle of the Eagle'),
(14247, 198041, 'Recipe: Lunar Mantle of the Owl'),
(9912, 198042, 'Recipe: Royal Amice of the Whale'),
(9912, 198043, 'Recipe: Royal Amice of the Eagle'),
(9912, 198044, 'Recipe: Royal Amice of the Owl'),
(7523, 198045, 'Recipe: Gossamer Shoulderpads of Intellect'),
(7523, 198046, 'Recipe: Gossamer Shoulderpads of the Whale'),
(7523, 198047, 'Recipe: Gossamer Shoulderpads of the Eagle'),
(14266, 198048, 'Recipe: Bloodwoven Pads of the Wolf'),
(14266, 198049, 'Recipe: Bloodwoven Pads of Intellect'),
(14266, 198050, 'Recipe: Bloodwoven Pads of the Whale'),
(14273, 198051, 'Recipe: Gaea''s Amice of the Whale'),
(14273, 198052, 'Recipe: Gaea''s Amice of the Eagle'),
(14273, 198053, 'Recipe: Gaea''s Amice of the Owl'),
(9941, 198054, 'Recipe: Abjurer''s Mantle of Intellect'),
(9941, 198055, 'Recipe: Abjurer''s Mantle of the Eagle'),
(9941, 198056, 'Recipe: Abjurer''s Mantle of the Owl'),
(14278, 198057, 'Recipe: Opulent Mantle of the Wolf'),
(14278, 198058, 'Recipe: Opulent Mantle of Intellect'),
(14278, 198059, 'Recipe: Opulent Mantle of the Whale'),
(10063, 198060, 'Recipe: Duskwoven Amice of Intellect'),
(10063, 198061, 'Recipe: Duskwoven Amice of the Whale'),
(10063, 198062, 'Recipe: Duskwoven Amice of Stamina'),
(14296, 198063, 'Recipe: Arachnidian Pauldrons of Intellect'),
(14296, 198064, 'Recipe: Arachnidian Pauldrons of the Whale'),
(14296, 198065, 'Recipe: Arachnidian Pauldrons of Arcane Wrath'),
(10172, 198066, 'Recipe: Mystical Mantle of the Wolf'),
(10172, 198067, 'Recipe: Mystical Mantle of the Eagle'),
(10172, 198068, 'Recipe: Mystical Mantle of the Owl'),
(14298, 198069, 'Recipe: Bonecaster''s Spaulders of the Wolf'),
(14298, 198070, 'Recipe: Bonecaster''s Spaulders of the Whale'),
(14298, 198071, 'Recipe: Bonecaster''s Spaulders of the Eagle'),
(10100, 198072, 'Recipe: Councillor''s Shoulders of the Wolf'),
(10100, 198073, 'Recipe: Councillor''s Shoulders of the Whale'),
(10100, 198074, 'Recipe: Councillor''s Shoulders of the Owl'),
(14316, 198075, 'Recipe: Celestial Pauldrons of Stamina'),
(14316, 198076, 'Recipe: Celestial Pauldrons of the Owl'),
(14316, 198077, 'Recipe: Celestial Pauldrons of the Falcon'),
(10210, 198078, 'Recipe: Elegant Mantle of the Whale'),
(10210, 198079, 'Recipe: Elegant Mantle of the Eagle'),
(10210, 198080, 'Recipe: Elegant Mantle of the Falcon'),
(14325, 198081, 'Recipe: Resplendent Epaulets of Spirit'),
(14325, 198082, 'Recipe: Resplendent Epaulets of Intellect'),
(14325, 198083, 'Recipe: Resplendent Epaulets of the Whale'),
(10142, 198084, 'Recipe: High Councillor''s Mantle of Intellect'),
(10142, 198085, 'Recipe: High Councillor''s Mantle of the Whale'),
(10142, 198086, 'Recipe: High Councillor''s Mantle of the Owl'),
(10253, 198087, 'Recipe: Master''s Mantle of Restoration'),
(10253, 198088, 'Recipe: Master''s Mantle of the Whale'),
(10253, 198089, 'Recipe: Master''s Mantle of the Eagle'),
(14335, 198090, 'Recipe: Eternal Spaulders of the Eagle'),
(14335, 198091, 'Recipe: Eternal Spaulders of Concentration'),
(14335, 198092, 'Recipe: Eternal Spaulders of the Falcon'),
(20686, 198093, 'Recipe: Abyssal Cloth Amice of Restoration'),
(20686, 198094, 'Recipe: Abyssal Cloth Amice of Sorcery');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9881, 7473, 14243, 14247, 9912, 7523, 14266, 14273, 9941, 14278, 10063, 14296, 10172, 14298, 10100, 14316, 10210, 14325, 10142, 10253, 14335, 20686) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
