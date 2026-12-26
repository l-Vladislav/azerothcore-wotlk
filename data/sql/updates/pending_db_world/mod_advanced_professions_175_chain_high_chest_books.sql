-- Книги эскизов Кожевника: кольчуга 36+, нагрудник
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 3844 AND `stat_type2` = 4 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 4074 AND `stat_type1` = 4 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value1` = 13 WHERE `entry` = 14760 AND `stat_type1` = 4 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 14760 AND `stat_type2` = 7 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 8189 AND `stat_type1` = 7 AND `stat_value1` = 9;
UPDATE `item_template` SET `stat_value3` = 10 WHERE `entry` = 8189 AND `stat_type3` = 5 AND `stat_value3` = 9;
UPDATE `item_template` SET `stat_value3` = 10 WHERE `entry` = 1715 AND `stat_type3` = 4 AND `stat_value3` = 9;
UPDATE `item_template` SET `stat_value3` = 1 WHERE `entry` = 1981 AND `stat_type3` = 3 AND `stat_value3` = 5;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 8203 AND `stat_type2` = 6 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 1677 AND `stat_type2` = 6 AND `stat_value2` = 8;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1962260, 1962270, 1962470, 1962520, 1962530);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1962260, 196226, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Polished Jazeraint Armor'),
(1962260, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1962260, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1962260, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1962260, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1962270, 196227, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Icemail Jerkin'),
(1962270, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1962270, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1962270, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1962470, 196247, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dreamwalker Armor'),
(1962470, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1962470, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1962470, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1962470, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1962520, 196252, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Chestguard of Undead Slaying'),
(1962520, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1962520, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1962520, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1962530, 196253, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Warstrike Chestguard'),
(1962530, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1962530, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3844, 196219, 'Recipe: Green Iron Hauberk'),
(4074, 196220, 'Recipe: Mail Combat Armor'),
(14760, 196221, 'Recipe: Enduring Breastplate'),
(3845, 196222, 'Recipe: Golden Scale Cuirass'),
(7963, 196223, 'Recipe: Steel Breastplate'),
(6411, 196224, 'Recipe: Chief Brigadier Armor'),
(8189, 196225, 'Recipe: Turtle Scale Breastplate'),
(1715, 196226, 'Recipe: Polished Jazeraint Armor'),
(1981, 196227, 'Recipe: Icemail Jerkin'),
(8203, 196228, 'Recipe: Tough Scorpid Breastplate'),
(14768, 196229, 'Recipe: Ravager''s Armor'),
(1677, 196230, 'Recipe: Drake-scale Vest'),
(4082, 196231, 'Recipe: Blackforge Breastplate'),
(14779, 196232, 'Recipe: Khan''s Chestpiece'),
(8126, 196233, 'Recipe: Myrmidon''s Breastplate'),
(8367, 196234, 'Recipe: Dragonscale Breastplate'),
(15045, 196235, 'Recipe: Green Dragonscale Breastplate'),
(15076, 196236, 'Recipe: Heavy Scorpid Vest'),
(12415, 196237, 'Recipe: Radiant Breastplate'),
(12624, 196238, 'Recipe: Wildthorn Mail'),
(14789, 196239, 'Recipe: Protector Breastplate'),
(8265, 196240, 'Recipe: Ebonhold Armor'),
(11606, 196241, 'Recipe: Dark Iron Mail'),
(15048, 196242, 'Recipe: Blue Dragonscale Breastplate'),
(15050, 196243, 'Recipe: Black Dragonscale Breastplate'),
(14798, 196244, 'Recipe: Bloodlust Breastplate'),
(15047, 196245, 'Recipe: Red Dragonscale Breastplate'),
(8303, 196246, 'Recipe: Hero''s Breastplate'),
(13123, 196247, 'Recipe: Dreamwalker Armor'),
(15141, 196248, 'Recipe: Onyxia Scale Breastplate'),
(20478, 196249, 'Recipe: Sandstalker Breastplate'),
(20479, 196250, 'Recipe: Spitfire Breastplate'),
(12641, 196251, 'Recipe: Invulnerable Mail'),
(23088, 196252, 'Recipe: Chestguard of Undead Slaying'),
(14811, 196253, 'Recipe: Warstrike Chestguard'),
(19690, 196254, 'Recipe: Bloodsoul Breastplate'),
(20380, 196255, 'Recipe: Dreamscale Breastplate'),
(22191, 196256, 'Recipe: Obsidian Mail Tunic');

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
(15546, 196257, 'Recipe: Thick Scale Breastplate of the Boar'),
(15546, 196258, 'Recipe: Thick Scale Breastplate of Stamina'),
(15546, 196259, 'Recipe: Thick Scale Breastplate of Strength'),
(15557, 196260, 'Recipe: Pillager''s Chestguard of the Boar'),
(15557, 196261, 'Recipe: Pillager''s Chestguard of the Bear'),
(15557, 196262, 'Recipe: Pillager''s Chestguard of the Tiger'),
(9866, 196263, 'Recipe: Renegade Chestguard of the Gorilla'),
(9866, 196264, 'Recipe: Renegade Chestguard of the Whale'),
(9866, 196265, 'Recipe: Renegade Chestguard of the Tiger'),
(7454, 196266, 'Recipe: Knight''s Breastplate of the Gorilla'),
(7454, 196267, 'Recipe: Knight''s Breastplate of the Eagle'),
(7454, 196268, 'Recipe: Knight''s Breastplate of the Tiger'),
(15567, 196269, 'Recipe: Marauder''s Tunic of the Wolf'),
(15567, 196270, 'Recipe: Marauder''s Tunic of the Eagle'),
(15567, 196271, 'Recipe: Marauder''s Tunic of the Owl'),
(15578, 196272, 'Recipe: Sparkleshell Breastplate of Spirit'),
(15578, 196273, 'Recipe: Sparkleshell Breastplate of the Monkey'),
(15578, 196274, 'Recipe: Sparkleshell Breastplate of the Falcon'),
(9897, 196275, 'Recipe: Jazeraint Chestguard of Intellect'),
(9897, 196276, 'Recipe: Jazeraint Chestguard of Agility'),
(9897, 196277, 'Recipe: Jazeraint Chestguard of the Owl'),
(15591, 196278, 'Recipe: Steadfast Breastplate of Spirit'),
(15591, 196279, 'Recipe: Steadfast Breastplate of Intellect'),
(15591, 196280, 'Recipe: Steadfast Breastplate of the Owl'),
(7486, 196281, 'Recipe: Captain''s Breastplate of the Whale'),
(7486, 196282, 'Recipe: Captain''s Breastplate of the Eagle'),
(7486, 196283, 'Recipe: Captain''s Breastplate of Stamina'),
(9928, 196284, 'Recipe: Brigade Breastplate of Agility'),
(9928, 196285, 'Recipe: Brigade Breastplate of the Monkey'),
(9928, 196286, 'Recipe: Brigade Breastplate of the Falcon'),
(15601, 196287, 'Recipe: Ancient Chestpiece of the Whale'),
(15601, 196288, 'Recipe: Ancient Chestpiece of the Eagle'),
(15601, 196289, 'Recipe: Ancient Chestpiece of the Owl'),
(15609, 196290, 'Recipe: Bonelink Armor of the Whale'),
(15609, 196291, 'Recipe: Bonelink Armor of the Owl'),
(15609, 196292, 'Recipe: Bonelink Armor of the Falcon'),
(7538, 196293, 'Recipe: Champion''s Armor of Intellect'),
(7538, 196294, 'Recipe: Champion''s Armor of Agility'),
(7538, 196295, 'Recipe: Champion''s Armor of Stamina'),
(9957, 196296, 'Recipe: Warmonger''s Chestpiece of the Wolf'),
(9957, 196297, 'Recipe: Warmonger''s Chestpiece of Spirit'),
(9957, 196298, 'Recipe: Warmonger''s Chestpiece of the Eagle'),
(15622, 196299, 'Recipe: Gryphon Mail Breastplate of Spirit'),
(15622, 196300, 'Recipe: Gryphon Mail Breastplate of Intellect'),
(15622, 196301, 'Recipe: Gryphon Mail Breastplate of Agility'),
(15631, 196302, 'Recipe: Formidable Chestpiece of the Whale'),
(15631, 196303, 'Recipe: Formidable Chestpiece of the Eagle'),
(15631, 196304, 'Recipe: Formidable Chestpiece of the Owl'),
(10077, 196305, 'Recipe: Lord''s Breastplate of the Wolf'),
(10077, 196306, 'Recipe: Lord''s Breastplate of Spirit'),
(10077, 196307, 'Recipe: Lord''s Breastplate of the Falcon'),
(10193, 196308, 'Recipe: Crusader''s Armor of the Whale'),
(10193, 196309, 'Recipe: Crusader''s Armor of Agility'),
(10193, 196310, 'Recipe: Crusader''s Armor of the Monkey'),
(15640, 196311, 'Recipe: Ironhide Breastplate of the Monkey'),
(15640, 196312, 'Recipe: Ironhide Breastplate of the Eagle'),
(15640, 196313, 'Recipe: Ironhide Breastplate of the Falcon'),
(15650, 196314, 'Recipe: Merciless Surcoat of the Wolf'),
(15650, 196315, 'Recipe: Merciless Surcoat of Intellect'),
(15650, 196316, 'Recipe: Merciless Surcoat of the Owl'),
(10118, 196317, 'Recipe: Ornate Breastplate of the Wolf'),
(10118, 196318, 'Recipe: Ornate Breastplate of the Gorilla'),
(10118, 196319, 'Recipe: Ornate Breastplate of Agility'),
(10230, 196320, 'Recipe: Engraved Breastplate of the Gorilla'),
(10230, 196321, 'Recipe: Engraved Breastplate of the Whale'),
(10230, 196322, 'Recipe: Engraved Breastplate of the Monkey'),
(15660, 196323, 'Recipe: Impenetrable Breastplate of the Boar'),
(15660, 196324, 'Recipe: Impenetrable Breastplate of the Monkey'),
(15660, 196325, 'Recipe: Impenetrable Breastplate of the Falcon'),
(15669, 196326, 'Recipe: Magnificent Breastplate of the Wolf'),
(15669, 196327, 'Recipe: Magnificent Breastplate of the Eagle'),
(15669, 196328, 'Recipe: Magnificent Breastplate of the Owl'),
(10157, 196329, 'Recipe: Mercurial Breastplate of Intellect'),
(10157, 196330, 'Recipe: Mercurial Breastplate of the Whale'),
(10157, 196331, 'Recipe: Mercurial Breastplate of the Owl'),
(10266, 196332, 'Recipe: Masterwork Breastplate of Spirit'),
(10266, 196333, 'Recipe: Masterwork Breastplate of Agility'),
(10266, 196334, 'Recipe: Masterwork Breastplate of the Eagle'),
(15680, 196335, 'Recipe: Triumphant Chestpiece of the Wolf'),
(15680, 196336, 'Recipe: Triumphant Chestpiece of the Monkey'),
(15680, 196337, 'Recipe: Triumphant Chestpiece of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15546, 15557, 9866, 7454, 15567, 15578, 9897, 15591, 7486, 9928, 15601, 15609, 7538, 9957, 15622, 15631, 10077, 10193, 15640, 15650, 10118, 10230, 15660, 15669, 10157, 10266, 15680) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
