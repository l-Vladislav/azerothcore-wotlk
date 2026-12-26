-- Книги эскизов лат Бронника: наплечники
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14830 AND `stat_type2` = 6 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14552 AND `stat_type2` = 6 AND `stat_value2` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1934510, 1934550, 1934610, 1934640);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1934510, 193451, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wyrmslayer Spaulders'),
(1934510, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1934510, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1934510, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1934550, 193455, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Stockade Pauldrons'),
(1934550, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1934550, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1934550, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1934610, 193461, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Acid-etched Pauldrons'),
(1934610, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1934610, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1934640, 193464, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Acid Inscribed Pauldrons'),
(1934640, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1934640, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1934640, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(7918, 193444, 'Recipe: Heavy Mithril Shoulder'),
(8163, 193445, 'Recipe: Jouster''s Pauldrons'),
(14830, 193446, 'Recipe: Symbolic Pauldrons'),
(14841, 193447, 'Recipe: Tyrant''s Epaulets'),
(7928, 193448, 'Recipe: Ornate Mithril Shoulder'),
(8144, 193449, 'Recipe: Chromite Pauldrons'),
(8281, 193450, 'Recipe: Valorous Pauldrons'),
(13066, 193451, 'Recipe: Wyrmslayer Spaulders'),
(14851, 193452, 'Recipe: Sunscale Spaulders'),
(12428, 193453, 'Recipe: Imperial Plate Shoulders'),
(8319, 193454, 'Recipe: Alabaster Plate Pauldrons'),
(14552, 193455, 'Recipe: Stockade Pauldrons'),
(14860, 193456, 'Recipe: Vanguard Pauldrons'),
(11605, 193457, 'Recipe: Dark Iron Shoulders'),
(12625, 193458, 'Recipe: Dawnbringer Shoulders'),
(10374, 193459, 'Recipe: Imbued Plate Pauldrons'),
(12610, 193460, 'Recipe: Runic Plate Shoulders'),
(13533, 193461, 'Recipe: Acid-etched Pauldrons'),
(14868, 193462, 'Recipe: Warleader''s Shoulders'),
(19695, 193463, 'Recipe: Darksoul Shoulders'),
(20637, 193464, 'Recipe: Acid Inscribed Pauldrons');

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
(14901, 193465, 'Recipe: Saltstone Shoulder Pads of the Bear'),
(14901, 193466, 'Recipe: Saltstone Shoulder Pads of the Monkey'),
(14901, 193467, 'Recipe: Saltstone Shoulder Pads of the Tiger'),
(9292, 193468, 'Recipe: Field Plate Pauldrons of the Tiger'),
(9292, 193469, 'Recipe: Field Plate Pauldrons of the Monkey'),
(9292, 193470, 'Recipe: Field Plate Pauldrons of the Boar'),
(9971, 193471, 'Recipe: Embossed Plate Pauldrons of the Eagle'),
(9971, 193472, 'Recipe: Embossed Plate Pauldrons of the Gorilla'),
(9971, 193473, 'Recipe: Embossed Plate Pauldrons of the Monkey'),
(14946, 193474, 'Recipe: Warbringer''s Spaulders of the Gorilla'),
(14946, 193475, 'Recipe: Warbringer''s Spaulders of the Eagle'),
(14946, 193476, 'Recipe: Warbringer''s Spaulders of the Tiger'),
(14909, 193477, 'Recipe: Brutish Shoulders of the Whale'),
(14909, 193478, 'Recipe: Brutish Shoulders of the Boar'),
(14909, 193479, 'Recipe: Brutish Shoulders of the Gorilla'),
(10092, 193480, 'Recipe: Gothic Plate Spaulders of the Whale'),
(10092, 193481, 'Recipe: Gothic Plate Spaulders of the Eagle'),
(10092, 193482, 'Recipe: Gothic Plate Spaulders of Stamina'),
(14955, 193483, 'Recipe: Bloodforged Shoulder Pads of the Bear'),
(14955, 193484, 'Recipe: Bloodforged Shoulder Pads of the Monkey'),
(14955, 193485, 'Recipe: Bloodforged Shoulder Pads of the Eagle'),
(14921, 193486, 'Recipe: Jade Epaulets of Stamina'),
(14921, 193487, 'Recipe: Jade Epaulets of the Tiger'),
(14921, 193488, 'Recipe: Jade Epaulets of the Bear'),
(10209, 193489, 'Recipe: Overlord''s Spaulders of the Gorilla'),
(10209, 193490, 'Recipe: Overlord''s Spaulders of the Boar'),
(10209, 193491, 'Recipe: Overlord''s Spaulders of the Tiger'),
(10134, 193492, 'Recipe: Revenant Shoulders of the Gorilla'),
(10134, 193493, 'Recipe: Revenant Shoulders of the Monkey'),
(10134, 193494, 'Recipe: Revenant Shoulders of the Eagle'),
(10245, 193495, 'Recipe: Heavy Lamellar Pauldrons of the Monkey'),
(10245, 193496, 'Recipe: Heavy Lamellar Pauldrons of Stamina'),
(10245, 193497, 'Recipe: Heavy Lamellar Pauldrons of the Whale'),
(14963, 193498, 'Recipe: High Chief''s Pauldrons of the Tiger'),
(14963, 193499, 'Recipe: High Chief''s Pauldrons of the Boar'),
(14963, 193500, 'Recipe: High Chief''s Pauldrons of the Whale'),
(14929, 193501, 'Recipe: Lofty Shoulder Pads of the Eagle'),
(14929, 193502, 'Recipe: Lofty Shoulder Pads of the Boar'),
(14929, 193503, 'Recipe: Lofty Shoulder Pads of the Tiger'),
(10170, 193504, 'Recipe: Templar Pauldrons of the Gorilla'),
(10170, 193505, 'Recipe: Templar Pauldrons of the Monkey'),
(10170, 193506, 'Recipe: Templar Pauldrons of the Tiger'),
(14971, 193507, 'Recipe: Glorious Shoulder Pads of the Whale'),
(14971, 193508, 'Recipe: Glorious Shoulder Pads of the Bear'),
(14971, 193509, 'Recipe: Glorious Shoulder Pads of the Eagle'),
(10281, 193510, 'Recipe: Emerald Pauldrons of the Bear'),
(10281, 193511, 'Recipe: Emerald Pauldrons of the Monkey'),
(10281, 193512, 'Recipe: Emerald Pauldrons of the Eagle'),
(14937, 193513, 'Recipe: Heroic Pauldrons of the Gorilla'),
(14937, 193514, 'Recipe: Heroic Pauldrons of the Eagle'),
(14937, 193515, 'Recipe: Heroic Pauldrons of the Tiger'),
(10383, 193516, 'Recipe: Commander''s Pauldrons of the Falcon'),
(10383, 193517, 'Recipe: Commander''s Pauldrons of the Bear'),
(10383, 193518, 'Recipe: Commander''s Pauldrons of the Tiger'),
(14981, 193519, 'Recipe: Exalted Epaulets of the Boar'),
(14981, 193520, 'Recipe: Exalted Epaulets of the Falcon'),
(14981, 193521, 'Recipe: Exalted Epaulets of the Tiger'),
(10390, 193522, 'Recipe: Hyperion Pauldrons of the Whale'),
(10390, 193523, 'Recipe: Hyperion Pauldrons of Stamina'),
(10390, 193524, 'Recipe: Hyperion Pauldrons of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14901, 9292, 9971, 14946, 14909, 10092, 14955, 14921, 10209, 10134, 10245, 14963, 14929, 10170, 14971, 10281, 14937, 10383, 14981, 10390) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
