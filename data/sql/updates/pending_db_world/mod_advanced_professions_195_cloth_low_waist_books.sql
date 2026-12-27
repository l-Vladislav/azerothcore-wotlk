-- Книги эскизов Портного: ткань 1-35, пояс
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 1299 AND `stat_type2` = 6 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 4785 AND `stat_type1` = 7 AND `stat_value1` = 3;
UPDATE `item_template` SET `stat_value3` = 4 WHERE `entry` = 14414 AND `stat_type3` = 3 AND `stat_value3` = 3;
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 13105 AND `stat_type1` = 5 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value3` = 2 WHERE `entry` = 13105 AND `stat_type3` = 6 AND `stat_value3` = 6;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1974840, 1974850, 1974870, 1974880, 1974900, 1974910, 1974950, 1975020);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1974840, 197484, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Girdle of Nobility'),
(1974840, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1974840, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1974840, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1974850, 197485, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Jewel-encrusted Sash'),
(1974850, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1974850, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1974870, 197487, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Keller''s Girdle'),
(1974870, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1974870, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1974880, 197488, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Tarantula Silk Sash'),
(1974880, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1974880, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1974900, 197490, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Brimstone Belt'),
(1974900, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1974900, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1974910, 197491, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ghamoo-ra''s Bind'),
(1974910, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1974910, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1974950, 197495, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Beaded Raptor Collar'),
(1974950, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1974950, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1974950, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1975020, 197502, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sutarn''s Ring'),
(1975020, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1975020, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1975020, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(2283, 197481, 'Recipe: Rat Cloth Belt'),
(14025, 197482, 'Recipe: Mystic''s Belt'),
(4699, 197483, 'Recipe: Seer''s Belt'),
(5967, 197484, 'Recipe: Girdle of Nobility'),
(4436, 197485, 'Recipe: Jewel-encrusted Sash'),
(1299, 197486, 'Recipe: Lesser Belt of the Spire'),
(2911, 197487, 'Recipe: Keller''s Girdle'),
(3229, 197488, 'Recipe: Tarantula Silk Sash'),
(4708, 197489, 'Recipe: Bright Belt'),
(4785, 197490, 'Recipe: Brimstone Belt'),
(6908, 197491, 'Recipe: Ghamoo-ra''s Bind'),
(14373, 197492, 'Recipe: Sanguine Belt'),
(4714, 197493, 'Recipe: Silver-thread Sash'),
(14406, 197494, 'Recipe: Resilient Cord'),
(4463, 197495, 'Recipe: Beaded Raptor Collar'),
(4720, 197496, 'Recipe: Nightsky Sash'),
(14414, 197497, 'Recipe: Stonecloth Belt'),
(7052, 197498, 'Recipe: Azure Silk Belt'),
(7055, 197499, 'Recipe: Crimson Silk Belt'),
(4328, 197500, 'Recipe: Spider Belt'),
(6418, 197501, 'Recipe: Aurora Sash'),
(13105, 197502, 'Recipe: Sutarn''s Ring'),
(7061, 197503, 'Recipe: Earthen Silk Belt'),
(14426, 197504, 'Recipe: Silksand Girdle');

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
(14113, 197505, 'Recipe: Aboriginal Sash of the Whale'),
(14113, 197506, 'Recipe: Aboriginal Sash of the Eagle'),
(14113, 197507, 'Recipe: Aboriginal Sash of the Owl'),
(6539, 197508, 'Recipe: Willow Belt of the Whale'),
(6539, 197509, 'Recipe: Willow Belt of the Eagle'),
(6539, 197510, 'Recipe: Willow Belt of the Owl'),
(14131, 197511, 'Recipe: Ritual Belt of the Whale'),
(14131, 197512, 'Recipe: Ritual Belt of the Eagle'),
(14131, 197513, 'Recipe: Ritual Belt of the Owl'),
(14173, 197514, 'Recipe: Buccaneer''s Cord of the Whale'),
(14173, 197515, 'Recipe: Buccaneer''s Cord of the Eagle'),
(14173, 197516, 'Recipe: Buccaneer''s Cord of the Owl'),
(14164, 197517, 'Recipe: Pagan Belt of the Whale'),
(14164, 197518, 'Recipe: Pagan Belt of the Eagle'),
(14164, 197519, 'Recipe: Pagan Belt of the Owl'),
(6570, 197520, 'Recipe: Shimmering Sash of the Wolf'),
(6570, 197521, 'Recipe: Shimmering Sash of the Whale'),
(6570, 197522, 'Recipe: Shimmering Sash of the Owl'),
(9766, 197523, 'Recipe: Greenweave Sash of the Whale'),
(9766, 197524, 'Recipe: Greenweave Sash of the Eagle'),
(9766, 197525, 'Recipe: Greenweave Sash of the Owl'),
(9799, 197526, 'Recipe: Ivycloth Sash of the Whale'),
(9799, 197527, 'Recipe: Ivycloth Sash of the Eagle'),
(9799, 197528, 'Recipe: Ivycloth Sash of the Owl'),
(14185, 197529, 'Recipe: Watcher''s Cinch of the Whale'),
(14185, 197530, 'Recipe: Watcher''s Cinch of the Eagle'),
(14185, 197531, 'Recipe: Watcher''s Cinch of the Owl'),
(14194, 197532, 'Recipe: Raincaller Cord of Intellect'),
(14194, 197533, 'Recipe: Raincaller Cord of the Whale'),
(14194, 197534, 'Recipe: Raincaller Cord of the Eagle'),
(6611, 197535, 'Recipe: Sage''s Sash of the Whale'),
(6611, 197536, 'Recipe: Sage''s Sash of the Eagle'),
(6611, 197537, 'Recipe: Sage''s Sash of the Owl'),
(10404, 197538, 'Recipe: Durable Belt of Intellect'),
(10404, 197539, 'Recipe: Durable Belt of the Whale'),
(10404, 197540, 'Recipe: Durable Belt of Healing'),
(7370, 197541, 'Recipe: Elder''s Sash of the Wolf'),
(7370, 197542, 'Recipe: Elder''s Sash of the Eagle'),
(7370, 197543, 'Recipe: Elder''s Sash of the Owl'),
(14205, 197544, 'Recipe: Thistlefur Belt of the Wolf'),
(14205, 197545, 'Recipe: Thistlefur Belt of the Whale'),
(14205, 197546, 'Recipe: Thistlefur Belt of the Eagle'),
(14209, 197547, 'Recipe: Vital Sash of the Whale'),
(14209, 197548, 'Recipe: Vital Sash of the Eagle'),
(14209, 197549, 'Recipe: Vital Sash of the Owl'),
(9853, 197550, 'Recipe: Conjurer''s Cinch of the Wolf'),
(9853, 197551, 'Recipe: Conjurer''s Cinch of the Whale'),
(9853, 197552, 'Recipe: Conjurer''s Cinch of the Owl'),
(7438, 197553, 'Recipe: Twilight Belt of the Whale'),
(7438, 197554, 'Recipe: Twilight Belt of the Eagle'),
(7438, 197555, 'Recipe: Twilight Belt of Healing'),
(14217, 197556, 'Recipe: Geomancer''s Cord of the Wolf'),
(14217, 197557, 'Recipe: Geomancer''s Cord of Intellect'),
(14217, 197558, 'Recipe: Geomancer''s Cord of the Owl'),
(14235, 197559, 'Recipe: Embersilk Cord of the Wolf'),
(14235, 197560, 'Recipe: Embersilk Cord of the Eagle'),
(14235, 197561, 'Recipe: Embersilk Cord of the Owl'),
(9875, 197562, 'Recipe: Sorcerer Sash of the Wolf'),
(9875, 197563, 'Recipe: Sorcerer Sash of the Eagle'),
(9875, 197564, 'Recipe: Sorcerer Sash of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14113, 6539, 14131, 14173, 14164, 6570, 9766, 9799, 14185, 14194, 6611, 10404, 7370, 14205, 14209, 9853, 7438, 14217, 14235, 9875) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
