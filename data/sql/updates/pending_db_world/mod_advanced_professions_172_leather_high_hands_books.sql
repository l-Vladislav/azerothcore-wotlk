-- Книги эскизов Кожевника: кожа 36+, перчатки
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 14666 AND `stat_type1` = 5 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 8260 AND `stat_type1` = 4 AND `stat_value1` = 11;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1959280, 1959300, 1959340, 1959480);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1959280, 195928, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gloves of Holy Might'),
(1959280, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1959280, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1959280, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1959300, 195930, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Bonefingers'),
(1959300, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1959300, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1959300, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1959340, 195934, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Elven Spirit Claws'),
(1959340, 4304, 0, 33.3333, 0, 1, 1, 1, 1, 'Thick Leather'),
(1959340, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1959340, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1959480, 195948, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Doomhide Gauntlets'),
(1959480, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1959480, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1959480, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1959480, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(18238, 195926, 'Recipe: Shadowskin Gloves'),
(14606, 195927, 'Recipe: Warden''s Gloves'),
(867, 195928, 'Recipe: Gloves of Holy Might'),
(4063, 195929, 'Recipe: Imperial Leather Gloves'),
(10765, 195930, 'Recipe: Bonefingers'),
(8346, 195931, 'Recipe: Gauntlets of the Sea'),
(14657, 195932, 'Recipe: Scorpashi Gloves'),
(8121, 195933, 'Recipe: Heraldic Gloves'),
(2564, 195934, 'Recipe: Elven Spirit Claws'),
(14666, 195935, 'Recipe: Keeper''s Gloves'),
(8260, 195936, 'Recipe: Serpentskin Gloves'),
(15083, 195937, 'Recipe: Wicked Leather Gauntlets'),
(15074, 195938, 'Recipe: Chimeric Gloves'),
(15091, 195939, 'Recipe: Runic Leather Gauntlets'),
(14675, 195940, 'Recipe: Pridelord Gloves'),
(8298, 195941, 'Recipe: Traveler''s Gloves'),
(15063, 195942, 'Recipe: Devilsaur Gauntlets'),
(15070, 195943, 'Recipe: Frostsaber Gloves'),
(14685, 195944, 'Recipe: Indomitable Gauntlets'),
(21278, 195945, 'Recipe: Stormshroud Gloves'),
(19049, 195946, 'Recipe: Timbermaw Brawlers'),
(19686, 195947, 'Recipe: Primal Batskin Gloves'),
(18544, 195948, 'Recipe: Doomhide Gauntlets');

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
(9892, 195949, 'Recipe: Huntsman''s Gloves of the Wolf'),
(9892, 195950, 'Recipe: Huntsman''s Gloves of the Bear'),
(9892, 195951, 'Recipe: Huntsman''s Gloves of the Falcon'),
(7480, 195952, 'Recipe: Ranger Gloves of Spirit'),
(7480, 195953, 'Recipe: Ranger Gloves of the Bear'),
(7480, 195954, 'Recipe: Ranger Gloves of the Monkey'),
(15372, 195955, 'Recipe: Wolf Rider''s Gloves of the Gorilla'),
(15372, 195956, 'Recipe: Wolf Rider''s Gloves of the Eagle'),
(15372, 195957, 'Recipe: Wolf Rider''s Gloves of the Tiger'),
(9920, 195958, 'Recipe: Tracker''s Gloves of the Gorilla'),
(9920, 195959, 'Recipe: Tracker''s Gloves of the Monkey'),
(9920, 195960, 'Recipe: Tracker''s Gloves of the Owl'),
(15166, 195961, 'Recipe: Imposing Gloves of the Whale'),
(15166, 195962, 'Recipe: Imposing Gloves of the Monkey'),
(15166, 195963, 'Recipe: Imposing Gloves of the Tiger'),
(7530, 195964, 'Recipe: Cabalist Gloves of the Boar'),
(7530, 195965, 'Recipe: Cabalist Gloves of the Wolf'),
(7530, 195966, 'Recipe: Cabalist Gloves of the Falcon'),
(15383, 195967, 'Recipe: Rageclaw Gloves of the Bear'),
(15383, 195968, 'Recipe: Rageclaw Gloves of the Monkey'),
(15383, 195969, 'Recipe: Rageclaw Gloves of the Owl'),
(9952, 195970, 'Recipe: Chieftain''s Gloves of the Gorilla'),
(9952, 195971, 'Recipe: Chieftain''s Gloves of the Whale'),
(9952, 195972, 'Recipe: Chieftain''s Gloves of the Eagle'),
(15174, 195973, 'Recipe: Potent Gloves of Spirit'),
(15174, 195974, 'Recipe: Potent Gloves of the Eagle'),
(15174, 195975, 'Recipe: Potent Gloves of the Owl'),
(10072, 195976, 'Recipe: Righteous Gloves of the Gorilla'),
(10072, 195977, 'Recipe: Righteous Gloves of Spirit'),
(10072, 195978, 'Recipe: Righteous Gloves of the Whale'),
(15393, 195979, 'Recipe: Jadefire Gloves of the Whale'),
(15393, 195980, 'Recipe: Jadefire Gloves of the Monkey'),
(15393, 195981, 'Recipe: Jadefire Gloves of the Falcon'),
(10186, 195982, 'Recipe: Swashbuckler''s Gloves of the Gorilla'),
(10186, 195983, 'Recipe: Swashbuckler''s Gloves of the Bear'),
(10186, 195984, 'Recipe: Swashbuckler''s Gloves of the Falcon'),
(15184, 195985, 'Recipe: Praetorian Gloves of Spirit'),
(15184, 195986, 'Recipe: Praetorian Gloves of the Bear'),
(15184, 195987, 'Recipe: Praetorian Gloves of the Tiger'),
(10110, 195988, 'Recipe: Wanderer''s Gloves of the Boar'),
(10110, 195989, 'Recipe: Wanderer''s Gloves of the Whale'),
(10110, 195990, 'Recipe: Wanderer''s Gloves of the Bear'),
(15429, 195991, 'Recipe: Peerless Gloves of the Boar'),
(15429, 195992, 'Recipe: Peerless Gloves of the Bear'),
(15429, 195993, 'Recipe: Peerless Gloves of the Owl'),
(10225, 195994, 'Recipe: Nightshade Gloves of the Wolf'),
(10225, 195995, 'Recipe: Nightshade Gloves of the Monkey'),
(10225, 195996, 'Recipe: Nightshade Gloves of the Tiger'),
(15192, 195997, 'Recipe: Grand Gauntlets of the Wolf'),
(15192, 195998, 'Recipe: Grand Gauntlets of the Owl'),
(15192, 195999, 'Recipe: Grand Gauntlets of the Falcon'),
(20661, 196000, 'Recipe: Abyssal Leather Gloves of Restoration'),
(20661, 196001, 'Recipe: Abyssal Leather Gloves of Sorcery'),
(20661, 196002, 'Recipe: Abyssal Leather Gloves of Striking'),
(10149, 196003, 'Recipe: Mighty Gauntlets of the Gorilla'),
(10149, 196004, 'Recipe: Mighty Gauntlets of the Monkey'),
(10149, 196005, 'Recipe: Mighty Gauntlets of the Owl'),
(10260, 196006, 'Recipe: Adventurer''s Gloves of the Wolf'),
(10260, 196007, 'Recipe: Adventurer''s Gloves of the Bear'),
(10260, 196008, 'Recipe: Adventurer''s Gloves of the Tiger'),
(15438, 196009, 'Recipe: Supreme Gloves of the Monkey'),
(15438, 196010, 'Recipe: Supreme Gloves of the Eagle'),
(15438, 196011, 'Recipe: Supreme Gloves of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9892, 7480, 15372, 9920, 15166, 7530, 15383, 9952, 15174, 10072, 15393, 10186, 15184, 10110, 15429, 10225, 15192, 20661, 10149, 10260, 15438) AND `Reference` = 0;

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
