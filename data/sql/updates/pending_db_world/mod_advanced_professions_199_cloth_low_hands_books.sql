-- Книги эскизов Портного: ткань 1-35, перчатки
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value3` = 2 WHERE `entry` = 3308 AND `stat_type3` = 4 AND `stat_value3` = 1;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 14403 AND `stat_type2` = 3 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value2` = 11 WHERE `entry` = 9395 AND `stat_type2` = 6 AND `stat_value2` = 12;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1978150, 1978170, 1978180, 1978190, 1978310);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1978150, 197815, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Magefist Gloves'),
(1978150, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1978150, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1978170, 197817, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gold-flecked Gloves'),
(1978170, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1978170, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1978180, 197818, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Raven''s Claws'),
(1978180, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1978180, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1978190, 197819, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Serpent Gloves'),
(1978190, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1978190, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1978190, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1978310, 197831, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gloves of Old'),
(1978310, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1978310, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1978310, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3308, 197809, 'Recipe: Barbaric Cloth Gloves'),
(4767, 197810, 'Recipe: Coppercloth Gloves'),
(4768, 197811, 'Recipe: Adept''s Gloves'),
(4310, 197812, 'Recipe: Heavy Woolen Gloves'),
(2984, 197813, 'Recipe: Seer''s Gloves'),
(14367, 197814, 'Recipe: Mystic''s Gloves'),
(12977, 197815, 'Recipe: Magefist Gloves'),
(892, 197816, 'Recipe: Gnoll Casting Gloves'),
(5195, 197817, 'Recipe: Gold-flecked Gloves'),
(6628, 197818, 'Recipe: Raven''s Claws'),
(5970, 197819, 'Recipe: Serpent Gloves'),
(3066, 197820, 'Recipe: Bright Gloves'),
(3074, 197821, 'Recipe: Smoldering Gloves'),
(4331, 197822, 'Recipe: Phoenix Gloves'),
(4318, 197823, 'Recipe: Gloves of Meditation'),
(14377, 197824, 'Recipe: Sanguine Handwraps'),
(6393, 197825, 'Recipe: Silver-thread Gloves'),
(4319, 197826, 'Recipe: Azure Silk Gloves'),
(7047, 197827, 'Recipe: Hands of Darkness'),
(7049, 197828, 'Recipe: Truefaith Gloves'),
(14403, 197829, 'Recipe: Resilient Handgrips'),
(4040, 197830, 'Recipe: Nightsky Gloves'),
(9395, 197831, 'Recipe: Gloves of Old'),
(14411, 197832, 'Recipe: Stonecloth Gloves'),
(4042, 197833, 'Recipe: Aurora Gloves');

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
(6541, 197834, 'Recipe: Willow Gloves of the Whale'),
(6541, 197835, 'Recipe: Willow Gloves of the Eagle'),
(6541, 197836, 'Recipe: Willow Gloves of the Owl'),
(14117, 197837, 'Recipe: Aboriginal Gloves of the Whale'),
(14117, 197838, 'Recipe: Aboriginal Gloves of the Eagle'),
(14117, 197839, 'Recipe: Aboriginal Gloves of the Owl'),
(14124, 197840, 'Recipe: Ritual Gloves of the Whale'),
(14124, 197841, 'Recipe: Ritual Gloves of the Eagle'),
(14124, 197842, 'Recipe: Ritual Gloves of the Owl'),
(14168, 197843, 'Recipe: Buccaneer''s Gloves of the Whale'),
(14168, 197844, 'Recipe: Buccaneer''s Gloves of the Eagle'),
(14168, 197845, 'Recipe: Buccaneer''s Gloves of the Owl'),
(6565, 197846, 'Recipe: Shimmering Gloves of the Whale'),
(6565, 197847, 'Recipe: Shimmering Gloves of the Eagle'),
(6565, 197848, 'Recipe: Shimmering Gloves of the Falcon'),
(14162, 197849, 'Recipe: Pagan Mitts of Spirit'),
(14162, 197850, 'Recipe: Pagan Mitts of the Eagle'),
(14162, 197851, 'Recipe: Pagan Mitts of the Owl'),
(9771, 197852, 'Recipe: Greenweave Gloves of the Whale'),
(9771, 197853, 'Recipe: Greenweave Gloves of the Eagle'),
(9771, 197854, 'Recipe: Greenweave Gloves of the Owl'),
(9795, 197855, 'Recipe: Ivycloth Gloves of the Eagle'),
(9795, 197856, 'Recipe: Ivycloth Gloves of the Owl'),
(9795, 197857, 'Recipe: Ivycloth Gloves of the Falcon'),
(14181, 197858, 'Recipe: Watcher''s Handwraps of Spirit'),
(14181, 197859, 'Recipe: Watcher''s Handwraps of the Whale'),
(14181, 197860, 'Recipe: Watcher''s Handwraps of the Eagle'),
(6615, 197861, 'Recipe: Sage''s Gloves of the Whale'),
(6615, 197862, 'Recipe: Sage''s Gloves of the Eagle'),
(6615, 197863, 'Recipe: Sage''s Gloves of the Owl'),
(14191, 197864, 'Recipe: Raincaller Mitts of Spirit'),
(14191, 197865, 'Recipe: Raincaller Mitts of the Eagle'),
(14191, 197866, 'Recipe: Raincaller Mitts of Fiery Wrath'),
(9823, 197867, 'Recipe: Durable Gloves of the Whale'),
(9823, 197868, 'Recipe: Durable Gloves of the Eagle'),
(9823, 197869, 'Recipe: Durable Gloves of the Owl'),
(7366, 197870, 'Recipe: Elder''s Gloves of the Whale'),
(7366, 197871, 'Recipe: Elder''s Gloves of the Eagle'),
(7366, 197872, 'Recipe: Elder''s Gloves of the Owl'),
(14199, 197873, 'Recipe: Thistlefur Gloves of Spirit'),
(14199, 197874, 'Recipe: Thistlefur Gloves of the Whale'),
(14199, 197875, 'Recipe: Thistlefur Gloves of the Falcon'),
(14211, 197876, 'Recipe: Vital Handwraps of the Whale'),
(14211, 197877, 'Recipe: Vital Handwraps of the Eagle'),
(14211, 197878, 'Recipe: Vital Handwraps of the Falcon'),
(9848, 197879, 'Recipe: Conjurer''s Gloves of Spirit'),
(9848, 197880, 'Recipe: Conjurer''s Gloves of the Eagle'),
(9848, 197881, 'Recipe: Conjurer''s Gloves of the Owl'),
(7433, 197882, 'Recipe: Twilight Gloves of Spirit'),
(7433, 197883, 'Recipe: Twilight Gloves of the Whale'),
(7433, 197884, 'Recipe: Twilight Gloves of the Owl'),
(14222, 197885, 'Recipe: Geomancer''s Gloves of the Whale'),
(14222, 197886, 'Recipe: Geomancer''s Gloves of the Eagle'),
(14222, 197887, 'Recipe: Geomancer''s Gloves of the Falcon'),
(14231, 197888, 'Recipe: Embersilk Mitts of Spirit'),
(14231, 197889, 'Recipe: Embersilk Mitts of the Eagle'),
(14231, 197890, 'Recipe: Embersilk Mitts of Fiery Wrath');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (6541, 14117, 14124, 14168, 6565, 14162, 9771, 9795, 14181, 6615, 14191, 9823, 7366, 14199, 14211, 9848, 7433, 14222, 14231) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
