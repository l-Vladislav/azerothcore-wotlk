-- Книги эскизов Портного: ткань 1-35, нагрудник
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 2572 AND `stat_type1` = 5 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 6238 AND `stat_type1` = 6 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 6241 AND `stat_type1` = 5 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 2957 AND `stat_type1` = 6 AND `stat_value1` = 2;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 6239 AND `stat_type1` = 6 AND `stat_value1` = 2;
UPDATE `item_template` SET `stat_value1` = 3 WHERE `entry` = 6527 AND `stat_type1` = 5 AND `stat_value1` = 2;
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 6527 AND `stat_type2` = 7 AND `stat_value2` = 1;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 3019 AND `stat_type1` = 4 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 14398 AND `stat_type1` = 3 AND `stat_value1` = 4;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 7111 AND `stat_type1` = 7 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value3` = 13 WHERE `entry` = 14407 AND `stat_type3` = 6 AND `stat_value3` = 15;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 14407 AND `stat_type2` = 4 AND `stat_value2` = 2;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1973710, 1973720, 1973730, 1973760, 1973770, 1973820, 1973860, 1973920);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1973710, 197371, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Journeyman''s Vest'),
(1973710, 2996, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Linen Cloth'),
(1973710, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1973720, 197372, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Journeyman''s Robe'),
(1973720, 2996, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Linen Cloth'),
(1973720, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1973730, 197373, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Foreman Vest'),
(1973730, 2996, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Linen Cloth'),
(1973730, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1973760, 197376, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ancestral Tunic'),
(1973760, 2996, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Linen Cloth'),
(1973760, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1973770, 197377, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ancestral Robe'),
(1973770, 2996, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Linen Cloth'),
(1973770, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1973820, 197382, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Noble''s Robe'),
(1973820, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1973820, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1973820, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1973860, 197386, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Robe of Evocation'),
(1973860, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1973860, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1973920, 197392, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Tree Bark Jacket'),
(1973920, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1973920, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(2572, 197368, 'Recipe: Red Linen Robe'),
(6238, 197369, 'Recipe: Brown Linen Robe'),
(6241, 197370, 'Recipe: White Linen Robe'),
(2957, 197371, 'Recipe: Journeyman''s Vest'),
(6511, 197372, 'Recipe: Journeyman''s Robe'),
(10553, 197373, 'Recipe: Foreman Vest'),
(6239, 197374, 'Recipe: Red Linen Vest'),
(6240, 197375, 'Recipe: Blue Linen Vest'),
(3292, 197376, 'Recipe: Ancestral Tunic'),
(6527, 197377, 'Recipe: Ancestral Robe'),
(2578, 197378, 'Recipe: Barbaric Linen Vest'),
(6242, 197379, 'Recipe: Blue Linen Robe'),
(2969, 197380, 'Recipe: Spellbinder Vest'),
(6528, 197381, 'Recipe: Spellbinder Robe'),
(3019, 197382, 'Recipe: Noble''s Robe'),
(3310, 197383, 'Recipe: Barbaric Cloth Vest'),
(6243, 197384, 'Recipe: Green Woolen Robe'),
(6531, 197385, 'Recipe: Barbaric Cloth Robe'),
(14150, 197386, 'Recipe: Robe of Evocation'),
(6263, 197387, 'Recipe: Blue Overalls'),
(2585, 197388, 'Recipe: Gray Woolen Robe'),
(2981, 197389, 'Recipe: Seer''s Robe'),
(6561, 197390, 'Recipe: Seer''s Padded Armor'),
(14369, 197391, 'Recipe: Mystic''s Wrap'),
(1486, 197392, 'Recipe: Tree Bark Jacket'),
(6608, 197393, 'Recipe: Bright Armor'),
(14372, 197394, 'Recipe: Sanguine Armor'),
(2234, 197395, 'Recipe: Nightwalker Armor'),
(4324, 197396, 'Recipe: Azure Silk Vest'),
(7110, 197397, 'Recipe: Silver-thread Armor'),
(7065, 197398, 'Recipe: Green Silk Armor'),
(14398, 197399, 'Recipe: Resilient Tunic'),
(7051, 197400, 'Recipe: Earthen Vest'),
(7111, 197401, 'Recipe: Nightsky Armor'),
(14407, 197402, 'Recipe: Stonecloth Vest');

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
(14091, 197403, 'Recipe: Beaded Robe of the Whale'),
(14091, 197404, 'Recipe: Beaded Robe of the Eagle'),
(14091, 197405, 'Recipe: Beaded Robe of the Owl'),
(14094, 197406, 'Recipe: Beaded Wraps of the Whale'),
(14094, 197407, 'Recipe: Beaded Wraps of the Eagle'),
(14094, 197408, 'Recipe: Beaded Wraps of the Owl'),
(6266, 197409, 'Recipe: Disciple''s Vest of Intellect'),
(6266, 197410, 'Recipe: Disciple''s Vest of the Eagle'),
(6266, 197411, 'Recipe: Disciple''s Vest of the Owl'),
(6512, 197412, 'Recipe: Disciple''s Robe of the Whale'),
(6512, 197413, 'Recipe: Disciple''s Robe of the Eagle'),
(6512, 197414, 'Recipe: Disciple''s Robe of the Owl'),
(9748, 197415, 'Recipe: Simple Robe of Spirit'),
(9748, 197416, 'Recipe: Simple Robe of Intellect'),
(9748, 197417, 'Recipe: Simple Robe of the Owl'),
(9749, 197418, 'Recipe: Simple Blouse of the Eagle'),
(9749, 197419, 'Recipe: Simple Blouse of Nature''s Wrath'),
(9749, 197420, 'Recipe: Simple Blouse of Frozen Wrath'),
(14096, 197421, 'Recipe: Native Vest of Spirit'),
(14096, 197422, 'Recipe: Native Vest of the Whale'),
(14096, 197423, 'Recipe: Native Vest of the Owl'),
(14109, 197424, 'Recipe: Native Robe of Spirit'),
(14109, 197425, 'Recipe: Native Robe of Intellect'),
(14109, 197426, 'Recipe: Native Robe of the Eagle'),
(6536, 197427, 'Recipe: Willow Vest of the Wolf'),
(6536, 197428, 'Recipe: Willow Vest of the Eagle'),
(6536, 197429, 'Recipe: Willow Vest of the Owl'),
(6538, 197430, 'Recipe: Willow Robe of the Wolf'),
(6538, 197431, 'Recipe: Willow Robe of the Eagle'),
(6538, 197432, 'Recipe: Willow Robe of the Owl'),
(14120, 197433, 'Recipe: Aboriginal Robe of the Wolf'),
(14120, 197434, 'Recipe: Aboriginal Robe of the Whale'),
(14120, 197435, 'Recipe: Aboriginal Robe of the Owl'),
(14121, 197436, 'Recipe: Aboriginal Vest of the Wolf'),
(14121, 197437, 'Recipe: Aboriginal Vest of Spirit'),
(14121, 197438, 'Recipe: Aboriginal Vest of the Whale'),
(14175, 197439, 'Recipe: Buccaneer''s Vest of Intellect'),
(14175, 197440, 'Recipe: Buccaneer''s Vest of the Whale'),
(14175, 197441, 'Recipe: Buccaneer''s Vest of the Eagle'),
(14133, 197442, 'Recipe: Ritual Tunic of Spirit'),
(14133, 197443, 'Recipe: Ritual Tunic of the Eagle'),
(14133, 197444, 'Recipe: Ritual Tunic of the Owl'),
(6567, 197445, 'Recipe: Shimmering Armor of Spirit'),
(6567, 197446, 'Recipe: Shimmering Armor of the Eagle'),
(6567, 197447, 'Recipe: Shimmering Armor of the Owl'),
(14158, 197448, 'Recipe: Pagan Vest of Spirit'),
(14158, 197449, 'Recipe: Pagan Vest of Intellect'),
(14158, 197450, 'Recipe: Pagan Vest of the Whale'),
(9774, 197451, 'Recipe: Greenweave Vest of Spirit'),
(9774, 197452, 'Recipe: Greenweave Vest of Intellect'),
(9774, 197453, 'Recipe: Greenweave Vest of the Whale'),
(9791, 197454, 'Recipe: Ivycloth Tunic of the Whale'),
(9791, 197455, 'Recipe: Ivycloth Tunic of the Eagle'),
(9791, 197456, 'Recipe: Ivycloth Tunic of the Owl'),
(14180, 197457, 'Recipe: Watcher''s Jerkin of Spirit'),
(14180, 197458, 'Recipe: Watcher''s Jerkin of the Whale'),
(14180, 197459, 'Recipe: Watcher''s Jerkin of the Eagle'),
(14190, 197460, 'Recipe: Raincaller Vest of the Whale'),
(14190, 197461, 'Recipe: Raincaller Vest of the Eagle'),
(14190, 197462, 'Recipe: Raincaller Vest of the Owl'),
(6609, 197463, 'Recipe: Sage''s Cloth of the Whale'),
(6609, 197464, 'Recipe: Sage''s Cloth of the Eagle'),
(6609, 197465, 'Recipe: Sage''s Cloth of the Owl'),
(9819, 197466, 'Recipe: Durable Tunic of Spirit'),
(9819, 197467, 'Recipe: Durable Tunic of Intellect'),
(9819, 197468, 'Recipe: Durable Tunic of the Whale'),
(7353, 197469, 'Recipe: Elder''s Padded Armor of Spirit'),
(7353, 197470, 'Recipe: Elder''s Padded Armor of Intellect'),
(7353, 197471, 'Recipe: Elder''s Padded Armor of Stamina'),
(14202, 197472, 'Recipe: Thistlefur Jerkin of Spirit'),
(14202, 197473, 'Recipe: Thistlefur Jerkin of Intellect'),
(14202, 197474, 'Recipe: Thistlefur Jerkin of Stamina'),
(14215, 197475, 'Recipe: Vital Tunic of the Whale'),
(14215, 197476, 'Recipe: Vital Tunic of the Eagle'),
(14215, 197477, 'Recipe: Vital Tunic of Frozen Wrath'),
(9844, 197478, 'Recipe: Conjurer''s Vest of Intellect'),
(9844, 197479, 'Recipe: Conjurer''s Vest of the Eagle'),
(9844, 197480, 'Recipe: Conjurer''s Vest of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14091, 14094, 6266, 6512, 9748, 9749, 14096, 14109, 6536, 6538, 14120, 14121, 14175, 14133, 6567, 14158, 9774, 9791, 14180, 14190, 6609, 9819, 7353, 14202, 14215, 9844) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
