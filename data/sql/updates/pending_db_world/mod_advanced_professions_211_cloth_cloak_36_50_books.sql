-- Книги эскизов Портного: плащи 36-50
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 14430 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 14656 AND `stat_type2` = 3 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 14781 AND `stat_type1` = 4 AND `stat_value1` = 4;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 8120 AND `stat_type2` = 3 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8109 AND `stat_type2` = 6 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value2` = 7 WHERE `entry` = 11311 AND `stat_type2` = 7 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value1` = 1 WHERE `entry` = 11311 AND `stat_type1` = 6 AND `stat_value1` = 3;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 8127 AND `stat_type1` = 7 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 14665 AND `stat_type1` = 5 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 14791 AND `stat_type2` = 4 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8248 AND `stat_type2` = 5 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8259 AND `stat_type2` = 3 AND `stat_value2` = 11;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1990530, 1990580);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1990530, 199053, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Emberscale Cape'),
(1990530, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1990530, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1990580, 199058, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Blackflame Cape'),
(1990580, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1990580, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1990580, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4327, 199043, 'Recipe: Icy Cloak'),
(4735, 199044, 'Recipe: Mistscape Cloak'),
(6432, 199045, 'Recipe: Imperial Cloak'),
(14430, 199046, 'Recipe: Windchaser Cloak'),
(14656, 199047, 'Recipe: Scorpashi Cape'),
(14781, 199048, 'Recipe: Khan''s Cloak'),
(6424, 199049, 'Recipe: Blackforge Cape'),
(8120, 199050, 'Recipe: Heraldic Cloak'),
(10518, 199051, 'Recipe: Parachute Cloak'),
(8109, 199052, 'Recipe: Hibernal Cloak'),
(11311, 199053, 'Recipe: Emberscale Cape'),
(14440, 199054, 'Recipe: Venomshroud Cape'),
(8127, 199055, 'Recipe: Myrmidon''s Cape'),
(14665, 199056, 'Recipe: Keeper''s Cloak'),
(14791, 199057, 'Recipe: Protector Cape'),
(13109, 199058, 'Recipe: Blackflame Cape'),
(8248, 199059, 'Recipe: Imperial Red Cloak'),
(8259, 199060, 'Recipe: Serpentskin Cloak');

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
(7483, 199061, 'Recipe: Ranger Cloak of Spirit'),
(7483, 199062, 'Recipe: Ranger Cloak of Intellect'),
(7483, 199063, 'Recipe: Ranger Cloak of Healing'),
(14251, 199064, 'Recipe: Lunar Cloak of Spirit'),
(14251, 199065, 'Recipe: Lunar Cloak of the Whale'),
(14251, 199066, 'Recipe: Lunar Cloak of the Eagle'),
(15603, 199067, 'Recipe: Ancient Cloak of the Wolf'),
(15603, 199068, 'Recipe: Ancient Cloak of Intellect'),
(15603, 199069, 'Recipe: Ancient Cloak of the Falcon'),
(15165, 199070, 'Recipe: Imposing Cape of Spirit'),
(15165, 199071, 'Recipe: Imposing Cape of the Whale'),
(15165, 199072, 'Recipe: Imposing Cape of the Eagle'),
(9908, 199073, 'Recipe: Royal Cape of the Whale'),
(9908, 199074, 'Recipe: Royal Cape of the Eagle'),
(9908, 199075, 'Recipe: Royal Cape of the Owl'),
(9919, 199076, 'Recipe: Tracker''s Cloak of Intellect'),
(9919, 199077, 'Recipe: Tracker''s Cloak of Stamina'),
(9919, 199078, 'Recipe: Tracker''s Cloak of the Owl'),
(15611, 199079, 'Recipe: Bonelink Cape of the Wolf'),
(15611, 199080, 'Recipe: Bonelink Cape of Spirit'),
(15611, 199081, 'Recipe: Bonelink Cape of the Falcon'),
(7524, 199082, 'Recipe: Gossamer Cape of Intellect'),
(7524, 199083, 'Recipe: Gossamer Cape of the Whale'),
(7524, 199084, 'Recipe: Gossamer Cape of the Eagle'),
(7544, 199085, 'Recipe: Champion''s Cape of the Wolf'),
(7544, 199086, 'Recipe: Champion''s Cape of the Eagle'),
(7544, 199087, 'Recipe: Champion''s Cape of the Falcon'),
(7474, 199088, 'Recipe: Regal Cloak of Intellect'),
(7474, 199089, 'Recipe: Regal Cloak of the Whale'),
(7474, 199090, 'Recipe: Regal Cloak of the Eagle'),
(9929, 199091, 'Recipe: Brigade Cloak of the Wolf'),
(9929, 199092, 'Recipe: Brigade Cloak of Spirit'),
(9929, 199093, 'Recipe: Brigade Cloak of the Falcon'),
(15371, 199094, 'Recipe: Wolf Rider''s Cloak of Spirit'),
(15371, 199095, 'Recipe: Wolf Rider''s Cloak of Intellect'),
(15371, 199096, 'Recipe: Wolf Rider''s Cloak of the Whale'),
(14261, 199097, 'Recipe: Bloodwoven Cloak of the Whale'),
(14261, 199098, 'Recipe: Bloodwoven Cloak of the Eagle'),
(14261, 199099, 'Recipe: Bloodwoven Cloak of Stamina'),
(7533, 199100, 'Recipe: Cabalist Cloak of Intellect'),
(7533, 199101, 'Recipe: Cabalist Cloak of the Eagle'),
(7533, 199102, 'Recipe: Cabalist Cloak of the Owl'),
(9959, 199103, 'Recipe: Warmonger''s Cloak of the Wolf'),
(9959, 199104, 'Recipe: Warmonger''s Cloak of Spirit'),
(9959, 199105, 'Recipe: Warmonger''s Cloak of the Falcon'),
(14270, 199106, 'Recipe: Gaea''s Cloak of Spirit'),
(14270, 199107, 'Recipe: Gaea''s Cloak of Intellect'),
(14270, 199108, 'Recipe: Gaea''s Cloak of the Whale'),
(15382, 199109, 'Recipe: Rageclaw Cloak of Spirit'),
(15382, 199110, 'Recipe: Rageclaw Cloak of the Whale'),
(15382, 199111, 'Recipe: Rageclaw Cloak of the Owl'),
(15624, 199112, 'Recipe: Gryphon Cloak of the Wolf'),
(15624, 199113, 'Recipe: Gryphon Cloak of the Owl'),
(15624, 199114, 'Recipe: Gryphon Cloak of the Falcon'),
(15173, 199115, 'Recipe: Potent Cape of Spirit'),
(15173, 199116, 'Recipe: Potent Cape of the Bear'),
(15173, 199117, 'Recipe: Potent Cape of the Eagle'),
(15632, 199118, 'Recipe: Formidable Cape of the Wolf'),
(15632, 199119, 'Recipe: Formidable Cape of the Whale'),
(15632, 199120, 'Recipe: Formidable Cape of the Falcon'),
(9951, 199121, 'Recipe: Chieftain''s Cloak of the Whale'),
(9951, 199122, 'Recipe: Chieftain''s Cloak of the Monkey'),
(9951, 199123, 'Recipe: Chieftain''s Cloak of Healing'),
(9938, 199124, 'Recipe: Abjurer''s Cloak of Intellect'),
(9938, 199125, 'Recipe: Abjurer''s Cloak of the Eagle'),
(9938, 199126, 'Recipe: Abjurer''s Cloak of the Owl'),
(10079, 199127, 'Recipe: Lord''s Cape of the Wolf'),
(10079, 199128, 'Recipe: Lord''s Cape of the Owl'),
(10079, 199129, 'Recipe: Lord''s Cape of the Falcon'),
(14280, 199130, 'Recipe: Opulent Cape of Spirit'),
(14280, 199131, 'Recipe: Opulent Cape of Intellect'),
(14280, 199132, 'Recipe: Opulent Cape of the Owl'),
(10060, 199133, 'Recipe: Duskwoven Cape of Spirit'),
(10060, 199134, 'Recipe: Duskwoven Cape of Intellect'),
(10060, 199135, 'Recipe: Duskwoven Cape of the Eagle'),
(10071, 199136, 'Recipe: Righteous Cloak of Arcane Wrath'),
(10071, 199137, 'Recipe: Righteous Cloak of Stamina'),
(10071, 199138, 'Recipe: Righteous Cloak of Healing'),
(14292, 199139, 'Recipe: Arachnidian Cape of Spirit'),
(14292, 199140, 'Recipe: Arachnidian Cape of the Whale'),
(14292, 199141, 'Recipe: Arachnidian Cape of the Eagle'),
(15392, 199142, 'Recipe: Jadefire Cloak of the Whale'),
(15392, 199143, 'Recipe: Jadefire Cloak of Agility'),
(15392, 199144, 'Recipe: Jadefire Cloak of the Bear'),
(15643, 199145, 'Recipe: Ironhide Cloak of the Wolf'),
(15643, 199146, 'Recipe: Ironhide Cloak of the Monkey'),
(15643, 199147, 'Recipe: Ironhide Cloak of the Falcon'),
(10194, 199148, 'Recipe: Crusader''s Cloak of the Wolf'),
(10194, 199149, 'Recipe: Crusader''s Cloak of Intellect'),
(10194, 199150, 'Recipe: Crusader''s Cloak of the Falcon'),
(15183, 199151, 'Recipe: Praetorian Cloak of Spirit'),
(15183, 199152, 'Recipe: Praetorian Cloak of Agility'),
(15183, 199153, 'Recipe: Praetorian Cloak of the Monkey');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7483, 14251, 15603, 15165, 9908, 9919, 15611, 7524, 7544, 7474, 9929, 15371, 14261, 7533, 9959, 14270, 15382, 15624, 15173, 15632, 9951, 9938, 10079, 14280, 10060, 10071, 14292, 15392, 15643, 10194, 15183) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
