-- Книги эскизов Портного: ткань 36+, поножи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 9999 AND `stat_type2` = 5 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value1` = 15 WHERE `entry` = 14424 AND `stat_type1` = 6 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 14424 AND `stat_type2` = 7 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 8112 AND `stat_type1` = 5 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value1` = 13 WHERE `entry` = 14107 AND `stat_type1` = 5 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value2` = 15 WHERE `entry` = 14137 AND `stat_type2` = 5 AND `stat_value2` = 14;
UPDATE `item_template` SET `stat_value3` = 15 WHERE `entry` = 14137 AND `stat_type3` = 7 AND `stat_value3` = 12;
UPDATE `item_template` SET `stat_value2` = 15 WHERE `entry` = 14462 AND `stat_type2` = 6 AND `stat_value2` = 14;
UPDATE `item_template` SET `stat_value3` = 15 WHERE `entry` = 14462 AND `stat_type3` = 5 AND `stat_value3` = 14;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1981850, 1981980, 1982020, 1982040);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1981850, 198185, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dalewind Trousers'),
(1981850, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1981850, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1981980, 198198, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Threadbare Trousers'),
(1981980, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1981980, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1982020, 198202, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Leggings of Arcane Supremacy'),
(1982020, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1982020, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1982020, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1982040, 198204, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Fel Infused Leggings'),
(1982040, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1982040, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1982040, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4044, 198176, 'Recipe: Aurora Pants'),
(9999, 198177, 'Recipe: Black Mageweave Leggings'),
(10002, 198178, 'Recipe: Shadoweave Pants'),
(14424, 198179, 'Recipe: Silksand Legwraps'),
(10009, 198180, 'Recipe: Red Mageweave Pants'),
(10010, 198181, 'Recipe: Stormcloth Pants'),
(4046, 198182, 'Recipe: Mistscape Pants'),
(14433, 198183, 'Recipe: Windchaser Woolies'),
(8112, 198184, 'Recipe: Hibernal Pants'),
(13008, 198185, 'Recipe: Dalewind Trousers'),
(14444, 198186, 'Recipe: Venomshroud Leggings'),
(8251, 198187, 'Recipe: Imperial Red Pants'),
(14107, 198188, 'Recipe: Felcloth Pants'),
(14132, 198189, 'Recipe: Wizardweave Leggings'),
(13871, 198190, 'Recipe: Frostweave Pants'),
(14045, 198191, 'Recipe: Cindercloth Pants'),
(15119, 198192, 'Recipe: Highborne Pants'),
(13865, 198193, 'Recipe: Runecloth Pants'),
(14104, 198194, 'Recipe: Brightcloth Pants'),
(14137, 198195, 'Recipe: Mooncloth Leggings'),
(14144, 198196, 'Recipe: Ghostweave Pants'),
(8289, 198197, 'Recipe: Arcane Leggings'),
(18346, 198198, 'Recipe: Threadbare Trousers'),
(14462, 198199, 'Recipe: Elunarian Sarong'),
(20538, 198200, 'Recipe: Runed Stygian Leggings'),
(19683, 198201, 'Recipe: Bloodvine Leggings'),
(18545, 198202, 'Recipe: Leggings of Arcane Supremacy'),
(19165, 198203, 'Recipe: Flarecore Leggings'),
(19133, 198204, 'Recipe: Fel Infused Leggings');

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
(14233, 198205, 'Recipe: Embersilk Leggings of Spirit'),
(14233, 198206, 'Recipe: Embersilk Leggings of the Whale'),
(14233, 198207, 'Recipe: Embersilk Leggings of the Eagle'),
(9883, 198208, 'Recipe: Sorcerer Pants of Spirit'),
(9883, 198209, 'Recipe: Sorcerer Pants of the Eagle'),
(9883, 198210, 'Recipe: Sorcerer Pants of the Falcon'),
(14242, 198211, 'Recipe: Darkmist Pants of Spirit'),
(14242, 198212, 'Recipe: Darkmist Pants of the Eagle'),
(14242, 198213, 'Recipe: Darkmist Pants of the Owl'),
(7469, 198214, 'Recipe: Regal Leggings of Spirit'),
(7469, 198215, 'Recipe: Regal Leggings of the Eagle'),
(7469, 198216, 'Recipe: Regal Leggings of the Falcon'),
(14257, 198217, 'Recipe: Lunar Leggings of the Whale'),
(14257, 198218, 'Recipe: Lunar Leggings of Healing'),
(14257, 198219, 'Recipe: Lunar Leggings of the Falcon'),
(9911, 198220, 'Recipe: Royal Trousers of the Whale'),
(9911, 198221, 'Recipe: Royal Trousers of the Eagle'),
(9911, 198222, 'Recipe: Royal Trousers of the Owl'),
(7519, 198223, 'Recipe: Gossamer Pants of Spirit'),
(7519, 198224, 'Recipe: Gossamer Pants of the Eagle'),
(7519, 198225, 'Recipe: Gossamer Pants of the Owl'),
(14264, 198226, 'Recipe: Bloodwoven Pants of Spirit'),
(14264, 198227, 'Recipe: Bloodwoven Pants of the Whale'),
(14264, 198228, 'Recipe: Bloodwoven Pants of Healing'),
(9942, 198229, 'Recipe: Abjurer''s Pants of Spirit'),
(9942, 198230, 'Recipe: Abjurer''s Pants of the Whale'),
(9942, 198231, 'Recipe: Abjurer''s Pants of the Eagle'),
(14274, 198232, 'Recipe: Gaea''s Leggings of Spirit'),
(14274, 198233, 'Recipe: Gaea''s Leggings of Fiery Wrath'),
(14274, 198234, 'Recipe: Gaea''s Leggings of Healing'),
(10064, 198235, 'Recipe: Duskwoven Pants of the Whale'),
(10064, 198236, 'Recipe: Duskwoven Pants of the Eagle'),
(10064, 198237, 'Recipe: Duskwoven Pants of the Falcon'),
(14283, 198238, 'Recipe: Opulent Leggings of Spirit'),
(14283, 198239, 'Recipe: Opulent Leggings of the Whale'),
(14283, 198240, 'Recipe: Opulent Leggings of the Eagle'),
(14295, 198241, 'Recipe: Arachnidian Legguards of Spirit'),
(14295, 198242, 'Recipe: Arachnidian Legguards of the Eagle'),
(14295, 198243, 'Recipe: Arachnidian Legguards of the Owl'),
(10177, 198244, 'Recipe: Mystical Leggings of the Eagle'),
(10177, 198245, 'Recipe: Mystical Leggings of Fiery Wrath'),
(10177, 198246, 'Recipe: Mystical Leggings of the Falcon'),
(14305, 198247, 'Recipe: Bonecaster''s Sarong of the Eagle'),
(14305, 198248, 'Recipe: Bonecaster''s Sarong of the Owl'),
(14305, 198249, 'Recipe: Bonecaster''s Sarong of the Falcon'),
(10101, 198250, 'Recipe: Councillor''s Pants of Spirit'),
(10101, 198251, 'Recipe: Councillor''s Pants of the Eagle'),
(10101, 198252, 'Recipe: Councillor''s Pants of Concentration'),
(14315, 198253, 'Recipe: Celestial Kilt of the Whale'),
(14315, 198254, 'Recipe: Celestial Kilt of the Eagle'),
(14315, 198255, 'Recipe: Celestial Kilt of the Falcon'),
(14324, 198256, 'Recipe: Resplendent Sarong of the Whale'),
(14324, 198257, 'Recipe: Resplendent Sarong of Concentration'),
(14324, 198258, 'Recipe: Resplendent Sarong of the Owl'),
(10217, 198259, 'Recipe: Elegant Leggings of the Wolf'),
(10217, 198260, 'Recipe: Elegant Leggings of the Owl'),
(10217, 198261, 'Recipe: Elegant Leggings of the Falcon'),
(20674, 198262, 'Recipe: Abyssal Cloth Pants of Restoration'),
(20674, 198263, 'Recipe: Abyssal Cloth Pants of Sorcery'),
(10141, 198264, 'Recipe: High Councillor''s Pants of the Wolf'),
(10141, 198265, 'Recipe: High Councillor''s Pants of the Whale'),
(10141, 198266, 'Recipe: High Councillor''s Pants of the Owl'),
(14334, 198267, 'Recipe: Eternal Sarong of the Wolf'),
(14334, 198268, 'Recipe: Eternal Sarong of the Eagle'),
(14334, 198269, 'Recipe: Eternal Sarong of the Owl'),
(10252, 198270, 'Recipe: Master''s Leggings of Spirit'),
(10252, 198271, 'Recipe: Master''s Leggings of the Whale'),
(10252, 198272, 'Recipe: Master''s Leggings of the Eagle');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14233, 9883, 14242, 7469, 14257, 9911, 7519, 14264, 9942, 14274, 10064, 14283, 14295, 10177, 14305, 10101, 14315, 14324, 10217, 20674, 10141, 14334, 10252) AND `Reference` = 0;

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
