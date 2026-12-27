-- Книги эскизов Кожевника: кольчуга 36+, перчатки
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 9435 AND `stat_type1` = 4 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 1988 AND `stat_type2` = 7 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 1988 AND `stat_type1` = 4 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 10331 AND `stat_type2` = 3 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 8187 AND `stat_type1` = 7 AND `stat_value1` = 7;
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 8187 AND `stat_type3` = 5 AND `stat_value3` = 6;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 9366 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 8347 AND `stat_type2` = 7 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14782 AND `stat_type2` = 6 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 14792 AND `stat_type1` = 6 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value3` = 12 WHERE `entry` = 14815 AND `stat_type3` = 7 AND `stat_value3` = 11;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1967380, 1967510, 1967530, 1967540, 1967620, 1967630);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1967380, 196738, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Reticulated Bone Gauntlets'),
(1967380, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1967380, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1967510, 196751, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Edgemaster''s Handguards'),
(1967510, 4304, 0, 33.3333, 0, 1, 1, 1, 1, 'Thick Leather'),
(1967510, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1967510, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1967530, 196753, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Stonerender Gauntlets'),
(1967530, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1967530, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1967530, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1967540, 196754, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Battlecaller Gauntlets'),
(1967540, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1967540, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1967620, 196762, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Darkspinner Claws'),
(1967620, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1967620, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1967630, 196763, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gauntlets of Accuracy'),
(1967630, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1967630, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(9435, 196738, 'Recipe: Reticulated Bone Gauntlets'),
(7917, 196739, 'Recipe: Barbaric Iron Gloves'),
(1988, 196740, 'Recipe: Chief Brigadier Gauntlets'),
(10331, 196741, 'Recipe: Scarlet Gauntlets'),
(14772, 196742, 'Recipe: Ravager''s Handwraps'),
(8187, 196743, 'Recipe: Turtle Scale Gloves'),
(9366, 196744, 'Recipe: Golden Scale Gauntlets'),
(4083, 196745, 'Recipe: Blackforge Gauntlets'),
(7925, 196746, 'Recipe: Mithril Scale Gloves'),
(8204, 196747, 'Recipe: Tough Scorpid Gloves'),
(8347, 196748, 'Recipe: Dragonscale Gauntlets'),
(14782, 196749, 'Recipe: Khan''s Gloves'),
(8128, 196750, 'Recipe: Myrmidon''s Gauntlets'),
(14551, 196751, 'Recipe: Edgemaster''s Handguards'),
(14792, 196752, 'Recipe: Protector Gauntlets'),
(17007, 196753, 'Recipe: Stonerender Gauntlets'),
(13126, 196754, 'Recipe: Battlecaller Gauntlets'),
(8267, 196755, 'Recipe: Ebonhold Gauntlets'),
(14802, 196756, 'Recipe: Bloodlust Gauntlets'),
(15078, 196757, 'Recipe: Heavy Scorpid Gauntlets'),
(20296, 196758, 'Recipe: Green Dragonscale Gauntlets'),
(12418, 196759, 'Recipe: Radiant Gloves'),
(8305, 196760, 'Recipe: Hero''s Gauntlets'),
(12632, 196761, 'Recipe: Storm Gauntlets'),
(13532, 196762, 'Recipe: Darkspinner Claws'),
(18349, 196763, 'Recipe: Gauntlets of Accuracy'),
(14815, 196764, 'Recipe: Warstrike Gauntlets'),
(20477, 196765, 'Recipe: Sandstalker Gauntlets'),
(20480, 196766, 'Recipe: Spitfire Gauntlets'),
(19692, 196767, 'Recipe: Bloodsoul Gauntlets'),
(19157, 196768, 'Recipe: Chromatic Gauntlets'),
(22194, 196769, 'Recipe: Black Grasp of the Destroyer');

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
(15570, 196770, 'Recipe: Marauder''s Gauntlets of the Bear'),
(15570, 196771, 'Recipe: Marauder''s Gauntlets of Strength'),
(15570, 196772, 'Recipe: Marauder''s Gauntlets of the Tiger'),
(7457, 196773, 'Recipe: Knight''s Gauntlets of the Monkey'),
(7457, 196774, 'Recipe: Knight''s Gauntlets of the Eagle'),
(7457, 196775, 'Recipe: Knight''s Gauntlets of the Tiger'),
(15581, 196776, 'Recipe: Sparkleshell Gauntlets of the Whale'),
(15581, 196777, 'Recipe: Sparkleshell Gauntlets of the Bear'),
(15581, 196778, 'Recipe: Sparkleshell Gauntlets of the Eagle'),
(15595, 196779, 'Recipe: Steadfast Gloves of the Boar'),
(15595, 196780, 'Recipe: Steadfast Gloves of the Gorilla'),
(15595, 196781, 'Recipe: Steadfast Gloves of the Whale'),
(9900, 196782, 'Recipe: Jazeraint Gauntlets of the Wolf'),
(9900, 196783, 'Recipe: Jazeraint Gauntlets of Spirit'),
(9900, 196784, 'Recipe: Jazeraint Gauntlets of the Tiger'),
(7489, 196785, 'Recipe: Captain''s Gauntlets of the Owl'),
(7489, 196786, 'Recipe: Captain''s Gauntlets of the Falcon'),
(7489, 196787, 'Recipe: Captain''s Gauntlets of the Tiger'),
(15605, 196788, 'Recipe: Ancient Gauntlets of Spirit'),
(15605, 196789, 'Recipe: Ancient Gauntlets of the Bear'),
(15605, 196790, 'Recipe: Ancient Gauntlets of the Falcon'),
(9930, 196791, 'Recipe: Brigade Gauntlets of Spirit'),
(9930, 196792, 'Recipe: Brigade Gauntlets of the Monkey'),
(9930, 196793, 'Recipe: Brigade Gauntlets of the Eagle'),
(15612, 196794, 'Recipe: Bonelink Gauntlets of the Wolf'),
(15612, 196795, 'Recipe: Bonelink Gauntlets of the Gorilla'),
(15612, 196796, 'Recipe: Bonelink Gauntlets of the Owl'),
(7541, 196797, 'Recipe: Champion''s Gauntlets of the Wolf'),
(7541, 196798, 'Recipe: Champion''s Gauntlets of Spirit'),
(7541, 196799, 'Recipe: Champion''s Gauntlets of the Falcon'),
(9960, 196800, 'Recipe: Warmonger''s Gauntlets of the Wolf'),
(9960, 196801, 'Recipe: Warmonger''s Gauntlets of the Gorilla'),
(9960, 196802, 'Recipe: Warmonger''s Gauntlets of the Bear'),
(15625, 196803, 'Recipe: Gryphon Mail Gauntlets of the Whale'),
(15625, 196804, 'Recipe: Gryphon Mail Gauntlets of the Monkey'),
(15625, 196805, 'Recipe: Gryphon Mail Gauntlets of the Owl'),
(15635, 196806, 'Recipe: Formidable Gauntlets of the Eagle'),
(15635, 196807, 'Recipe: Formidable Gauntlets of the Owl'),
(15635, 196808, 'Recipe: Formidable Gauntlets of the Tiger'),
(10080, 196809, 'Recipe: Lord''s Gauntlets of Spirit'),
(10080, 196810, 'Recipe: Lord''s Gauntlets of the Bear'),
(10080, 196811, 'Recipe: Lord''s Gauntlets of the Monkey'),
(10196, 196812, 'Recipe: Crusader''s Gauntlets of the Wolf'),
(10196, 196813, 'Recipe: Crusader''s Gauntlets of Spirit'),
(10196, 196814, 'Recipe: Crusader''s Gauntlets of the Owl'),
(15644, 196815, 'Recipe: Ironhide Gauntlets of the Wolf'),
(15644, 196816, 'Recipe: Ironhide Gauntlets of the Gorilla'),
(15644, 196817, 'Recipe: Ironhide Gauntlets of the Tiger'),
(15653, 196818, 'Recipe: Merciless Gauntlets of the Bear'),
(15653, 196819, 'Recipe: Merciless Gauntlets of the Owl'),
(15653, 196820, 'Recipe: Merciless Gauntlets of the Tiger'),
(10121, 196821, 'Recipe: Ornate Gauntlets of the Gorilla'),
(10121, 196822, 'Recipe: Ornate Gauntlets of the Monkey'),
(10121, 196823, 'Recipe: Ornate Gauntlets of the Eagle'),
(15662, 196824, 'Recipe: Impenetrable Gauntlets of the Gorilla'),
(15662, 196825, 'Recipe: Impenetrable Gauntlets of the Bear'),
(15662, 196826, 'Recipe: Impenetrable Gauntlets of the Falcon'),
(10232, 196827, 'Recipe: Engraved Gauntlets of the Wolf'),
(10232, 196828, 'Recipe: Engraved Gauntlets of the Monkey'),
(10232, 196829, 'Recipe: Engraved Gauntlets of the Falcon'),
(15672, 196830, 'Recipe: Magnificent Gauntlets of the Gorilla'),
(15672, 196831, 'Recipe: Magnificent Gauntlets of the Whale'),
(15672, 196832, 'Recipe: Magnificent Gauntlets of the Eagle'),
(20659, 196833, 'Recipe: Abyssal Mail Handguards of Restoration'),
(20659, 196834, 'Recipe: Abyssal Mail Handguards of Sorcery'),
(20659, 196835, 'Recipe: Abyssal Mail Handguards of Striking'),
(10161, 196836, 'Recipe: Mercurial Gauntlets of the Monkey'),
(10161, 196837, 'Recipe: Mercurial Gauntlets of the Falcon'),
(10161, 196838, 'Recipe: Mercurial Gauntlets of the Tiger'),
(10268, 196839, 'Recipe: Masterwork Gauntlets of the Boar'),
(10268, 196840, 'Recipe: Masterwork Gauntlets of the Bear'),
(10268, 196841, 'Recipe: Masterwork Gauntlets of the Owl'),
(15682, 196842, 'Recipe: Triumphant Gauntlets of the Boar'),
(15682, 196843, 'Recipe: Triumphant Gauntlets of the Monkey'),
(15682, 196844, 'Recipe: Triumphant Gauntlets of the Tiger');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15570, 7457, 15581, 15595, 9900, 7489, 15605, 9930, 15612, 7541, 9960, 15625, 15635, 10080, 10196, 15644, 15653, 10121, 15662, 10232, 15672, 20659, 10161, 10268, 15682) AND `Reference` = 0;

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
