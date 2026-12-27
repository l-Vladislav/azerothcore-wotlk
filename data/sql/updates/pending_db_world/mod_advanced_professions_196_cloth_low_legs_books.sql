-- Книги эскизов Портного: ткань 1-35, поножи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 2958 AND `stat_type1` = 6 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 10554 AND `stat_type1` = 4 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 14379 AND `stat_type2` = 4 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 4037 AND `stat_type1` = 5 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value3` = 2 WHERE `entry` = 4037 AND `stat_type3` = 7 AND `stat_value3` = 4;
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 4037 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 2277 AND `stat_type2` = 7 AND `stat_value2` = 12;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1975650, 1975660, 1975670, 1975710, 1975740, 1975750, 1975770, 1975820, 1975880);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1975650, 197565, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Journeyman''s Pants'),
(1975650, 2996, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Linen Cloth'),
(1975650, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1975660, 197566, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Foreman Pants'),
(1975660, 2996, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Linen Cloth'),
(1975660, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1975670, 197567, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ancestral Woollies'),
(1975670, 2996, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Linen Cloth'),
(1975670, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1975710, 197571, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Silk-threaded Trousers'),
(1975710, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1975710, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1975710, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1975740, 197574, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Seafarer''s Pantaloons'),
(1975740, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1975740, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1975750, 197575, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Scarecrow Trousers'),
(1975750, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1975750, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1975770, 197577, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Darkweave Breeches'),
(1975770, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1975770, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1975770, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1975820, 197582, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gaze Dreamer Pants'),
(1975820, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1975820, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1975820, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1975880, 197588, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Necromancer Leggings'),
(1975880, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1975880, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1975880, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(2958, 197565, 'Recipe: Journeyman''s Pants'),
(10554, 197566, 'Recipe: Foreman Pants'),
(3291, 197567, 'Recipe: Ancestral Woollies'),
(4309, 197568, 'Recipe: Handstitched Linen Britches'),
(2970, 197569, 'Recipe: Spellbinder Pants'),
(3309, 197570, 'Recipe: Barbaric Loincloth'),
(1929, 197571, 'Recipe: Silk-threaded Trousers'),
(14370, 197572, 'Recipe: Mystic''s Woolies'),
(2982, 197573, 'Recipe: Seer''s Pants'),
(3563, 197574, 'Recipe: Seafarer''s Pantaloons'),
(4434, 197575, 'Recipe: Scarecrow Trousers'),
(4316, 197576, 'Recipe: Heavy Woolen Pants'),
(12987, 197577, 'Recipe: Darkweave Breeches'),
(10048, 197578, 'Recipe: Colorful Kilt'),
(4317, 197579, 'Recipe: Phoenix Pants'),
(3067, 197580, 'Recipe: Bright Pants'),
(3073, 197581, 'Recipe: Smoldering Pants'),
(6903, 197582, 'Recipe: Gaze Dreamer Pants'),
(7046, 197583, 'Recipe: Azure Silk Pants'),
(4723, 197584, 'Recipe: Humbert''s Pants'),
(14379, 197585, 'Recipe: Sanguine Trousers'),
(4037, 197586, 'Recipe: Silver-thread Pants'),
(14404, 197587, 'Recipe: Resilient Leggings'),
(2277, 197588, 'Recipe: Necromancer Leggings'),
(6405, 197589, 'Recipe: Nightsky Trousers'),
(14415, 197590, 'Recipe: Stonecloth Britches');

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
(14090, 197591, 'Recipe: Beaded Britches of the Whale'),
(14090, 197592, 'Recipe: Beaded Britches of the Eagle'),
(14090, 197593, 'Recipe: Beaded Britches of the Owl'),
(6267, 197594, 'Recipe: Disciple''s Pants of the Whale'),
(6267, 197595, 'Recipe: Disciple''s Pants of the Eagle'),
(6267, 197596, 'Recipe: Disciple''s Pants of the Owl'),
(9747, 197597, 'Recipe: Simple Britches of Intellect'),
(9747, 197598, 'Recipe: Simple Britches of the Whale'),
(9747, 197599, 'Recipe: Simple Britches of the Eagle'),
(14097, 197600, 'Recipe: Native Pants of the Whale'),
(14097, 197601, 'Recipe: Native Pants of the Eagle'),
(14097, 197602, 'Recipe: Native Pants of the Owl'),
(14119, 197603, 'Recipe: Aboriginal Loincloth of the Whale'),
(14119, 197604, 'Recipe: Aboriginal Loincloth of the Eagle'),
(14119, 197605, 'Recipe: Aboriginal Loincloth of the Owl'),
(6540, 197606, 'Recipe: Willow Pants of the Whale'),
(6540, 197607, 'Recipe: Willow Pants of the Eagle'),
(6540, 197608, 'Recipe: Willow Pants of the Owl'),
(14125, 197609, 'Recipe: Ritual Leggings of the Whale'),
(14125, 197610, 'Recipe: Ritual Leggings of the Eagle'),
(14125, 197611, 'Recipe: Ritual Leggings of the Owl'),
(14171, 197612, 'Recipe: Buccaneer''s Pants of the Whale'),
(14171, 197613, 'Recipe: Buccaneer''s Pants of the Eagle'),
(14171, 197614, 'Recipe: Buccaneer''s Pants of the Falcon'),
(6568, 197615, 'Recipe: Shimmering Trousers of Spirit'),
(6568, 197616, 'Recipe: Shimmering Trousers of the Whale'),
(6568, 197617, 'Recipe: Shimmering Trousers of the Eagle'),
(14165, 197618, 'Recipe: Pagan Britches of the Whale'),
(14165, 197619, 'Recipe: Pagan Britches of the Eagle'),
(14165, 197620, 'Recipe: Pagan Britches of the Owl'),
(9772, 197621, 'Recipe: Greenweave Leggings of Spirit'),
(9772, 197622, 'Recipe: Greenweave Leggings of the Eagle'),
(9772, 197623, 'Recipe: Greenweave Leggings of the Owl'),
(9797, 197624, 'Recipe: Ivycloth Pants of Spirit'),
(9797, 197625, 'Recipe: Ivycloth Pants of the Whale'),
(9797, 197626, 'Recipe: Ivycloth Pants of the Eagle'),
(14183, 197627, 'Recipe: Watcher''s Leggings of Spirit'),
(14183, 197628, 'Recipe: Watcher''s Leggings of the Whale'),
(14183, 197629, 'Recipe: Watcher''s Leggings of the Owl'),
(14193, 197630, 'Recipe: Raincaller Pants of the Whale'),
(14193, 197631, 'Recipe: Raincaller Pants of the Eagle'),
(14193, 197632, 'Recipe: Raincaller Pants of Holy Wrath'),
(6616, 197633, 'Recipe: Sage''s Pants of the Whale'),
(6616, 197634, 'Recipe: Sage''s Pants of the Eagle'),
(6616, 197635, 'Recipe: Sage''s Pants of the Falcon'),
(9825, 197636, 'Recipe: Durable Pants of Spirit'),
(9825, 197637, 'Recipe: Durable Pants of the Eagle'),
(9825, 197638, 'Recipe: Durable Pants of the Owl'),
(7368, 197639, 'Recipe: Elder''s Pants of Spirit'),
(7368, 197640, 'Recipe: Elder''s Pants of the Eagle'),
(7368, 197641, 'Recipe: Elder''s Pants of Healing'),
(14203, 197642, 'Recipe: Thistlefur Pants of Spirit'),
(14203, 197643, 'Recipe: Thistlefur Pants of the Owl'),
(14203, 197644, 'Recipe: Thistlefur Pants of the Falcon'),
(14207, 197645, 'Recipe: Vital Leggings of Spirit'),
(14207, 197646, 'Recipe: Vital Leggings of the Whale'),
(14207, 197647, 'Recipe: Vital Leggings of the Falcon'),
(9851, 197648, 'Recipe: Conjurer''s Breeches of the Whale'),
(9851, 197649, 'Recipe: Conjurer''s Breeches of the Owl'),
(9851, 197650, 'Recipe: Conjurer''s Breeches of the Falcon'),
(7431, 197651, 'Recipe: Twilight Pants of Holy Wrath'),
(7431, 197652, 'Recipe: Twilight Pants of the Owl'),
(7431, 197653, 'Recipe: Twilight Pants of the Falcon'),
(14224, 197654, 'Recipe: Geomancer''s Trousers of the Whale'),
(14224, 197655, 'Recipe: Geomancer''s Trousers of the Eagle'),
(14224, 197656, 'Recipe: Geomancer''s Trousers of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14090, 6267, 9747, 14097, 14119, 6540, 14125, 14171, 6568, 14165, 9772, 9797, 14183, 14193, 6616, 9825, 7368, 14203, 14207, 9851, 7431, 14224) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
