-- Книги эскизов Наложения чар: сферы, основы ilvl 36-51
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 15929 AND `stat_type1` = 5 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 15929 AND `stat_type2` = 6 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 5028 AND `stat_type2` = 6 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 15965 AND `stat_type2` = 6 AND `stat_value2` = 11;

-- Таблица ссылок книги (номер книги × 10): книга, пыль основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (2101890, 2101940, 2101960, 2102030, 2102060, 2102090, 2102120);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(2101890, 210189, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Umbral Crystal'),
(2101890, 11137, 0, 33.3333, 0, 1, 1, 1, 1, 'Vision Dust'),
(2101890, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(2101890, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(2101940, 210194, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Lord Sakrasis'' Scepter'),
(2101940, 11176, 0, 33.3333, 0, 1, 1, 1, 1, 'Dream Dust'),
(2101940, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(2101940, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(2101960, 210196, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Basilisk Bone'),
(2101960, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2101960, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(2101960, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(2102030, 210203, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Lapidis Tankard of Tidesippe'),
(2102030, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2102030, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(2102060, 210206, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Kreeg''s Mug'),
(2102060, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2102060, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(2102090, 210209, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Elunarian Sphere'),
(2102090, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2102090, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2102120, 210212, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Trance Stone'),
(2102120, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2102120, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2102120, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(2102120, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(15929, 210185, 'Recipe: Nightsky Orb'),
(9393, 210186, 'Recipe: Beacon of Hope'),
(15963, 210187, 'Recipe: Stonecloth Branch'),
(7610, 210188, 'Recipe: Aurora Sphere'),
(13029, 210189, 'Recipe: Umbral Crystal'),
(15964, 210190, 'Recipe: Silksand Star'),
(43660, 210191, 'Recipe: Fire Eater''s Guide'),
(43661, 210192, 'Recipe: Book of Stars'),
(7611, 210193, 'Recipe: Mistscape Stave'),
(5028, 210194, 'Recipe: Lord Sakrasis'' Scepter'),
(15965, 210195, 'Recipe: Windchaser Orb'),
(13030, 210196, 'Recipe: Basilisk Bone'),
(15937, 210197, 'Recipe: Hibernal Sphere'),
(15966, 210198, 'Recipe: Venomshroud Orb'),
(43663, 210199, 'Recipe: Stormbound Tome'),
(43664, 210200, 'Recipe: Manual of Clouds'),
(15930, 210201, 'Recipe: Imperial Red Scepter'),
(13371, 210202, 'Recipe: Father Flame'),
(4696, 210203, 'Recipe: Lapidis Tankard of Tidesippe'),
(15967, 210204, 'Recipe: Highborne Star'),
(18672, 210205, 'Recipe: Elemental Ember'),
(18425, 210206, 'Recipe: Kreeg''s Mug'),
(20694, 210207, 'Recipe: Glowing Black Orb'),
(15931, 210208, 'Recipe: Arcane Star'),
(15968, 210209, 'Recipe: Elunarian Sphere'),
(43666, 210210, 'Recipe: Hellfire Tome'),
(43667, 210211, 'Recipe: Book of Clever Tricks'),
(20582, 210212, 'Recipe: Trance Stone');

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
(15976, 210213, 'Recipe: Thistlefur Branch of the Whale'),
(15976, 210214, 'Recipe: Thistlefur Branch of the Eagle'),
(15976, 210215, 'Recipe: Thistlefur Branch of the Owl'),
(15977, 210216, 'Recipe: Vital Orb of the Wolf'),
(15977, 210217, 'Recipe: Vital Orb of Spirit'),
(15977, 210218, 'Recipe: Vital Orb of Intellect'),
(15918, 210219, 'Recipe: Conjurer''s Sphere of Spirit'),
(15918, 210220, 'Recipe: Conjurer''s Sphere of Intellect'),
(15918, 210221, 'Recipe: Conjurer''s Sphere of the Falcon'),
(7556, 210222, 'Recipe: Twilight Orb of Spirit'),
(7556, 210223, 'Recipe: Twilight Orb of Intellect'),
(7556, 210224, 'Recipe: Twilight Orb of the Whale'),
(15978, 210225, 'Recipe: Geomancer''s Rod of Intellect'),
(15978, 210226, 'Recipe: Geomancer''s Rod of the Whale'),
(15978, 210227, 'Recipe: Geomancer''s Rod of the Eagle'),
(15979, 210228, 'Recipe: Embersilk Stave of the Whale'),
(15979, 210229, 'Recipe: Embersilk Stave of the Eagle'),
(15979, 210230, 'Recipe: Embersilk Stave of the Falcon'),
(9882, 210231, 'Recipe: Sorcerer Sphere of the Wolf'),
(9882, 210232, 'Recipe: Sorcerer Sphere of Spirit'),
(9882, 210233, 'Recipe: Sorcerer Sphere of Intellect'),
(7555, 210234, 'Recipe: Regal Star of Spirit'),
(7555, 210235, 'Recipe: Regal Star of Intellect'),
(7555, 210236, 'Recipe: Regal Star of the Eagle'),
(15980, 210237, 'Recipe: Darkmist Orb of Spirit'),
(15980, 210238, 'Recipe: Darkmist Orb of Intellect'),
(15980, 210239, 'Recipe: Darkmist Orb of the Eagle'),
(15981, 210240, 'Recipe: Lunar Sphere of Spirit'),
(15981, 210241, 'Recipe: Lunar Sphere of Intellect'),
(15981, 210242, 'Recipe: Lunar Sphere of the Eagle'),
(9914, 210243, 'Recipe: Royal Scepter of Spirit'),
(9914, 210244, 'Recipe: Royal Scepter of the Whale'),
(9914, 210245, 'Recipe: Royal Scepter of the Owl'),
(7557, 210246, 'Recipe: Gossamer Rod of the Whale'),
(7557, 210247, 'Recipe: Gossamer Rod of the Eagle'),
(7557, 210248, 'Recipe: Gossamer Rod of Frozen Wrath'),
(15982, 210249, 'Recipe: Bloodwoven Rod of the Whale'),
(15982, 210250, 'Recipe: Bloodwoven Rod of the Eagle'),
(15982, 210251, 'Recipe: Bloodwoven Rod of the Owl'),
(15983, 210252, 'Recipe: Gaea''s Scepter of Spirit'),
(15983, 210253, 'Recipe: Gaea''s Scepter of the Owl'),
(15983, 210254, 'Recipe: Gaea''s Scepter of the Falcon'),
(9944, 210255, 'Recipe: Abjurer''s Crystal of Spirit'),
(9944, 210256, 'Recipe: Abjurer''s Crystal of Intellect'),
(9944, 210257, 'Recipe: Abjurer''s Crystal of the Falcon'),
(10796, 210258, 'Recipe: Drakestone of Spirit'),
(10796, 210259, 'Recipe: Drakestone of the Whale'),
(10796, 210260, 'Recipe: Drakestone of the Owl'),
(15936, 210261, 'Recipe: Duskwoven Branch of the Wolf'),
(15936, 210262, 'Recipe: Duskwoven Branch of Spirit'),
(15936, 210263, 'Recipe: Duskwoven Branch of Intellect'),
(15984, 210264, 'Recipe: Opulent Scepter of the Whale'),
(15984, 210265, 'Recipe: Opulent Scepter of the Eagle'),
(15984, 210266, 'Recipe: Opulent Scepter of the Falcon'),
(15985, 210267, 'Recipe: Arachnidian Branch of the Wolf'),
(15985, 210268, 'Recipe: Arachnidian Branch of the Whale'),
(15985, 210269, 'Recipe: Arachnidian Branch of the Eagle'),
(15938, 210270, 'Recipe: Mystical Orb of Intellect'),
(15938, 210271, 'Recipe: Mystical Orb of the Whale'),
(15938, 210272, 'Recipe: Mystical Orb of the Eagle'),
(15939, 210273, 'Recipe: Councillor''s Scepter of the Whale'),
(15939, 210274, 'Recipe: Councillor''s Scepter of the Eagle'),
(15939, 210275, 'Recipe: Councillor''s Scepter of the Owl'),
(15986, 210276, 'Recipe: Bonecaster''s Star of the Wolf'),
(15986, 210277, 'Recipe: Bonecaster''s Star of the Whale'),
(15986, 210278, 'Recipe: Bonecaster''s Star of the Falcon'),
(15987, 210279, 'Recipe: Astral Orb of Spirit'),
(15987, 210280, 'Recipe: Astral Orb of Arcane Wrath'),
(15987, 210281, 'Recipe: Astral Orb of the Falcon'),
(15940, 210282, 'Recipe: Elegant Scepter of the Whale'),
(15940, 210283, 'Recipe: Elegant Scepter of the Eagle'),
(15940, 210284, 'Recipe: Elegant Scepter of the Owl'),
(15988, 210285, 'Recipe: Resplendent Orb of the Wolf'),
(15988, 210286, 'Recipe: Resplendent Orb of Spirit'),
(15988, 210287, 'Recipe: Resplendent Orb of the Whale'),
(15941, 210288, 'Recipe: High Councillor''s Scepter of the Eagle'),
(15941, 210289, 'Recipe: High Councillor''s Scepter of the Owl'),
(15941, 210290, 'Recipe: High Councillor''s Scepter of the Falcon'),
(15942, 210291, 'Recipe: Master''s Rod of the Whale'),
(15942, 210292, 'Recipe: Master''s Rod of the Eagle'),
(15942, 210293, 'Recipe: Master''s Rod of the Owl'),
(15989, 210294, 'Recipe: Eternal Rod of Intellect'),
(15989, 210295, 'Recipe: Eternal Rod of the Whale'),
(15989, 210296, 'Recipe: Eternal Rod of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15976, 15977, 15918, 7556, 15978, 15979, 9882, 7555, 15980, 15981, 9914, 7557, 15982, 15983, 9944, 10796, 15936, 15984, 15985, 15938, 15939, 15986, 15987, 15940, 15988, 15941, 15942, 15989) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;

-- Предметы начертания: книги эскизов продают учителя наложения чар.
DELETE FROM `npc_vendor` WHERE `item` IN (210191, 210192, 210199, 210200, 210210, 210211);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`) VALUES
(11072, 0, 210191, 0, 0, 0, 0),
(11073, 0, 210191, 0, 0, 0, 0),
(11074, 0, 210191, 0, 0, 0, 0),
(11072, 0, 210192, 0, 0, 0, 0),
(11073, 0, 210192, 0, 0, 0, 0),
(11074, 0, 210192, 0, 0, 0, 0),
(7949, 0, 210199, 0, 0, 0, 0),
(11073, 0, 210199, 0, 0, 0, 0),
(7949, 0, 210200, 0, 0, 0, 0),
(11073, 0, 210200, 0, 0, 0, 0),
(7949, 0, 210210, 0, 0, 0, 0),
(11073, 0, 210210, 0, 0, 0, 0),
(7949, 0, 210211, 0, 0, 0, 0),
(11073, 0, 210211, 0, 0, 0, 0);

-- 11 предметов начертания (43515, 43654-43657, 43660, 43661, 43663, 43664, 43666, 43667) изготавливаются только на верстаке.
DELETE FROM `trainer_spell` WHERE `SpellId` IN (58565, 59475, 59478, 59484, 59486, 59489, 59490, 59493, 59494, 59495, 59496);
