-- Книги эскизов Кожевника: кольчуга 36+, наплечники
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 16 WHERE `entry` = 13132 AND `stat_type2` = 7 AND `stat_value2` = 15;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 14776 AND `stat_type1` = 4 AND `stat_value1` = 7;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14776 AND `stat_type2` = 7 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 14787 AND `stat_type2` = 6 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 14797 AND `stat_type1` = 7 AND `stat_value1` = 9;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1961170, 1961190, 1961300, 1961320, 1961360);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1961170, 196117, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Skeletal Shoulders'),
(1961170, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1961170, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1961190, 196119, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Rockshard Pauldrons'),
(1961190, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1961190, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1961190, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1961300, 196130, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Windshrieker Pauldrons'),
(1961300, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1961300, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1961320, 196132, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Drakesfire Epaulets'),
(1961320, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1961320, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1961320, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1961320, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1961360, 196136, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Winteraxe Epaulets'),
(1961360, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1961360, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(14767, 196115, 'Recipe: Enduring Pauldrons'),
(4725, 196116, 'Recipe: Chief Brigadier Pauldrons'),
(13132, 196117, 'Recipe: Skeletal Shoulders'),
(14776, 196118, 'Recipe: Ravager''s Mantle'),
(9411, 196119, 'Recipe: Rockshard Pauldrons'),
(4733, 196120, 'Recipe: Blackforge Pauldrons'),
(7932, 196121, 'Recipe: Mithril Scale Shoulders'),
(14787, 196122, 'Recipe: Khan''s Mantle'),
(8207, 196123, 'Recipe: Tough Scorpid Shoulders'),
(8133, 196124, 'Recipe: Myrmidon''s Pauldrons'),
(14797, 196125, 'Recipe: Protector Pads'),
(8272, 196126, 'Recipe: Ebonhold Shoulderpads'),
(14806, 196127, 'Recipe: Bloodlust Epaulets'),
(15049, 196128, 'Recipe: Blue Dragonscale Shoulders'),
(8310, 196129, 'Recipe: Hero''s Pauldrons'),
(13538, 196130, 'Recipe: Windshrieker Pauldrons'),
(15051, 196131, 'Recipe: Black Dragonscale Shoulders'),
(13133, 196132, 'Recipe: Drakesfire Epaulets'),
(15081, 196133, 'Recipe: Heavy Scorpid Shoulders'),
(14817, 196134, 'Recipe: Warstrike Shoulder Pads'),
(16988, 196135, 'Recipe: Fiery Chain Shoulders'),
(19111, 196136, 'Recipe: Winteraxe Epaulets'),
(19691, 196137, 'Recipe: Bloodsoul Shoulders');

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
(15562, 196138, 'Recipe: Pillager''s Pauldrons of the Boar'),
(15562, 196139, 'Recipe: Pillager''s Pauldrons of the Bear'),
(15562, 196140, 'Recipe: Pillager''s Pauldrons of Stamina'),
(9872, 196141, 'Recipe: Renegade Pauldrons of the Gorilla'),
(9872, 196142, 'Recipe: Renegade Pauldrons of the Eagle'),
(9872, 196143, 'Recipe: Renegade Pauldrons of the Tiger'),
(7459, 196144, 'Recipe: Knight''s Pauldrons of the Gorilla'),
(7459, 196145, 'Recipe: Knight''s Pauldrons of the Whale'),
(7459, 196146, 'Recipe: Knight''s Pauldrons of the Bear'),
(15574, 196147, 'Recipe: Marauder''s Shoulder Pads of the Wolf'),
(15574, 196148, 'Recipe: Marauder''s Shoulder Pads of Intellect'),
(15574, 196149, 'Recipe: Marauder''s Shoulder Pads of the Whale'),
(9904, 196150, 'Recipe: Jazeraint Pauldrons of the Wolf'),
(9904, 196151, 'Recipe: Jazeraint Pauldrons of Agility'),
(9904, 196152, 'Recipe: Jazeraint Pauldrons of the Monkey'),
(15583, 196153, 'Recipe: Sparkleshell Shoulder Pads of Agility'),
(15583, 196154, 'Recipe: Sparkleshell Shoulder Pads of Stamina'),
(15583, 196155, 'Recipe: Sparkleshell Shoulder Pads of the Owl'),
(15597, 196156, 'Recipe: Steadfast Shoulders of the Boar'),
(15597, 196157, 'Recipe: Steadfast Shoulders of the Monkey'),
(15597, 196158, 'Recipe: Steadfast Shoulders of the Falcon'),
(7491, 196159, 'Recipe: Captain''s Shoulderguards of the Boar'),
(7491, 196160, 'Recipe: Captain''s Shoulderguards of the Wolf'),
(7491, 196161, 'Recipe: Captain''s Shoulderguards of the Monkey'),
(9934, 196162, 'Recipe: Brigade Pauldrons of Intellect'),
(9934, 196163, 'Recipe: Brigade Pauldrons of Stamina'),
(9934, 196164, 'Recipe: Brigade Pauldrons of the Falcon'),
(15608, 196165, 'Recipe: Ancient Pauldrons of the Wolf'),
(15608, 196166, 'Recipe: Ancient Pauldrons of Agility'),
(15608, 196167, 'Recipe: Ancient Pauldrons of the Falcon'),
(15617, 196168, 'Recipe: Bonelink Epaulets of the Boar'),
(15617, 196169, 'Recipe: Bonelink Epaulets of the Whale'),
(15617, 196170, 'Recipe: Bonelink Epaulets of the Eagle'),
(7543, 196171, 'Recipe: Champion''s Pauldrons of the Boar'),
(7543, 196172, 'Recipe: Champion''s Pauldrons of the Eagle'),
(7543, 196173, 'Recipe: Champion''s Pauldrons of the Falcon'),
(15628, 196174, 'Recipe: Gryphon Mail Pauldrons of the Boar'),
(15628, 196175, 'Recipe: Gryphon Mail Pauldrons of the Monkey'),
(15628, 196176, 'Recipe: Gryphon Mail Pauldrons of Stamina'),
(9965, 196177, 'Recipe: Warmonger''s Pauldrons of the Monkey'),
(9965, 196178, 'Recipe: Warmonger''s Pauldrons of the Eagle'),
(9965, 196179, 'Recipe: Warmonger''s Pauldrons of the Falcon'),
(15638, 196180, 'Recipe: Formidable Shoulder Pads of Intellect'),
(15638, 196181, 'Recipe: Formidable Shoulder Pads of Agility'),
(15638, 196182, 'Recipe: Formidable Shoulder Pads of Stamina'),
(10085, 196183, 'Recipe: Lord''s Pauldrons of the Boar'),
(10085, 196184, 'Recipe: Lord''s Pauldrons of the Wolf'),
(10085, 196185, 'Recipe: Lord''s Pauldrons of the Monkey'),
(10200, 196186, 'Recipe: Crusader''s Pauldrons of Agility'),
(10200, 196187, 'Recipe: Crusader''s Pauldrons of the Eagle'),
(10200, 196188, 'Recipe: Crusader''s Pauldrons of the Falcon'),
(15647, 196189, 'Recipe: Ironhide Pauldrons of the Boar'),
(15647, 196190, 'Recipe: Ironhide Pauldrons of Intellect'),
(15647, 196191, 'Recipe: Ironhide Pauldrons of the Whale'),
(15656, 196192, 'Recipe: Merciless Epaulets of the Wolf'),
(15656, 196193, 'Recipe: Merciless Epaulets of the Monkey'),
(15656, 196194, 'Recipe: Merciless Epaulets of the Falcon'),
(10125, 196195, 'Recipe: Ornate Pauldrons of the Boar'),
(10125, 196196, 'Recipe: Ornate Pauldrons of the Wolf'),
(10125, 196197, 'Recipe: Ornate Pauldrons of the Whale'),
(10237, 196198, 'Recipe: Engraved Pauldrons of the Boar'),
(10237, 196199, 'Recipe: Engraved Pauldrons of the Wolf'),
(10237, 196200, 'Recipe: Engraved Pauldrons of the Falcon'),
(15666, 196201, 'Recipe: Impenetrable Pauldrons of the Monkey'),
(15666, 196202, 'Recipe: Impenetrable Pauldrons of the Eagle'),
(15666, 196203, 'Recipe: Impenetrable Pauldrons of the Owl'),
(15677, 196204, 'Recipe: Magnificent Shoulders of the Wolf'),
(15677, 196205, 'Recipe: Magnificent Shoulders of the Bear'),
(15677, 196206, 'Recipe: Magnificent Shoulders of the Owl'),
(10163, 196207, 'Recipe: Mercurial Pauldrons of the Bear'),
(10163, 196208, 'Recipe: Mercurial Pauldrons of the Falcon'),
(10163, 196209, 'Recipe: Mercurial Pauldrons of the Tiger'),
(10274, 196210, 'Recipe: Masterwork Pauldrons of the Boar'),
(10274, 196211, 'Recipe: Masterwork Pauldrons of the Monkey'),
(10274, 196212, 'Recipe: Masterwork Pauldrons of the Tiger'),
(15686, 196213, 'Recipe: Triumphant Shoulder Pads of the Bear'),
(15686, 196214, 'Recipe: Triumphant Shoulder Pads of the Owl'),
(15686, 196215, 'Recipe: Triumphant Shoulder Pads of the Tiger'),
(20680, 196216, 'Recipe: Abyssal Mail Pauldrons of Restoration'),
(20680, 196217, 'Recipe: Abyssal Mail Pauldrons of Sorcery'),
(20680, 196218, 'Recipe: Abyssal Mail Pauldrons of Striking');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15562, 9872, 7459, 15574, 9904, 15583, 15597, 7491, 9934, 15608, 15617, 7543, 15628, 9965, 15638, 10085, 10200, 15647, 15656, 10125, 10237, 15666, 15677, 10163, 10274, 15686, 20680) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
