-- Книги эскизов Кожевника: кожа 36+, нагрудник
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 8175 AND `stat_type2` = 7 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 8200 AND `stat_type2` = 6 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 6430 AND `stat_type1` = 5 AND `stat_value1` = 7;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 14655 AND `stat_type1` = 3 AND `stat_value1` = 17;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 14655 AND `stat_type2` = 7 AND `stat_value2` = 8;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1954760, 1954870, 1954920, 1954930);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1954760, 195476, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Cow King''s Hide'),
(1954760, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1954760, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1954870, 195487, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Hyena Hide Jerkin'),
(1954870, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1954870, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1954920, 195492, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Tunic of Undead Slaying'),
(1954920, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1954920, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1954920, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1954930, 195493, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Indomitable Vest'),
(1954930, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1954930, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(14592, 195467, 'Recipe: Hawkeye''s Tunic'),
(4058, 195468, 'Recipe: Glyphed Breastplate'),
(8175, 195469, 'Recipe: Nightscape Tunic'),
(8200, 195470, 'Recipe: Big Voodoo Robe'),
(14601, 195471, 'Recipe: Warden''s Wraps'),
(6430, 195472, 'Recipe: Imperial Leather Breastplate'),
(14655, 195473, 'Recipe: Scorpashi Breastplate'),
(8349, 195474, 'Recipe: Feathered Breastplate'),
(8119, 195475, 'Recipe: Heraldic Breastplate'),
(13009, 195476, 'Recipe: Cow King''s Hide'),
(14664, 195477, 'Recipe: Keeper''s Armor'),
(10781, 195478, 'Recipe: Hakkari Breastplate'),
(15064, 195479, 'Recipe: Warbear Harness'),
(8258, 195480, 'Recipe: Serpentskin Armor'),
(15053, 195481, 'Recipe: Volcanic Breastplate'),
(15056, 195482, 'Recipe: Stormshroud Armor'),
(15066, 195483, 'Recipe: Ironfeather Breastplate'),
(15075, 195484, 'Recipe: Chimeric Vest'),
(14670, 195485, 'Recipe: Pridelord Armor'),
(15059, 195486, 'Recipe: Living Breastplate'),
(18478, 195487, 'Recipe: Hyena Hide Jerkin'),
(8296, 195488, 'Recipe: Traveler''s Jerkin'),
(15085, 195489, 'Recipe: Wicked Leather Armor'),
(15068, 195490, 'Recipe: Frostsaber Tunic'),
(15090, 195491, 'Recipe: Runic Leather Armor'),
(23089, 195492, 'Recipe: Tunic of Undead Slaying'),
(14680, 195493, 'Recipe: Indomitable Vest'),
(19685, 195494, 'Recipe: Primal Batskin Jerkin'),
(19688, 195495, 'Recipe: Blood Tiger Breastplate');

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
(7439, 195496, 'Recipe: Sentinel Breastplate of the Whale'),
(7439, 195497, 'Recipe: Sentinel Breastplate of the Eagle'),
(7439, 195498, 'Recipe: Sentinel Breastplate of the Owl'),
(15359, 195499, 'Recipe: Trickster''s Vest of Agility'),
(15359, 195500, 'Recipe: Trickster''s Vest of the Bear'),
(15359, 195501, 'Recipe: Trickster''s Vest of the Owl'),
(15159, 195502, 'Recipe: Nocturnal Tunic of Intellect'),
(15159, 195503, 'Recipe: Nocturnal Tunic of the Bear'),
(15159, 195504, 'Recipe: Nocturnal Tunic of Stamina'),
(9887, 195505, 'Recipe: Huntsman''s Armor of the Bear'),
(9887, 195506, 'Recipe: Huntsman''s Armor of the Eagle'),
(9887, 195507, 'Recipe: Huntsman''s Armor of Stamina'),
(7477, 195508, 'Recipe: Ranger Tunic of Intellect'),
(7477, 195509, 'Recipe: Ranger Tunic of the Whale'),
(7477, 195510, 'Recipe: Ranger Tunic of Stamina'),
(8211, 195511, 'Recipe: Wild Leather Vest of Spirit'),
(8211, 195512, 'Recipe: Wild Leather Vest of the Whale'),
(8211, 195513, 'Recipe: Wild Leather Vest of Agility'),
(15376, 195514, 'Recipe: Wolf Rider''s Padded Armor of Spirit'),
(15376, 195515, 'Recipe: Wolf Rider''s Padded Armor of the Eagle'),
(15376, 195516, 'Recipe: Wolf Rider''s Padded Armor of the Owl'),
(15164, 195517, 'Recipe: Imposing Vest of Intellect'),
(15164, 195518, 'Recipe: Imposing Vest of the Whale'),
(15164, 195519, 'Recipe: Imposing Vest of the Eagle'),
(9924, 195520, 'Recipe: Tracker''s Tunic of the Bear'),
(9924, 195521, 'Recipe: Tracker''s Tunic of the Monkey'),
(9924, 195522, 'Recipe: Tracker''s Tunic of the Owl'),
(7527, 195523, 'Recipe: Cabalist Chestpiece of Agility'),
(7527, 195524, 'Recipe: Cabalist Chestpiece of the Bear'),
(7527, 195525, 'Recipe: Cabalist Chestpiece of Stamina'),
(15381, 195526, 'Recipe: Rageclaw Chestguard of Restoration'),
(15381, 195527, 'Recipe: Rageclaw Chestguard of Spirit'),
(15381, 195528, 'Recipe: Rageclaw Chestguard of Intellect'),
(15170, 195529, 'Recipe: Potent Armor of Agility'),
(15170, 195530, 'Recipe: Potent Armor of the Bear'),
(15170, 195531, 'Recipe: Potent Armor of the Monkey'),
(9950, 195532, 'Recipe: Chieftain''s Breastplate of Intellect'),
(9950, 195533, 'Recipe: Chieftain''s Breastplate of the Bear'),
(9950, 195534, 'Recipe: Chieftain''s Breastplate of the Monkey'),
(10070, 195535, 'Recipe: Righteous Armor of the Whale'),
(10070, 195536, 'Recipe: Righteous Armor of Agility'),
(10070, 195537, 'Recipe: Righteous Armor of the Owl'),
(15390, 195538, 'Recipe: Jadefire Chestguard of the Whale'),
(15390, 195539, 'Recipe: Jadefire Chestguard of the Bear'),
(15390, 195540, 'Recipe: Jadefire Chestguard of the Eagle'),
(15179, 195541, 'Recipe: Praetorian Padded Armor of Spirit'),
(15179, 195542, 'Recipe: Praetorian Padded Armor of the Bear'),
(15179, 195543, 'Recipe: Praetorian Padded Armor of the Eagle'),
(10182, 195544, 'Recipe: Swashbuckler''s Breastplate of the Wolf'),
(10182, 195545, 'Recipe: Swashbuckler''s Breastplate of the Gorilla'),
(10182, 195546, 'Recipe: Swashbuckler''s Breastplate of the Tiger'),
(10105, 195547, 'Recipe: Wanderer''s Armor of the Boar'),
(10105, 195548, 'Recipe: Wanderer''s Armor of the Wolf'),
(10105, 195549, 'Recipe: Wanderer''s Armor of the Gorilla'),
(15433, 195550, 'Recipe: Peerless Armor of the Boar'),
(15433, 195551, 'Recipe: Peerless Armor of the Eagle'),
(15433, 195552, 'Recipe: Peerless Armor of Strength'),
(15195, 195553, 'Recipe: Grand Breastplate of the Boar'),
(15195, 195554, 'Recipe: Grand Breastplate of the Bear'),
(15195, 195555, 'Recipe: Grand Breastplate of the Monkey'),
(10220, 195556, 'Recipe: Nightshade Tunic of the Boar'),
(10220, 195557, 'Recipe: Nightshade Tunic of the Whale'),
(10220, 195558, 'Recipe: Nightshade Tunic of the Owl'),
(10151, 195559, 'Recipe: Mighty Tunic of the Eagle'),
(10151, 195560, 'Recipe: Mighty Tunic of Stamina'),
(10151, 195561, 'Recipe: Mighty Tunic of the Owl'),
(10264, 195562, 'Recipe: Adventurer''s Tunic of the Whale'),
(10264, 195563, 'Recipe: Adventurer''s Tunic of Agility'),
(10264, 195564, 'Recipe: Adventurer''s Tunic of the Monkey'),
(15442, 195565, 'Recipe: Supreme Breastplate of Spirit'),
(15442, 195566, 'Recipe: Supreme Breastplate of Intellect'),
(15442, 195567, 'Recipe: Supreme Breastplate of the Bear');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7439, 15359, 15159, 9887, 7477, 8211, 15376, 15164, 9924, 7527, 15381, 15170, 9950, 10070, 15390, 15179, 10182, 10105, 15433, 15195, 10220, 10151, 10264, 15442) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
