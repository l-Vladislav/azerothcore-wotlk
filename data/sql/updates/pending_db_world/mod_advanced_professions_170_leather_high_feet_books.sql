-- Книги эскизов Кожевника: кожа 36+, сапоги
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 9398 AND `stat_type1` = 3 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 9398 AND `stat_type2` = 7 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 14599 AND `stat_type1` = 5 AND `stat_value1` = 7;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 6431 AND `stat_type1` = 4 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value2` = 16 WHERE `entry` = 8117 AND `stat_type2` = 3 AND `stat_value2` = 13;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 8197 AND `stat_type1` = 3 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value3` = 12 WHERE `entry` = 8256 AND `stat_type3` = 3 AND `stat_value3` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1957580, 1957660, 1957730, 1957770);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1957580, 195758, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Worn Running Boots'),
(1957580, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1957580, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1957660, 195766, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sandals of the Insurgent'),
(1957660, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1957660, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1957730, 195773, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Mud Stained Boots'),
(1957730, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1957730, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1957770, 195777, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Boots of Fright'),
(1957770, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1957770, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(7390, 195756, 'Recipe: Dusky Boots'),
(7391, 195757, 'Recipe: Swift Boots'),
(9398, 195758, 'Recipe: Worn Running Boots'),
(14599, 195759, 'Recipe: Warden''s Footpads'),
(6431, 195760, 'Recipe: Imperial Leather Boots'),
(14653, 195761, 'Recipe: Scorpashi Slippers'),
(8117, 195762, 'Recipe: Heraldic Boots'),
(8197, 195763, 'Recipe: Nightscape Boots'),
(14662, 195764, 'Recipe: Keeper''s Hooves'),
(8256, 195765, 'Recipe: Serpentskin Boots'),
(13111, 195766, 'Recipe: Sandals of the Insurgent'),
(15071, 195767, 'Recipe: Frostsaber Boots'),
(15073, 195768, 'Recipe: Chimeric Boots'),
(14671, 195769, 'Recipe: Pridelord Boots'),
(8294, 195770, 'Recipe: Traveler''s Boots'),
(19052, 195771, 'Recipe: Dawn Treaders'),
(16982, 195772, 'Recipe: Corehound Boots'),
(18476, 195773, 'Recipe: Mud Stained Boots'),
(14681, 195774, 'Recipe: Indomitable Boots'),
(18506, 195775, 'Recipe: Mongoose Boots'),
(22760, 195776, 'Recipe: Bramblewood Boots'),
(20634, 195777, 'Recipe: Boots of Fright');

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
(9885, 195778, 'Recipe: Huntsman''s Boots of Agility'),
(9885, 195779, 'Recipe: Huntsman''s Boots of the Monkey'),
(9885, 195780, 'Recipe: Huntsman''s Boots of Stamina'),
(15152, 195781, 'Recipe: Nocturnal Shoes of Spirit'),
(15152, 195782, 'Recipe: Nocturnal Shoes of the Whale'),
(15152, 195783, 'Recipe: Nocturnal Shoes of the Owl'),
(7481, 195784, 'Recipe: Ranger Boots of the Whale'),
(7481, 195785, 'Recipe: Ranger Boots of the Monkey'),
(7481, 195786, 'Recipe: Ranger Boots of the Falcon'),
(9917, 195787, 'Recipe: Tracker''s Boots of the Gorilla'),
(9917, 195788, 'Recipe: Tracker''s Boots of the Whale'),
(9917, 195789, 'Recipe: Tracker''s Boots of the Monkey'),
(15370, 195790, 'Recipe: Wolf Rider''s Boots of Agility'),
(15370, 195791, 'Recipe: Wolf Rider''s Boots of the Bear'),
(15370, 195792, 'Recipe: Wolf Rider''s Boots of the Eagle'),
(15162, 195793, 'Recipe: Imposing Boots of the Bear'),
(15162, 195794, 'Recipe: Imposing Boots of the Eagle'),
(15162, 195795, 'Recipe: Imposing Boots of the Falcon'),
(7531, 195796, 'Recipe: Cabalist Boots of the Gorilla'),
(7531, 195797, 'Recipe: Cabalist Boots of the Bear'),
(7531, 195798, 'Recipe: Cabalist Boots of the Owl'),
(15379, 195799, 'Recipe: Rageclaw Boots of the Monkey'),
(15379, 195800, 'Recipe: Rageclaw Boots of the Eagle'),
(15379, 195801, 'Recipe: Rageclaw Boots of the Falcon'),
(8213, 195802, 'Recipe: Wild Leather Boots of Spirit'),
(8213, 195803, 'Recipe: Wild Leather Boots of the Whale'),
(8213, 195804, 'Recipe: Wild Leather Boots of the Eagle'),
(9948, 195805, 'Recipe: Chieftain''s Boots of the Monkey'),
(9948, 195806, 'Recipe: Chieftain''s Boots of the Owl'),
(9948, 195807, 'Recipe: Chieftain''s Boots of the Falcon'),
(15171, 195808, 'Recipe: Potent Boots of the Gorilla'),
(15171, 195809, 'Recipe: Potent Boots of Agility'),
(15171, 195810, 'Recipe: Potent Boots of the Bear'),
(10068, 195811, 'Recipe: Righteous Boots of Spirit'),
(10068, 195812, 'Recipe: Righteous Boots of Agility'),
(10068, 195813, 'Recipe: Righteous Boots of Stamina'),
(15389, 195814, 'Recipe: Jadefire Sabatons of the Gorilla'),
(15389, 195815, 'Recipe: Jadefire Sabatons of Spirit'),
(15389, 195816, 'Recipe: Jadefire Sabatons of the Bear'),
(10183, 195817, 'Recipe: Swashbuckler''s Boots of the Whale'),
(10183, 195818, 'Recipe: Swashbuckler''s Boots of the Monkey'),
(10183, 195819, 'Recipe: Swashbuckler''s Boots of the Eagle'),
(15181, 195820, 'Recipe: Praetorian Boots of the Owl'),
(15181, 195821, 'Recipe: Praetorian Boots of the Falcon'),
(15181, 195822, 'Recipe: Praetorian Boots of Fire Resistance'),
(10106, 195823, 'Recipe: Wanderer''s Boots of the Gorilla'),
(10106, 195824, 'Recipe: Wanderer''s Boots of the Bear'),
(10106, 195825, 'Recipe: Wanderer''s Boots of the Falcon'),
(15426, 195826, 'Recipe: Peerless Boots of the Gorilla'),
(15426, 195827, 'Recipe: Peerless Boots of the Owl'),
(15426, 195828, 'Recipe: Peerless Boots of the Falcon'),
(10222, 195829, 'Recipe: Nightshade Boots of Agility'),
(10222, 195830, 'Recipe: Nightshade Boots of the Monkey'),
(10222, 195831, 'Recipe: Nightshade Boots of the Eagle'),
(15189, 195832, 'Recipe: Grand Boots of the Whale'),
(15189, 195833, 'Recipe: Grand Boots of the Bear'),
(15189, 195834, 'Recipe: Grand Boots of the Monkey'),
(20658, 195835, 'Recipe: Abyssal Leather Boots of Restoration'),
(20658, 195836, 'Recipe: Abyssal Leather Boots of Sorcery'),
(20658, 195837, 'Recipe: Abyssal Leather Boots of Striking'),
(10146, 195838, 'Recipe: Mighty Boots of the Wolf'),
(10146, 195839, 'Recipe: Mighty Boots of the Bear'),
(10146, 195840, 'Recipe: Mighty Boots of the Monkey'),
(10257, 195841, 'Recipe: Adventurer''s Boots of the Boar'),
(10257, 195842, 'Recipe: Adventurer''s Boots of the Wolf'),
(10257, 195843, 'Recipe: Adventurer''s Boots of the Tiger'),
(15435, 195844, 'Recipe: Supreme Shoes of the Boar'),
(15435, 195845, 'Recipe: Supreme Shoes of Strength'),
(15435, 195846, 'Recipe: Supreme Shoes of the Tiger');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9885, 15152, 7481, 9917, 15370, 15162, 7531, 15379, 8213, 9948, 15171, 10068, 15389, 10183, 15181, 10106, 15426, 10222, 15189, 20658, 10146, 10257, 15435) AND `Reference` = 0;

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
