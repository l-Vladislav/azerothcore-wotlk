-- Книги эскизов лат Бронника: перчатки
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14826 AND `stat_type2` = 7 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 8139 AND `stat_type2` = 3 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 14833 AND `stat_type1` = 4 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14846 AND `stat_type2` = 7 AND `stat_value2` = 7;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1938600, 1938660, 1938670, 1938740);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1938600, 193860, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Plated Fist of Hakoo'),
(1938600, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1938600, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1938600, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1938600, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1938660, 193866, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Stonegrip Gauntlets'),
(1938660, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1938660, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1938670, 193867, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Banshee''s Touch'),
(1938670, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1938670, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1938740, 193874, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gauntlets of the Shining Light'),
(1938740, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1938740, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1938740, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1938740, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8158, 193853, 'Recipe: Jouster''s Gauntlets'),
(7919, 193854, 'Recipe: Heavy Mithril Gauntlet'),
(14826, 193855, 'Recipe: Symbolic Gauntlets'),
(7927, 193856, 'Recipe: Ornate Mithril Gloves'),
(8139, 193857, 'Recipe: Chromite Gauntlets'),
(14833, 193858, 'Recipe: Tyrant''s Gauntlets'),
(7938, 193859, 'Recipe: Truesilver Gauntlets'),
(13071, 193860, 'Recipe: Plated Fist of Hakoo'),
(8276, 193861, 'Recipe: Valorous Gauntlets'),
(14846, 193862, 'Recipe: Sunscale Gauntlets'),
(8314, 193863, 'Recipe: Alabaster Plate Gauntlets'),
(14855, 193864, 'Recipe: Vanguard Gauntlets'),
(10369, 193865, 'Recipe: Imbued Plate Gauntlets'),
(13072, 193866, 'Recipe: Stonegrip Gauntlets'),
(13539, 193867, 'Recipe: Banshee''s Touch'),
(14863, 193868, 'Recipe: Warleader''s Gauntlets'),
(12639, 193869, 'Recipe: Stronghold Gauntlets'),
(20549, 193870, 'Recipe: Darkrune Gauntlets'),
(19057, 193871, 'Recipe: Gloves of the Dawn'),
(19164, 193872, 'Recipe: Dark Iron Gauntlets'),
(22763, 193873, 'Recipe: Ironvine Gloves'),
(20630, 193874, 'Recipe: Gauntlets of the Shining Light');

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
(14897, 193875, 'Recipe: Saltstone Gauntlets of the Boar'),
(14897, 193876, 'Recipe: Saltstone Gauntlets of the Monkey'),
(14897, 193877, 'Recipe: Saltstone Gauntlets of the Whale'),
(9287, 193878, 'Recipe: Field Plate Gauntlets of the Tiger'),
(9287, 193879, 'Recipe: Field Plate Gauntlets of the Boar'),
(9287, 193880, 'Recipe: Field Plate Gauntlets of Strength'),
(14942, 193881, 'Recipe: Warbringer''s Gauntlets of the Eagle'),
(14942, 193882, 'Recipe: Warbringer''s Gauntlets of the Bear'),
(14942, 193883, 'Recipe: Warbringer''s Gauntlets of the Monkey'),
(9967, 193884, 'Recipe: Embossed Plate Gauntlets of the Gorilla'),
(9967, 193885, 'Recipe: Embossed Plate Gauntlets of the Eagle'),
(9967, 193886, 'Recipe: Embossed Plate Gauntlets of the Whale'),
(14905, 193887, 'Recipe: Brutish Gauntlets of the Whale'),
(14905, 193888, 'Recipe: Brutish Gauntlets of the Gorilla'),
(14905, 193889, 'Recipe: Brutish Gauntlets of the Monkey'),
(10087, 193890, 'Recipe: Gothic Plate Gauntlets of the Monkey'),
(10087, 193891, 'Recipe: Gothic Plate Gauntlets of the Eagle'),
(10087, 193892, 'Recipe: Gothic Plate Gauntlets of the Boar'),
(14949, 193893, 'Recipe: Bloodforged Gauntlets of the Gorilla'),
(14949, 193894, 'Recipe: Bloodforged Gauntlets of the Whale'),
(14949, 193895, 'Recipe: Bloodforged Gauntlets of the Monkey'),
(14917, 193896, 'Recipe: Jade Gauntlets of the Boar'),
(14917, 193897, 'Recipe: Jade Gauntlets of the Whale'),
(14917, 193898, 'Recipe: Jade Gauntlets of the Gorilla'),
(10205, 193899, 'Recipe: Overlord''s Gauntlets of the Boar'),
(10205, 193900, 'Recipe: Overlord''s Gauntlets of the Whale'),
(10205, 193901, 'Recipe: Overlord''s Gauntlets of the Tiger'),
(10129, 193902, 'Recipe: Revenant Gauntlets of the Bear'),
(10129, 193903, 'Recipe: Revenant Gauntlets of the Tiger'),
(10129, 193904, 'Recipe: Revenant Gauntlets of the Gorilla'),
(10242, 193905, 'Recipe: Heavy Lamellar Gauntlets of the Bear'),
(10242, 193906, 'Recipe: Heavy Lamellar Gauntlets of the Monkey'),
(10242, 193907, 'Recipe: Heavy Lamellar Gauntlets of the Tiger'),
(14959, 193908, 'Recipe: High Chief''s Gauntlets of the Monkey'),
(14959, 193909, 'Recipe: High Chief''s Gauntlets of Strength'),
(14959, 193910, 'Recipe: High Chief''s Gauntlets of the Gorilla'),
(14926, 193911, 'Recipe: Lofty Gauntlets of the Tiger'),
(14926, 193912, 'Recipe: Lofty Gauntlets of the Boar'),
(14926, 193913, 'Recipe: Lofty Gauntlets of the Eagle'),
(10165, 193914, 'Recipe: Templar Gauntlets of the Eagle'),
(10165, 193915, 'Recipe: Templar Gauntlets of the Whale'),
(10165, 193916, 'Recipe: Templar Gauntlets of the Monkey'),
(14967, 193917, 'Recipe: Glorious Gauntlets of the Gorilla'),
(14967, 193918, 'Recipe: Glorious Gauntlets of the Boar'),
(14967, 193919, 'Recipe: Glorious Gauntlets of the Eagle'),
(10277, 193920, 'Recipe: Emerald Gauntlets of the Whale'),
(10277, 193921, 'Recipe: Emerald Gauntlets of the Boar'),
(10277, 193922, 'Recipe: Emerald Gauntlets of the Gorilla'),
(14933, 193923, 'Recipe: Heroic Gauntlets of the Boar'),
(14933, 193924, 'Recipe: Heroic Gauntlets of the Gorilla'),
(14933, 193925, 'Recipe: Heroic Gauntlets of the Tiger'),
(10380, 193926, 'Recipe: Commander''s Gauntlets of the Bear'),
(10380, 193927, 'Recipe: Commander''s Gauntlets of the Eagle'),
(10380, 193928, 'Recipe: Commander''s Gauntlets of the Whale'),
(14976, 193929, 'Recipe: Exalted Gauntlets of the Owl'),
(14976, 193930, 'Recipe: Exalted Gauntlets of the Boar'),
(14976, 193931, 'Recipe: Exalted Gauntlets of the Monkey'),
(10386, 193932, 'Recipe: Hyperion Gauntlets of the Whale'),
(10386, 193933, 'Recipe: Hyperion Gauntlets of the Monkey'),
(10386, 193934, 'Recipe: Hyperion Gauntlets of Intellect');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14897, 9287, 14942, 9967, 14905, 10087, 14949, 14917, 10205, 10129, 10242, 14959, 14926, 10165, 14967, 10277, 14933, 10380, 14976, 10386) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
