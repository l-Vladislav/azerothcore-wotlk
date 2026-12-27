-- Книги эскизов Портного: ткань 1-35, сапоги
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 4321 AND `stat_type2` = 3 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 6416 AND `stat_type1` = 6 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 6416 AND `stat_type2` = 7 AND `stat_value2` = 3;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1976600, 1976740);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1976600, 197660, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Walking Boots'),
(1976600, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1976600, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1976600, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1976740, 197674, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Moccasins of the White Hare'),
(1976740, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1976740, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3307, 197657, 'Recipe: Barbaric Cloth Boots'),
(4312, 197658, 'Recipe: Soft-soled Linen Boots'),
(2983, 197659, 'Recipe: Seer''s Boots'),
(4660, 197660, 'Recipe: Walking Boots'),
(14364, 197661, 'Recipe: Mystic''s Slippers'),
(2583, 197662, 'Recipe: Woolen Boots'),
(4313, 197663, 'Recipe: Red Woolen Boots'),
(1560, 197664, 'Recipe: Bluegill Sandals'),
(2168, 197665, 'Recipe: Foreman''s Boots'),
(3065, 197666, 'Recipe: Bright Boots'),
(3076, 197667, 'Recipe: Smoldering Boots'),
(14374, 197668, 'Recipe: Sanguine Sandals'),
(2232, 197669, 'Recipe: Dark Runner Boots'),
(4320, 197670, 'Recipe: Spidersilk Boots'),
(6394, 197671, 'Recipe: Silver-thread Boots'),
(4321, 197672, 'Recipe: Spider Silk Slippers'),
(7027, 197673, 'Recipe: Boots of Darkness'),
(13099, 197674, 'Recipe: Moccasins of the White Hare'),
(14399, 197675, 'Recipe: Resilient Boots'),
(6406, 197676, 'Recipe: Nightsky Boots'),
(4325, 197677, 'Recipe: Boots of the Enchanter'),
(14408, 197678, 'Recipe: Stonecloth Boots'),
(6416, 197679, 'Recipe: Aurora Boots'),
(14418, 197680, 'Recipe: Silksand Boots');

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
(6537, 197681, 'Recipe: Willow Boots of Spirit'),
(6537, 197682, 'Recipe: Willow Boots of the Whale'),
(6537, 197683, 'Recipe: Willow Boots of the Eagle'),
(14114, 197684, 'Recipe: Aboriginal Footwraps of the Whale'),
(14114, 197685, 'Recipe: Aboriginal Footwraps of the Eagle'),
(14114, 197686, 'Recipe: Aboriginal Footwraps of the Owl'),
(14174, 197687, 'Recipe: Buccaneer''s Boots of the Whale'),
(14174, 197688, 'Recipe: Buccaneer''s Boots of the Eagle'),
(14174, 197689, 'Recipe: Buccaneer''s Boots of the Owl'),
(14129, 197690, 'Recipe: Ritual Sandals of Spirit'),
(14129, 197691, 'Recipe: Ritual Sandals of the Whale'),
(14129, 197692, 'Recipe: Ritual Sandals of the Eagle'),
(6562, 197693, 'Recipe: Shimmering Boots of the Whale'),
(6562, 197694, 'Recipe: Shimmering Boots of the Eagle'),
(6562, 197695, 'Recipe: Shimmering Boots of the Owl'),
(14159, 197696, 'Recipe: Pagan Shoes of the Eagle'),
(14159, 197697, 'Recipe: Pagan Shoes of the Owl'),
(14159, 197698, 'Recipe: Pagan Shoes of the Falcon'),
(9767, 197699, 'Recipe: Greenweave Sandals of the Whale'),
(9767, 197700, 'Recipe: Greenweave Sandals of the Eagle'),
(9767, 197701, 'Recipe: Greenweave Sandals of the Owl'),
(9792, 197702, 'Recipe: Ivycloth Boots of the Whale'),
(9792, 197703, 'Recipe: Ivycloth Boots of the Eagle'),
(9792, 197704, 'Recipe: Ivycloth Boots of the Owl'),
(14176, 197705, 'Recipe: Watcher''s Boots of the Whale'),
(14176, 197706, 'Recipe: Watcher''s Boots of the Eagle'),
(14176, 197707, 'Recipe: Watcher''s Boots of the Owl'),
(6612, 197708, 'Recipe: Sage''s Boots of Spirit'),
(6612, 197709, 'Recipe: Sage''s Boots of the Eagle'),
(6612, 197710, 'Recipe: Sage''s Boots of the Owl'),
(14195, 197711, 'Recipe: Raincaller Boots of the Whale'),
(14195, 197712, 'Recipe: Raincaller Boots of the Eagle'),
(14195, 197713, 'Recipe: Raincaller Boots of Stamina'),
(9820, 197714, 'Recipe: Durable Boots of Spirit'),
(9820, 197715, 'Recipe: Durable Boots of Intellect'),
(9820, 197716, 'Recipe: Durable Boots of the Eagle'),
(14196, 197717, 'Recipe: Thistlefur Sandals of Intellect'),
(14196, 197718, 'Recipe: Thistlefur Sandals of the Whale'),
(14196, 197719, 'Recipe: Thistlefur Sandals of the Falcon'),
(7354, 197720, 'Recipe: Elder''s Boots of Intellect'),
(7354, 197721, 'Recipe: Elder''s Boots of the Eagle'),
(7354, 197722, 'Recipe: Elder''s Boots of the Owl'),
(14214, 197723, 'Recipe: Vital Boots of the Whale'),
(14214, 197724, 'Recipe: Vital Boots of Stamina'),
(14214, 197725, 'Recipe: Vital Boots of the Owl'),
(9845, 197726, 'Recipe: Conjurer''s Shoes of the Eagle'),
(9845, 197727, 'Recipe: Conjurer''s Shoes of the Owl'),
(9845, 197728, 'Recipe: Conjurer''s Shoes of the Falcon'),
(7434, 197729, 'Recipe: Twilight Boots of Spirit'),
(7434, 197730, 'Recipe: Twilight Boots of the Eagle'),
(7434, 197731, 'Recipe: Twilight Boots of the Falcon'),
(14218, 197732, 'Recipe: Geomancer''s Boots of Spirit'),
(14218, 197733, 'Recipe: Geomancer''s Boots of the Eagle'),
(14218, 197734, 'Recipe: Geomancer''s Boots of the Owl'),
(14236, 197735, 'Recipe: Embersilk Boots of Spirit'),
(14236, 197736, 'Recipe: Embersilk Boots of the Whale'),
(14236, 197737, 'Recipe: Embersilk Boots of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (6537, 14114, 14174, 14129, 6562, 14159, 9767, 9792, 14176, 6612, 14195, 9820, 14196, 7354, 14214, 9845, 7434, 14218, 14236) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
