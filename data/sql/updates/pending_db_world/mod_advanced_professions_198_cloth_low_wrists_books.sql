-- Книги эскизов Портного: ткань 1-35, наручи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 4036 AND `stat_type1` = 5 AND `stat_value1` = 5;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1977400, 1977460, 1977480);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1977400, 197740, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Crystalline Cuffs'),
(1977400, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1977400, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1977400, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1977460, 197746, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Glowing Magical Bracelets'),
(1977460, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1977460, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1977460, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1977480, 197748, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Spidertank Oilrag'),
(1977480, 4305, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Silk Cloth'),
(1977480, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1977480, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3645, 197738, 'Recipe: Seer''s Cuffs'),
(14366, 197739, 'Recipe: Mystic''s Bracelets'),
(14148, 197740, 'Recipe: Crystalline Cuffs'),
(3647, 197741, 'Recipe: Bright Bracers'),
(14375, 197742, 'Recipe: Sanguine Cuffs'),
(4036, 197743, 'Recipe: Silver-thread Cuffs'),
(1351, 197744, 'Recipe: Fingerbone Bracers'),
(14402, 197745, 'Recipe: Resilient Bands'),
(13106, 197746, 'Recipe: Glowing Magical Bracelets'),
(6407, 197747, 'Recipe: Nightsky Wristbands'),
(9448, 197748, 'Recipe: Spidertank Oilrag'),
(14416, 197749, 'Recipe: Stonecloth Bindings'),
(4043, 197750, 'Recipe: Aurora Bracers'),
(14419, 197751, 'Recipe: Silksand Bracers');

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
(6543, 197752, 'Recipe: Willow Bracers of Intellect'),
(6543, 197753, 'Recipe: Willow Bracers of the Whale'),
(6543, 197754, 'Recipe: Willow Bracers of the Eagle'),
(14122, 197755, 'Recipe: Ritual Bands of Spirit'),
(14122, 197756, 'Recipe: Ritual Bands of the Whale'),
(14122, 197757, 'Recipe: Ritual Bands of the Eagle'),
(14160, 197758, 'Recipe: Pagan Bands of Spirit'),
(14160, 197759, 'Recipe: Pagan Bands of the Eagle'),
(14160, 197760, 'Recipe: Pagan Bands of the Owl'),
(14166, 197761, 'Recipe: Buccaneer''s Bracers of the Whale'),
(14166, 197762, 'Recipe: Buccaneer''s Bracers of the Eagle'),
(14166, 197763, 'Recipe: Buccaneer''s Bracers of the Owl'),
(6563, 197764, 'Recipe: Shimmering Bracers of the Whale'),
(6563, 197765, 'Recipe: Shimmering Bracers of the Eagle'),
(6563, 197766, 'Recipe: Shimmering Bracers of the Owl'),
(9768, 197767, 'Recipe: Greenweave Bracers of Intellect'),
(9768, 197768, 'Recipe: Greenweave Bracers of the Whale'),
(9768, 197769, 'Recipe: Greenweave Bracers of the Owl'),
(9793, 197770, 'Recipe: Ivycloth Bracelets of the Whale'),
(9793, 197771, 'Recipe: Ivycloth Bracelets of the Eagle'),
(9793, 197772, 'Recipe: Ivycloth Bracelets of the Owl'),
(14177, 197773, 'Recipe: Watcher''s Cuffs of Intellect'),
(14177, 197774, 'Recipe: Watcher''s Cuffs of the Eagle'),
(14177, 197775, 'Recipe: Watcher''s Cuffs of the Owl'),
(6613, 197776, 'Recipe: Sage''s Bracers of Spirit'),
(6613, 197777, 'Recipe: Sage''s Bracers of Intellect'),
(6613, 197778, 'Recipe: Sage''s Bracers of the Whale'),
(14187, 197779, 'Recipe: Raincaller Cuffs of Spirit'),
(14187, 197780, 'Recipe: Raincaller Cuffs of the Whale'),
(14187, 197781, 'Recipe: Raincaller Cuffs of the Eagle'),
(9821, 197782, 'Recipe: Durable Bracers of the Whale'),
(9821, 197783, 'Recipe: Durable Bracers of the Eagle'),
(9821, 197784, 'Recipe: Durable Bracers of the Owl'),
(14197, 197785, 'Recipe: Thistlefur Bands of Spirit'),
(14197, 197786, 'Recipe: Thistlefur Bands of the Whale'),
(14197, 197787, 'Recipe: Thistlefur Bands of the Eagle'),
(7355, 197788, 'Recipe: Elder''s Bracers of Spirit'),
(7355, 197789, 'Recipe: Elder''s Bracers of Intellect'),
(7355, 197790, 'Recipe: Elder''s Bracers of Frozen Wrath'),
(14206, 197791, 'Recipe: Vital Bracelets of Spirit'),
(14206, 197792, 'Recipe: Vital Bracelets of Intellect'),
(14206, 197793, 'Recipe: Vital Bracelets of Stamina'),
(9846, 197794, 'Recipe: Conjurer''s Bracers of Spirit'),
(9846, 197795, 'Recipe: Conjurer''s Bracers of Healing'),
(9846, 197796, 'Recipe: Conjurer''s Bracers of the Owl'),
(14221, 197797, 'Recipe: Geomancer''s Bracers of Intellect'),
(14221, 197798, 'Recipe: Geomancer''s Bracers of the Whale'),
(14221, 197799, 'Recipe: Geomancer''s Bracers of the Eagle'),
(7437, 197800, 'Recipe: Twilight Cuffs of Intellect'),
(7437, 197801, 'Recipe: Twilight Cuffs of the Whale'),
(7437, 197802, 'Recipe: Twilight Cuffs of the Eagle'),
(14226, 197803, 'Recipe: Embersilk Bracelets of the Whale'),
(14226, 197804, 'Recipe: Embersilk Bracelets of Frozen Wrath'),
(14226, 197805, 'Recipe: Embersilk Bracelets of Healing'),
(9879, 197806, 'Recipe: Sorcerer Bracelets of Spirit'),
(9879, 197807, 'Recipe: Sorcerer Bracelets of the Whale'),
(9879, 197808, 'Recipe: Sorcerer Bracelets of Shadow Wrath');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (6543, 14122, 14160, 14166, 6563, 9768, 9793, 14177, 6613, 14187, 9821, 14197, 7355, 14206, 9846, 14221, 7437, 14226, 9879) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
