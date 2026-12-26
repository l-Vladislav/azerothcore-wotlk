-- Книги эскизов Кожевника: кожа 36+, наплечники
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 14603 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value3` = 5 WHERE `entry` = 13115 AND `stat_type3` = 6 AND `stat_value3` = 6;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14660 AND `stat_type2` = 3 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8263 AND `stat_type2` = 6 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 15096 AND `stat_type2` = 6 AND `stat_value2` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1953780, 1953880, 1953940);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1953780, 195378, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sheepshear Mantle'),
(1953780, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1953780, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1953880, 195388, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Spaulders of the Unseen'),
(1953880, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1953880, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1953940, 195394, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Unnatural Leather Spaulders'),
(1953940, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1953940, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1953940, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(14603, 195375, 'Recipe: Warden''s Mantle'),
(8192, 195376, 'Recipe: Nightscape Shoulders'),
(4737, 195377, 'Recipe: Imperial Leather Spaulders'),
(13115, 195378, 'Recipe: Sheepshear Mantle'),
(14660, 195379, 'Recipe: Scorpashi Shoulder Pads'),
(8124, 195380, 'Recipe: Heraldic Spaulders'),
(14669, 195381, 'Recipe: Keeper''s Mantle'),
(8263, 195382, 'Recipe: Serpentskin Spaulders'),
(15061, 195383, 'Recipe: Living Shoulders'),
(15067, 195384, 'Recipe: Ironfeather Shoulders'),
(14678, 195385, 'Recipe: Pridelord Pauldrons'),
(8301, 195386, 'Recipe: Traveler''s Spaulders'),
(15058, 195387, 'Recipe: Stormshroud Shoulders'),
(13116, 195388, 'Recipe: Spaulders of the Unseen'),
(14688, 195389, 'Recipe: Indomitable Epaulets'),
(15055, 195390, 'Recipe: Volcanic Shoulders'),
(15096, 195391, 'Recipe: Runic Leather Shoulders'),
(19058, 195392, 'Recipe: Golden Mantle of the Dawn'),
(19689, 195393, 'Recipe: Blood Tiger Shoulders'),
(20633, 195394, 'Recipe: Unnatural Leather Spaulders');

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
(15158, 195395, 'Recipe: Nocturnal Shoulder Pads of the Wolf'),
(15158, 195396, 'Recipe: Nocturnal Shoulder Pads of Intellect'),
(15158, 195397, 'Recipe: Nocturnal Shoulder Pads of the Eagle'),
(9389, 195398, 'Recipe: Revelosh''s Spaulders of Agility'),
(9389, 195399, 'Recipe: Revelosh''s Spaulders of the Eagle'),
(9389, 195400, 'Recipe: Revelosh''s Spaulders of Stamina'),
(9894, 195401, 'Recipe: Huntsman''s Shoulders of the Boar'),
(9894, 195402, 'Recipe: Huntsman''s Shoulders of the Monkey'),
(9894, 195403, 'Recipe: Huntsman''s Shoulders of the Owl'),
(7482, 195404, 'Recipe: Ranger Shoulders of the Eagle'),
(7482, 195405, 'Recipe: Ranger Shoulders of Stamina'),
(7482, 195406, 'Recipe: Ranger Shoulders of the Owl'),
(15375, 195407, 'Recipe: Wolf Rider''s Shoulder Pads of Intellect'),
(15375, 195408, 'Recipe: Wolf Rider''s Shoulder Pads of the Bear'),
(15375, 195409, 'Recipe: Wolf Rider''s Shoulder Pads of Stamina'),
(8210, 195410, 'Recipe: Wild Leather Shoulders of the Whale'),
(8210, 195411, 'Recipe: Wild Leather Shoulders of Agility'),
(8210, 195412, 'Recipe: Wild Leather Shoulders of the Monkey'),
(15169, 195413, 'Recipe: Imposing Shoulders of the Boar'),
(15169, 195414, 'Recipe: Imposing Shoulders of the Whale'),
(15169, 195415, 'Recipe: Imposing Shoulders of the Eagle'),
(9923, 195416, 'Recipe: Tracker''s Shoulderpads of the Wolf'),
(9923, 195417, 'Recipe: Tracker''s Shoulderpads of the Bear'),
(9923, 195418, 'Recipe: Tracker''s Shoulderpads of the Owl'),
(7532, 195419, 'Recipe: Cabalist Spaulders of the Boar'),
(7532, 195420, 'Recipe: Cabalist Spaulders of the Whale'),
(7532, 195421, 'Recipe: Cabalist Spaulders of the Bear'),
(15386, 195422, 'Recipe: Rageclaw Shoulder Pads of the Wolf'),
(15386, 195423, 'Recipe: Rageclaw Shoulder Pads of the Monkey'),
(15386, 195424, 'Recipe: Rageclaw Shoulder Pads of the Eagle'),
(15177, 195425, 'Recipe: Potent Shoulders of the Bear'),
(15177, 195426, 'Recipe: Potent Shoulders of Stamina'),
(15177, 195427, 'Recipe: Potent Shoulders of the Owl'),
(9955, 195428, 'Recipe: Chieftain''s Shoulders of the Wolf'),
(9955, 195429, 'Recipe: Chieftain''s Shoulders of Intellect'),
(9955, 195430, 'Recipe: Chieftain''s Shoulders of Agility'),
(10075, 195431, 'Recipe: Righteous Spaulders of Intellect'),
(10075, 195432, 'Recipe: Righteous Spaulders of Agility'),
(10075, 195433, 'Recipe: Righteous Spaulders of Stamina'),
(15395, 195434, 'Recipe: Jadefire Epaulets of the Boar'),
(15395, 195435, 'Recipe: Jadefire Epaulets of the Bear'),
(15395, 195436, 'Recipe: Jadefire Epaulets of the Eagle'),
(15187, 195437, 'Recipe: Praetorian Pauldrons of the Wolf'),
(15187, 195438, 'Recipe: Praetorian Pauldrons of the Whale'),
(15187, 195439, 'Recipe: Praetorian Pauldrons of the Eagle'),
(10189, 195440, 'Recipe: Swashbuckler''s Shoulderpads of the Wolf'),
(10189, 195441, 'Recipe: Swashbuckler''s Shoulderpads of the Bear'),
(10189, 195442, 'Recipe: Swashbuckler''s Shoulderpads of the Falcon'),
(10113, 195443, 'Recipe: Wanderer''s Shoulders of the Whale'),
(10113, 195444, 'Recipe: Wanderer''s Shoulders of the Eagle'),
(10113, 195445, 'Recipe: Wanderer''s Shoulders of the Falcon'),
(15432, 195446, 'Recipe: Peerless Shoulders of Stamina'),
(15432, 195447, 'Recipe: Peerless Shoulders of Strength'),
(15432, 195448, 'Recipe: Peerless Shoulders of the Tiger'),
(15693, 195449, 'Recipe: Grand Shoulders of Agility'),
(15693, 195450, 'Recipe: Grand Shoulders of the Bear'),
(15693, 195451, 'Recipe: Grand Shoulders of the Tiger'),
(10228, 195452, 'Recipe: Nightshade Spaulders of the Boar'),
(10228, 195453, 'Recipe: Nightshade Spaulders of the Monkey'),
(10228, 195454, 'Recipe: Nightshade Spaulders of the Tiger'),
(10153, 195455, 'Recipe: Mighty Spaulders of the Monkey'),
(10153, 195456, 'Recipe: Mighty Spaulders of the Eagle'),
(10153, 195457, 'Recipe: Mighty Spaulders of Stamina'),
(10263, 195458, 'Recipe: Adventurer''s Shoulders of the Gorilla'),
(10263, 195459, 'Recipe: Adventurer''s Shoulders of the Bear'),
(10263, 195460, 'Recipe: Adventurer''s Shoulders of the Monkey'),
(15441, 195461, 'Recipe: Supreme Shoulders of the Gorilla'),
(15441, 195462, 'Recipe: Supreme Shoulders of the Monkey'),
(15441, 195463, 'Recipe: Supreme Shoulders of the Owl'),
(20689, 195464, 'Recipe: Abyssal Leather Shoulders of Restoration'),
(20689, 195465, 'Recipe: Abyssal Leather Shoulders of Sorcery'),
(20689, 195466, 'Recipe: Abyssal Leather Shoulders of Striking');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15158, 9389, 9894, 7482, 15375, 8210, 15169, 9923, 7532, 15386, 15177, 9955, 10075, 15395, 15187, 10189, 10113, 15432, 15693, 10228, 10153, 10263, 15441, 20689) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
