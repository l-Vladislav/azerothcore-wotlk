-- Книги эскизов лат Бронника: сапоги
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 13068 AND `stat_type1` = 3 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14828 AND `stat_type2` = 7 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 8278 AND `stat_type3` = 6 AND `stat_value3` = 7;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 14848 AND `stat_type1` = 7 AND `stat_value1` = 14;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1936910, 1936950, 1937040, 1937080, 1937090);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1936910, 193691, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Obsidian Greaves'),
(1936910, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1936910, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1936910, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1936910, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1936950, 193695, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Boots of Avoidance'),
(1936950, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1936950, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1936950, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1937040, 193704, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sapphiron''s Scale Boots'),
(1937040, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1937040, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1937040, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1937080, 193708, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Lavawalker Greaves'),
(1937080, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1937080, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1937090, 193709, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Acid Inscribed Greaves'),
(1937090, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1937090, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8160, 193690, 'Recipe: Jouster''s Greaves'),
(13068, 193691, 'Recipe: Obsidian Greaves'),
(14828, 193692, 'Recipe: Symbolic Greaves'),
(8141, 193693, 'Recipe: Chromite Greaves'),
(14839, 193694, 'Recipe: Tyrant''s Greaves'),
(14549, 193695, 'Recipe: Boots of Avoidance'),
(7933, 193696, 'Recipe: Heavy Mithril Boots'),
(8278, 193697, 'Recipe: Valorous Greaves'),
(7936, 193698, 'Recipe: Ornate Mithril Boots'),
(14848, 193699, 'Recipe: Sunscale Sabatons'),
(8316, 193700, 'Recipe: Alabaster Plate Greaves'),
(14857, 193701, 'Recipe: Vanguard Sabatons'),
(12409, 193702, 'Recipe: Thorium Boots'),
(10371, 193703, 'Recipe: Imbued Plate Greaves'),
(13070, 193704, 'Recipe: Sapphiron''s Scale Boots'),
(12426, 193705, 'Recipe: Imperial Plate Boots'),
(12611, 193706, 'Recipe: Runic Plate Boots'),
(14865, 193707, 'Recipe: Warleader''s Greaves'),
(13527, 193708, 'Recipe: Lavawalker Greaves'),
(20619, 193709, 'Recipe: Acid Inscribed Greaves');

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
(14896, 193710, 'Recipe: Saltstone Sabatons of the Boar'),
(14896, 193711, 'Recipe: Saltstone Sabatons of the Tiger'),
(14896, 193712, 'Recipe: Saltstone Sabatons of the Eagle'),
(9289, 193713, 'Recipe: Field Plate Boots of the Monkey'),
(9289, 193714, 'Recipe: Field Plate Boots of the Whale'),
(9289, 193715, 'Recipe: Field Plate Boots of the Gorilla'),
(9387, 193716, 'Recipe: Revelosh''s Boots of the Boar'),
(9387, 193717, 'Recipe: Revelosh''s Boots of the Gorilla'),
(9387, 193718, 'Recipe: Revelosh''s Boots of the Tiger'),
(9973, 193719, 'Recipe: Embossed Plate Boots of the Whale'),
(9973, 193720, 'Recipe: Embossed Plate Boots of Stamina'),
(9973, 193721, 'Recipe: Embossed Plate Boots of the Monkey'),
(14940, 193722, 'Recipe: Warbringer''s Sabatons  of the Tiger'),
(14940, 193723, 'Recipe: Warbringer''s Sabatons  of the Eagle'),
(14940, 193724, 'Recipe: Warbringer''s Sabatons  of the Boar'),
(10089, 193725, 'Recipe: Gothic Sabatons of the Gorilla'),
(10089, 193726, 'Recipe: Gothic Sabatons of the Eagle'),
(10089, 193727, 'Recipe: Gothic Sabatons of the Monkey'),
(14911, 193728, 'Recipe: Brutish Boots of the Gorilla'),
(14911, 193729, 'Recipe: Brutish Boots of the Bear'),
(14911, 193730, 'Recipe: Brutish Boots of the Monkey'),
(14951, 193731, 'Recipe: Bloodforged Sabatons of the Tiger'),
(14951, 193732, 'Recipe: Bloodforged Sabatons of the Gorilla'),
(14951, 193733, 'Recipe: Bloodforged Sabatons of Stamina'),
(10201, 193734, 'Recipe: Overlord''s Greaves of the Monkey'),
(10201, 193735, 'Recipe: Overlord''s Greaves of the Bear'),
(10201, 193736, 'Recipe: Overlord''s Greaves of the Tiger'),
(14913, 193737, 'Recipe: Jade Greaves of the Eagle'),
(14913, 193738, 'Recipe: Jade Greaves of Stamina'),
(14913, 193739, 'Recipe: Jade Greaves of the Tiger'),
(10131, 193740, 'Recipe: Revenant Boots of the Boar'),
(10131, 193741, 'Recipe: Revenant Boots of the Whale'),
(10131, 193742, 'Recipe: Revenant Boots of the Eagle'),
(14957, 193743, 'Recipe: High Chief''s Sabatons of the Gorilla'),
(14957, 193744, 'Recipe: High Chief''s Sabatons of the Whale'),
(14957, 193745, 'Recipe: High Chief''s Sabatons of the Tiger'),
(10238, 193746, 'Recipe: Heavy Lamellar Boots of the Gorilla'),
(10238, 193747, 'Recipe: Heavy Lamellar Boots of the Eagle'),
(10238, 193748, 'Recipe: Heavy Lamellar Boots of the Tiger'),
(14922, 193749, 'Recipe: Lofty Sabatons of the Tiger'),
(14922, 193750, 'Recipe: Lofty Sabatons of Stamina'),
(14922, 193751, 'Recipe: Lofty Sabatons of the Boar'),
(10167, 193752, 'Recipe: Templar Boots of the Monkey'),
(10167, 193753, 'Recipe: Templar Boots of the Gorilla'),
(10167, 193754, 'Recipe: Templar Boots of the Tiger'),
(10276, 193755, 'Recipe: Emerald Sabatons of the Boar'),
(10276, 193756, 'Recipe: Emerald Sabatons of the Whale'),
(10276, 193757, 'Recipe: Emerald Sabatons of the Bear'),
(14972, 193758, 'Recipe: Glorious Sabatons of the Eagle'),
(14972, 193759, 'Recipe: Glorious Sabatons of the Boar'),
(14972, 193760, 'Recipe: Glorious Sabatons of the Monkey'),
(14932, 193761, 'Recipe: Heroic Greaves of the Gorilla'),
(14932, 193762, 'Recipe: Heroic Greaves of the Whale'),
(14932, 193763, 'Recipe: Heroic Greaves of the Eagle'),
(10376, 193764, 'Recipe: Commander''s Boots of the Monkey'),
(10376, 193765, 'Recipe: Commander''s Boots of the Eagle'),
(10376, 193766, 'Recipe: Commander''s Boots of the Tiger'),
(10385, 193767, 'Recipe: Hyperion Greaves of the Bear'),
(10385, 193768, 'Recipe: Hyperion Greaves of the Whale'),
(10385, 193769, 'Recipe: Hyperion Greaves of Stamina'),
(14978, 193770, 'Recipe: Exalted Sabatons of the Gorilla'),
(14978, 193771, 'Recipe: Exalted Sabatons of the Monkey'),
(14978, 193772, 'Recipe: Exalted Sabatons of the Whale');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14896, 9289, 9387, 9973, 14940, 10089, 14911, 14951, 10201, 14913, 10131, 14957, 10238, 14922, 10167, 10276, 14972, 14932, 10376, 10385, 14978) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
