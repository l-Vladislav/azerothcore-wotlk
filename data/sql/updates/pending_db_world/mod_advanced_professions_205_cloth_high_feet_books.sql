-- Книги эскизов Портного: ткань 36+, сапоги
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 4047 AND `stat_type1` = 7 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 4047 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value3` = 11 WHERE `entry` = 14428 AND `stat_type3` = 6 AND `stat_value3` = 12;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 10026 AND `stat_type2` = 5 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 5 WHERE `entry` = 8107 AND `stat_type2` = 5 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 10031 AND `stat_type1` = 6 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 14438 AND `stat_type1` = 7 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 10039 AND `stat_type1` = 7 AND `stat_value1` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1986260, 1986420, 1986440, 1986460, 1986490, 1986500);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1986260, 198626, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Furen''s Boots'),
(1986260, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1986260, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1986420, 198642, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Riptide Shoes'),
(1986420, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1986420, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1986420, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1986440, 198644, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wolfrunner Shoes'),
(1986440, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1986440, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1986460, 198646, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Fangdrip Runners'),
(1986460, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1986460, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1986490, 198649, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Snowblind Shoes'),
(1986490, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1986490, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1986490, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1986500, 198650, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Mendicant''s Slippers'),
(1986500, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1986500, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1986500, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1986500, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4047, 198625, 'Recipe: Mistscape Boots'),
(13100, 198626, 'Recipe: Furen''s Boots'),
(14428, 198627, 'Recipe: Windchaser Footpads'),
(7189, 198628, 'Recipe: Goblin Rocket Boots'),
(10724, 198629, 'Recipe: Gnomish Rocket Boots'),
(10026, 198630, 'Recipe: Black Mageweave Boots'),
(8107, 198631, 'Recipe: Hibernal Boots'),
(10031, 198632, 'Recipe: Shadoweave Boots'),
(14438, 198633, 'Recipe: Venomshroud Boots'),
(10044, 198634, 'Recipe: Cindercloth Boots'),
(10039, 198635, 'Recipe: Stormcloth Boots'),
(8246, 198636, 'Recipe: Imperial Red Boots'),
(14447, 198637, 'Recipe: Highborne Footpads'),
(13864, 198638, 'Recipe: Runecloth Boots'),
(15802, 198639, 'Recipe: Mooncloth Boots'),
(8284, 198640, 'Recipe: Arcane Boots'),
(14108, 198641, 'Recipe: Felcloth Boots'),
(18307, 198642, 'Recipe: Riptide Shoes'),
(19056, 198643, 'Recipe: Argent Boots'),
(13101, 198644, 'Recipe: Wolfrunner Shoes'),
(14458, 198645, 'Recipe: Elunarian Boots'),
(13530, 198646, 'Recipe: Fangdrip Runners'),
(20537, 198647, 'Recipe: Runed Stygian Boots'),
(19684, 198648, 'Recipe: Bloodvine Boots'),
(19131, 198649, 'Recipe: Snowblind Shoes'),
(20631, 198650, 'Recipe: Mendicant''s Slippers');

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
(9876, 198651, 'Recipe: Sorcerer Slippers of the Whale'),
(9876, 198652, 'Recipe: Sorcerer Slippers of the Eagle'),
(9876, 198653, 'Recipe: Sorcerer Slippers of the Owl'),
(7472, 198654, 'Recipe: Regal Boots of the Eagle'),
(7472, 198655, 'Recipe: Regal Boots of the Owl'),
(7472, 198656, 'Recipe: Regal Boots of the Falcon'),
(14238, 198657, 'Recipe: Darkmist Boots of Spirit'),
(14238, 198658, 'Recipe: Darkmist Boots of the Eagle'),
(14238, 198659, 'Recipe: Darkmist Boots of the Owl'),
(14250, 198660, 'Recipe: Lunar Slippers of Spirit'),
(14250, 198661, 'Recipe: Lunar Slippers of the Whale'),
(14250, 198662, 'Recipe: Lunar Slippers of the Falcon'),
(9907, 198663, 'Recipe: Royal Boots of Spirit'),
(9907, 198664, 'Recipe: Royal Boots of the Whale'),
(9907, 198665, 'Recipe: Royal Boots of the Eagle'),
(7522, 198666, 'Recipe: Gossamer Boots of Spirit'),
(7522, 198667, 'Recipe: Gossamer Boots of the Whale'),
(7522, 198668, 'Recipe: Gossamer Boots of the Owl'),
(14259, 198669, 'Recipe: Bloodwoven Boots of Spirit'),
(14259, 198670, 'Recipe: Bloodwoven Boots of the Whale'),
(14259, 198671, 'Recipe: Bloodwoven Boots of the Eagle'),
(14269, 198672, 'Recipe: Gaea''s Slippers of the Eagle'),
(14269, 198673, 'Recipe: Gaea''s Slippers of the Owl'),
(14269, 198674, 'Recipe: Gaea''s Slippers of the Falcon'),
(9936, 198675, 'Recipe: Abjurer''s Boots of Spirit'),
(9936, 198676, 'Recipe: Abjurer''s Boots of the Whale'),
(9936, 198677, 'Recipe: Abjurer''s Boots of the Eagle'),
(10058, 198678, 'Recipe: Duskwoven Sandals of Spirit'),
(10058, 198679, 'Recipe: Duskwoven Sandals of the Owl'),
(10058, 198680, 'Recipe: Duskwoven Sandals of the Falcon'),
(14285, 198681, 'Recipe: Opulent Boots of Spirit'),
(14285, 198682, 'Recipe: Opulent Boots of the Whale'),
(14285, 198683, 'Recipe: Opulent Boots of Stamina'),
(14290, 198684, 'Recipe: Arachnidian Footpads of Spirit'),
(14290, 198685, 'Recipe: Arachnidian Footpads of Arcane Wrath'),
(14290, 198686, 'Recipe: Arachnidian Footpads of Stamina'),
(10179, 198687, 'Recipe: Mystical Boots of Spirit'),
(10179, 198688, 'Recipe: Mystical Boots of the Eagle'),
(10179, 198689, 'Recipe: Mystical Boots of the Falcon'),
(14299, 198690, 'Recipe: Bonecaster''s Boots of the Whale'),
(14299, 198691, 'Recipe: Bonecaster''s Boots of Stamina'),
(14299, 198692, 'Recipe: Bonecaster''s Boots of the Falcon'),
(10095, 198693, 'Recipe: Councillor''s Boots of Spirit'),
(10095, 198694, 'Recipe: Councillor''s Boots of the Eagle'),
(10095, 198695, 'Recipe: Councillor''s Boots of the Owl'),
(14310, 198696, 'Recipe: Celestial Slippers of the Whale'),
(14310, 198697, 'Recipe: Celestial Slippers of the Eagle'),
(14310, 198698, 'Recipe: Celestial Slippers of the Owl'),
(10211, 198699, 'Recipe: Elegant Boots of the Whale'),
(10211, 198700, 'Recipe: Elegant Boots of the Eagle'),
(10211, 198701, 'Recipe: Elegant Boots of the Owl'),
(14319, 198702, 'Recipe: Resplendent Boots of the Whale'),
(14319, 198703, 'Recipe: Resplendent Boots of the Owl'),
(14319, 198704, 'Recipe: Resplendent Boots of the Falcon'),
(20652, 198705, 'Recipe: Abyssal Cloth Slippers of Restoration'),
(20652, 198706, 'Recipe: Abyssal Cloth Slippers of Sorcery'),
(10137, 198707, 'Recipe: High Councillor''s Boots of Spirit'),
(10137, 198708, 'Recipe: High Councillor''s Boots of the Whale'),
(10137, 198709, 'Recipe: High Councillor''s Boots of the Eagle'),
(14329, 198710, 'Recipe: Eternal Boots of Intellect'),
(14329, 198711, 'Recipe: Eternal Boots of the Eagle'),
(14329, 198712, 'Recipe: Eternal Boots of the Owl'),
(10247, 198713, 'Recipe: Master''s Boots of the Wolf'),
(10247, 198714, 'Recipe: Master''s Boots of Intellect'),
(10247, 198715, 'Recipe: Master''s Boots of the Whale');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9876, 7472, 14238, 14250, 9907, 7522, 14259, 14269, 9936, 10058, 14285, 14290, 10179, 14299, 10095, 14310, 10211, 14319, 20652, 10137, 14329, 10247) AND `Reference` = 0;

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
