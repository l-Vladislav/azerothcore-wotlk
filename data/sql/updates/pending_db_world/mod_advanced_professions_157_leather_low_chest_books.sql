-- Книги эскизов Кожевника: кожа 1-35, нагрудник
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 3000 AND `stat_type1` = 7 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 4861 AND `stat_type1` = 3 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 17922 AND `stat_type1` = 5 AND `stat_value1` = 1;
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 6396 AND `stat_type2` = 7 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value3` = 2 WHERE `entry` = 6396 AND `stat_type3` = 6 AND `stat_value3` = 6;
UPDATE `item_template` SET `stat_value1` = 14 WHERE `entry` = 13110 AND `stat_type1` = 3 AND `stat_value1` = 17;
UPDATE `item_template` SET `stat_value2` = 1 WHERE `entry` = 13110 AND `stat_type2` = 6 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value3` = 5 WHERE `entry` = 13110 AND `stat_type3` = 7 AND `stat_value3` = 6;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1946540, 1946550, 1946560, 1946570, 1946610, 1946720, 1946730, 1946740, 1946870);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1946540, 194654, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Brood Mother Carapace'),
(1946540, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1946540, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1946550, 194655, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sleek Feathered Tunic'),
(1946550, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1946550, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1946560, 194656, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Lionfur Armor'),
(1946560, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1946560, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1946570, 194657, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Burnt Leather Vest'),
(1946570, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1946570, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1946610, 194661, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Tribal Vest'),
(1946610, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1946610, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1946720, 194672, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Loch Croc Hide Vest'),
(1946720, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1946720, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1946730, 194673, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Starsight Tunic'),
(1946730, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1946730, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1946740, 194674, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Armor of the Fang'),
(1946740, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1946740, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1946870, 194687, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wolffear Harness'),
(1946870, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1946870, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1946870, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3000, 194654, 'Recipe: Brood Mother Carapace'),
(4861, 194655, 'Recipe: Sleek Feathered Tunic'),
(17922, 194656, 'Recipe: Lionfur Armor'),
(2961, 194657, 'Recipe: Burnt Leather Vest'),
(2300, 194658, 'Recipe: Embossed Leather Vest'),
(821, 194659, 'Recipe: Riverpaw Leather Vest'),
(2087, 194660, 'Recipe: Hard Crawler Carapace'),
(3288, 194661, 'Recipe: Tribal Vest'),
(1211, 194662, 'Recipe: Gnoll War Harness'),
(2973, 194663, 'Recipe: Hunting Tunic'),
(4243, 194664, 'Recipe: Fine Leather Tunic'),
(3313, 194665, 'Recipe: Ceremonial Leather Harness'),
(6709, 194666, 'Recipe: Moonglow Vest'),
(5781, 194667, 'Recipe: Murloc Scale Breastplate'),
(2317, 194668, 'Recipe: Dark Leather Tunic'),
(4244, 194669, 'Recipe: Hillman''s Leather Vest'),
(20575, 194670, 'Recipe: Black Whelp Tunic'),
(2985, 194671, 'Recipe: Inscribed Leather Breastplate'),
(6197, 194672, 'Recipe: Loch Croc Hide Vest'),
(12988, 194673, 'Recipe: Starsight Tunic'),
(6473, 194674, 'Recipe: Armor of the Fang'),
(14562, 194675, 'Recipe: Prospector''s Chestpiece'),
(3055, 194676, 'Recipe: Forest Leather Chestpiece'),
(14570, 194677, 'Recipe: Bristlebark Blouse'),
(4255, 194678, 'Recipe: Green Leather Armor'),
(6396, 194679, 'Recipe: Emblazoned Chestpiece'),
(4455, 194680, 'Recipe: Raptor Hide Harness'),
(14581, 194681, 'Recipe: Dokebi Chestguard'),
(5782, 194682, 'Recipe: Thick Murloc Armor'),
(4256, 194683, 'Recipe: Guardian Armor'),
(7374, 194684, 'Recipe: Dusky Leather Armor'),
(7375, 194685, 'Recipe: Green Whelp Armor'),
(4057, 194686, 'Recipe: Insignia Chestguard'),
(13110, 194687, 'Recipe: Wolffear Harness');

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
(15010, 194688, 'Recipe: Primal Wraps of Intellect'),
(15010, 194689, 'Recipe: Primal Wraps of the Monkey'),
(15010, 194690, 'Recipe: Primal Wraps of the Owl'),
(6268, 194691, 'Recipe: Pioneer Tunic of Spirit'),
(6268, 194692, 'Recipe: Pioneer Tunic of the Whale'),
(6268, 194693, 'Recipe: Pioneer Tunic of the Eagle'),
(9757, 194694, 'Recipe: Gypsy Tunic of the Wolf'),
(9757, 194695, 'Recipe: Gypsy Tunic of the Monkey'),
(9757, 194696, 'Recipe: Gypsy Tunic of the Eagle'),
(15304, 194697, 'Recipe: Grizzly Jerkin of the Whale'),
(15304, 194698, 'Recipe: Grizzly Jerkin of the Eagle'),
(15304, 194699, 'Recipe: Grizzly Jerkin of the Falcon'),
(6552, 194700, 'Recipe: Bard''s Tunic of the Wolf'),
(6552, 194701, 'Recipe: Bard''s Tunic of the Monkey'),
(6552, 194702, 'Recipe: Bard''s Tunic of Stamina'),
(15018, 194703, 'Recipe: Lupine Vest of Spirit'),
(15018, 194704, 'Recipe: Lupine Vest of Intellect'),
(15018, 194705, 'Recipe: Lupine Vest of Stamina'),
(15311, 194706, 'Recipe: Feral Harness of the Monkey'),
(15311, 194707, 'Recipe: Feral Harness of the Falcon'),
(15311, 194708, 'Recipe: Feral Harness of the Tiger'),
(9782, 194709, 'Recipe: Bandit Jerkin of the Wolf'),
(9782, 194710, 'Recipe: Bandit Jerkin of Intellect'),
(9782, 194711, 'Recipe: Bandit Jerkin of Agility'),
(6584, 194712, 'Recipe: Scouting Tunic of Intellect'),
(6584, 194713, 'Recipe: Scouting Tunic of the Whale'),
(6584, 194714, 'Recipe: Scouting Tunic of Agility'),
(15118, 194715, 'Recipe: Rigid Tunic of Spirit'),
(15118, 194716, 'Recipe: Rigid Tunic of Stamina'),
(15118, 194717, 'Recipe: Rigid Tunic of the Owl'),
(9809, 194718, 'Recipe: Superior Tunic of Spirit'),
(9809, 194719, 'Recipe: Superior Tunic of the Owl'),
(9809, 194720, 'Recipe: Superior Tunic of the Tiger'),
(15337, 194721, 'Recipe: Wrangler''s Wraps of the Eagle'),
(15337, 194722, 'Recipe: Wrangler''s Wraps of Stamina'),
(15337, 194723, 'Recipe: Wrangler''s Wraps of the Tiger'),
(6603, 194724, 'Recipe: Dervish Tunic of the Eagle'),
(6603, 194725, 'Recipe: Dervish Tunic of the Falcon'),
(6603, 194726, 'Recipe: Dervish Tunic of the Tiger'),
(15128, 194727, 'Recipe: Robust Tunic of the Wolf'),
(15128, 194728, 'Recipe: Robust Tunic of Spirit'),
(15128, 194729, 'Recipe: Robust Tunic of the Eagle'),
(15346, 194730, 'Recipe: Pathfinder Vest of the Wolf'),
(15346, 194731, 'Recipe: Pathfinder Vest of the Owl'),
(15346, 194732, 'Recipe: Pathfinder Vest of the Falcon'),
(9835, 194733, 'Recipe: Scaled Leather Tunic of the Whale'),
(9835, 194734, 'Recipe: Scaled Leather Tunic of Agility'),
(9835, 194735, 'Recipe: Scaled Leather Tunic of the Monkey'),
(15130, 194736, 'Recipe: Cutthroat''s Vest of the Whale'),
(15130, 194737, 'Recipe: Cutthroat''s Vest of Agility'),
(15130, 194738, 'Recipe: Cutthroat''s Vest of the Monkey'),
(7407, 194739, 'Recipe: Infiltrator Armor of Spirit'),
(7407, 194740, 'Recipe: Infiltrator Armor of Intellect'),
(7407, 194741, 'Recipe: Infiltrator Armor of the Falcon'),
(15356, 194742, 'Recipe: Headhunter''s Armor of Spirit'),
(15356, 194743, 'Recipe: Headhunter''s Armor of Intellect'),
(15356, 194744, 'Recipe: Headhunter''s Armor of the Owl'),
(15144, 194745, 'Recipe: Ghostwalker Rags of Intellect'),
(15144, 194746, 'Recipe: Ghostwalker Rags of Agility'),
(15144, 194747, 'Recipe: Ghostwalker Rags of the Eagle'),
(9854, 194748, 'Recipe: Archer''s Jerkin of Intellect'),
(9854, 194749, 'Recipe: Archer''s Jerkin of Stamina'),
(9854, 194750, 'Recipe: Archer''s Jerkin of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15010, 6268, 9757, 15304, 6552, 15018, 15311, 9782, 6584, 15118, 9809, 15337, 6603, 15128, 15346, 9835, 15130, 7407, 15356, 15144, 9854) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
