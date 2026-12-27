-- Книги эскизов Наложения чар: посохи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 3415 AND `stat_type2` = 7 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value1` = 11 WHERE `entry` = 791 AND `stat_type1` = 6 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 791 AND `stat_type2` = 7 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value1` = 15 WHERE `entry` = 1720 AND `stat_type1` = 6 AND `stat_value1` = 18;

-- Таблица ссылок книги (номер книги × 10): книга, пыль основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (2100000, 2100040, 2100060, 2100080, 2100090, 2100110, 2100120, 2100130, 2100140, 2100180, 2100200, 2100210, 2100230, 2100250, 2100260, 2100270, 2100280, 2100300, 2100310, 2100320, 2100330, 2100340);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(2100000, 210000, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Staff of Conjuring'),
(2100000, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100000, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(2100000, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(2100040, 210004, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Staff of Nobles'),
(2100040, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100040, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(2100040, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(2100060, 210006, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gnarled Hermit''s Staff'),
(2100060, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100060, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(2100080, 210008, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Channeler''s Staff'),
(2100080, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100080, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(2100090, 210009, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Witching Stave'),
(2100090, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100090, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(2100110, 210011, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Staff of the Blessed Seer'),
(2100110, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100110, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(2100120, 210012, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Nightbane Staff'),
(2100120, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100120, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(2100130, 210013, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Twisted Chanter''s Staff'),
(2100130, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100130, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(2100130, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(2100140, 210014, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Staff of the Friar'),
(2100140, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100140, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(2100180, 210018, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gnarled Ash Staff'),
(2100180, 11083, 0, 33.3333, 0, 1, 1, 1, 1, 'Soul Dust'),
(2100180, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(2100180, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(2100200, 210020, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Black Duskwood Staff'),
(2100200, 11137, 0, 33.3333, 0, 1, 1, 1, 1, 'Vision Dust'),
(2100200, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(2100200, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(2100210, 210021, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Staff of Jordan'),
(2100210, 11137, 0, 33.3333, 0, 1, 1, 1, 1, 'Vision Dust'),
(2100210, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(2100210, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(2100230, 210023, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Tanglewood Staff'),
(2100230, 11176, 0, 33.3333, 0, 1, 1, 1, 1, 'Dream Dust'),
(2100230, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(2100230, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(2100230, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(2100250, 210025, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Warden Staff'),
(2100250, 11176, 0, 33.3333, 0, 1, 1, 1, 1, 'Dream Dust'),
(2100250, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(2100260, 210026, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Glowing Brightwood Staff'),
(2100260, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100260, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2100260, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(2100270, 210027, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Soulkeeper'),
(2100270, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100270, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(2100280, 210028, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Spire of the Stoneshaper'),
(2100280, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100280, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2100280, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(2100300, 210030, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Elemental Mage Staff'),
(2100300, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100300, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2100300, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(2100310, 210031, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Stoneflower Staff'),
(2100310, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100310, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(2100310, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2100320, 210032, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Staff of Hale Magefire'),
(2100320, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100320, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2100320, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(2100330, 210033, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Amberseal Keeper'),
(2100330, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100330, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2100330, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(2100340, 210034, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Staff of Rampant Growth'),
(2100340, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100340, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2100340, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(2100340, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(1933, 210000, 'Recipe: Staff of Conjuring'),
(1928, 210001, 'Recipe: Defias Mage Staff'),
(1405, 210002, 'Recipe: Foamspittle Staff'),
(1391, 210003, 'Recipe: Riverpaw Mystic Staff'),
(3902, 210004, 'Recipe: Staff of Nobles'),
(1473, 210005, 'Recipe: Riverside Staff'),
(1539, 210006, 'Recipe: Gnarled Hermit''s Staff'),
(1300, 210007, 'Recipe: Lesser Staff of the Spire'),
(4437, 210008, 'Recipe: Channeler''s Staff'),
(1484, 210009, 'Recipe: Witching Stave'),
(880, 210010, 'Recipe: Staff of Horrors'),
(2271, 210011, 'Recipe: Staff of the Blessed Seer'),
(3227, 210012, 'Recipe: Nightbane Staff'),
(890, 210013, 'Recipe: Twisted Chanter''s Staff'),
(3415, 210014, 'Recipe: Staff of the Friar'),
(2013, 210015, 'Recipe: Cryptbone Staff'),
(2226, 210016, 'Recipe: Ogremage Staff'),
(2280, 210017, 'Recipe: Kam''s Walking Stick'),
(791, 210018, 'Recipe: Gnarled Ash Staff'),
(1998, 210019, 'Recipe: Bloodscalp Channeling Staff'),
(937, 210020, 'Recipe: Black Duskwood Staff'),
(873, 210021, 'Recipe: Staff of Jordan'),
(1664, 210022, 'Recipe: Spellforce Rod'),
(1720, 210023, 'Recipe: Tanglewood Staff'),
(10627, 210024, 'Recipe: Bludgeon of the Grinning Dog'),
(943, 210025, 'Recipe: Warden Staff'),
(812, 210026, 'Recipe: Glowing Brightwood Staff'),
(1607, 210027, 'Recipe: Soulkeeper'),
(12532, 210028, 'Recipe: Spire of the Stoneshaper'),
(20654, 210029, 'Recipe: Amethyst War Staff'),
(944, 210030, 'Recipe: Elemental Mage Staff'),
(18353, 210031, 'Recipe: Stoneflower Staff'),
(13000, 210032, 'Recipe: Staff of Hale Magefire'),
(17113, 210033, 'Recipe: Amberseal Keeper'),
(20581, 210034, 'Recipe: Staff of Rampant Growth');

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

-- Строка с условием добычи получает саму книгу, без таблицы материалов.
DELETE s FROM `ap_tmp_share` s
JOIN `conditions` c ON c.`SourceTypeOrReferenceId` = 1 AND c.`SourceGroup` = s.`Entry` AND c.`SourceEntry` = s.`Item`
WHERE s.`tbl` = 'creature';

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
-- Условие добычи оригинала переходит на его книгу.
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
  `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT c.`SourceTypeOrReferenceId`, c.`SourceGroup`, b.`book`, c.`SourceId`, c.`ElseGroup`, c.`ConditionTypeOrReference`,
  c.`ConditionTarget`, c.`ConditionValue1`, c.`ConditionValue2`, c.`ConditionValue3`, c.`NegativeCondition`, c.`ErrorType`, c.`ErrorTextId`, c.`ScriptName`, b.`comment`
FROM `conditions` c
JOIN `ap_tmp_single` b ON b.`original` = c.`SourceEntry`
JOIN `creature_loot_template` l ON l.`Entry` = c.`SourceGroup` AND l.`Item` = b.`book`
WHERE c.`SourceTypeOrReferenceId` = 1;
DELETE c FROM `conditions` c
JOIN `ap_tmp_single` b ON b.`original` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` = 1;

DROP TEMPORARY TABLE `ap_tmp_single`;

-- Оригинал со случайным суффиксом: шанс делится поровну между книгами его копий.
-- Доля в группе с равными шансами записывается явным шансом.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book`;
CREATE TEMPORARY TABLE `ap_tmp_book` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_book` VALUES
(4566, 210035, 'Recipe: Sturdy Quarterstaff of Intellect'),
(4566, 210036, 'Recipe: Sturdy Quarterstaff of the Eagle'),
(4566, 210037, 'Recipe: Sturdy Quarterstaff of the Owl'),
(4575, 210038, 'Recipe: Medicine Staff of Intellect'),
(4575, 210039, 'Recipe: Medicine Staff of the Whale'),
(4575, 210040, 'Recipe: Medicine Staff of the Eagle'),
(2072, 210041, 'Recipe: Dwarven Magestaff of Spirit'),
(2072, 210042, 'Recipe: Dwarven Magestaff of Intellect'),
(2072, 210043, 'Recipe: Dwarven Magestaff of the Whale'),
(2077, 210044, 'Recipe: Magician Staff of Spirit'),
(2077, 210045, 'Recipe: Magician Staff of the Eagle'),
(2077, 210046, 'Recipe: Magician Staff of the Owl'),
(3185, 210047, 'Recipe: Acrobatic Staff of Spirit'),
(3185, 210048, 'Recipe: Acrobatic Staff of Intellect'),
(3185, 210049, 'Recipe: Acrobatic Staff of the Eagle'),
(866, 210050, 'Recipe: Monk''s Staff of Spirit'),
(866, 210051, 'Recipe: Monk''s Staff of the Whale'),
(866, 210052, 'Recipe: Monk''s Staff of the Eagle'),
(1613, 210053, 'Recipe: Spiritchaser Staff of Spirit'),
(1613, 210054, 'Recipe: Spiritchaser Staff of Intellect'),
(1613, 210055, 'Recipe: Spiritchaser Staff of the Owl'),
(15274, 210056, 'Recipe: Diviner Long Staff of the Whale'),
(15274, 210057, 'Recipe: Diviner Long Staff of the Eagle'),
(15274, 210058, 'Recipe: Diviner Long Staff of the Owl'),
(15275, 210059, 'Recipe: Thaumaturgist Staff of Spirit'),
(15275, 210060, 'Recipe: Thaumaturgist Staff of the Whale'),
(15275, 210061, 'Recipe: Thaumaturgist Staff of the Eagle'),
(15276, 210062, 'Recipe: Magus Long Staff of Spirit'),
(15276, 210063, 'Recipe: Magus Long Staff of Intellect'),
(15276, 210064, 'Recipe: Magus Long Staff of the Whale'),
(15278, 210065, 'Recipe: Solstice Staff of the Whale'),
(15278, 210066, 'Recipe: Solstice Staff of the Eagle'),
(15278, 210067, 'Recipe: Solstice Staff of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (4566, 4575, 2072, 2077, 3185, 866, 1613, 15274, 15275, 15276, 15278) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
