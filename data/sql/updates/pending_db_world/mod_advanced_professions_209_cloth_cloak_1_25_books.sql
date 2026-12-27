-- Книги эскизов Портного: плащи 1-25
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 1190 AND `stat_type1` = 7 AND `stat_value1` = 3;
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 5751 AND `stat_type1` = 3 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 5971 AND `stat_type2` = 3 AND `stat_value2` = 2;
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 4447 AND `stat_type1` = 3 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 6340 AND `stat_type2` = 7 AND `stat_value2` = 2;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1988040, 1988050, 1988110, 1988130, 1988160, 1988180, 1988220, 1988230, 1988250, 1988270, 1988300, 1988310, 1988320, 1988340, 1988380, 1988390, 1988400, 1988410, 1988430);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1988040, 198804, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Buckskin Cape'),
(1988040, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988040, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1988050, 198805, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Rathorian''s Cape'),
(1988050, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988050, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1988110, 198811, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Subterranean Cape'),
(1988110, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988110, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1988130, 198813, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Desperado Cape'),
(1988130, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988130, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1988160, 198816, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Firebane Cloak'),
(1988160, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988160, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1988180, 198818, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Rat Cloth Cloak'),
(1988180, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988180, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1988220, 198822, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Miner''s Cape'),
(1988220, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988220, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1988230, 198823, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Privateer''s Cape'),
(1988230, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988230, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1988230, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1988250, 198825, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Feyscale Cloak'),
(1988250, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988250, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(1988250, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1988270, 198827, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Regent''s Cloak'),
(1988270, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988270, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1988300, 198830, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Webwing Cloak'),
(1988300, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988300, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1988310, 198831, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Feathered Cape'),
(1988310, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988310, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1988310, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1988320, 198832, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wolfmaster Cape'),
(1988320, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988320, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1988340, 198834, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Amy''s Blanket'),
(1988340, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988340, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1988340, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1988380, 198838, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Hide of Lupos'),
(1988380, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988380, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1988390, 198839, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sporid Cape'),
(1988390, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988390, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1988400, 198840, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sentry Cloak'),
(1988400, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988400, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1988400, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1988410, 198841, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Cloak of Night'),
(1988410, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988410, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1988430, 198843, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Fenrus'' Hide'),
(1988430, 2997, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Woolen Cloth'),
(1988430, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1988430, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(1355, 198804, 'Recipe: Buckskin Cape'),
(5111, 198805, 'Recipe: Rathorian''s Cape'),
(14365, 198806, 'Recipe: Mystic''s Cape'),
(14724, 198807, 'Recipe: War Paint Cloak'),
(6378, 198808, 'Recipe: Seer''s Cape'),
(14563, 198809, 'Recipe: Prospector''s Cloak'),
(1930, 198810, 'Recipe: Stonemason Cloak'),
(14149, 198811, 'Recipe: Subterranean Cape'),
(5542, 198812, 'Recipe: Pearl-clasped Cloak'),
(2241, 198813, 'Recipe: Desperado Cape'),
(14745, 198814, 'Recipe: Hulking Cloak'),
(4311, 198815, 'Recipe: Heavy Woolen Cloak'),
(12979, 198816, 'Recipe: Firebane Cloak'),
(14571, 198817, 'Recipe: Bristlebark Cape'),
(2284, 198818, 'Recipe: Rat Cloth Cloak'),
(4771, 198819, 'Recipe: Harvest Cloak'),
(4701, 198820, 'Recipe: Inscribed Cloak'),
(4695, 198821, 'Recipe: Burnished Cloak'),
(5444, 198822, 'Recipe: Miner''s Cape'),
(6179, 198823, 'Recipe: Privateer''s Cape'),
(1190, 198824, 'Recipe: Overseer''s Cloak'),
(6632, 198825, 'Recipe: Feyscale Cloak'),
(4710, 198826, 'Recipe: Forest Cloak'),
(5969, 198827, 'Recipe: Regent''s Cloak'),
(6381, 198828, 'Recipe: Bright Cloak'),
(4706, 198829, 'Recipe: Lambent Scale Cloak'),
(5751, 198830, 'Recipe: Webwing Cloak'),
(5971, 198831, 'Recipe: Feathered Cape'),
(6314, 198832, 'Recipe: Wolfmaster Cape'),
(14752, 198833, 'Recipe: Slayer''s Cape'),
(13005, 198834, 'Recipe: Amy''s Blanket'),
(14582, 198835, 'Recipe: Dokebi Cape'),
(14400, 198836, 'Recipe: Resilient Cape'),
(14376, 198837, 'Recipe: Sanguine Cape'),
(3018, 198838, 'Recipe: Hide of Lupos'),
(6629, 198839, 'Recipe: Sporid Cape'),
(2059, 198840, 'Recipe: Sentry Cloak'),
(4447, 198841, 'Recipe: Cloak of Night'),
(4713, 198842, 'Recipe: Silver-thread Cloak'),
(6340, 198843, 'Recipe: Fenrus'' Hide'),
(4715, 198844, 'Recipe: Emblazoned Cloak'),
(4711, 198845, 'Recipe: Glimmering Cloak');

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
(6542, 198846, 'Recipe: Willow Cape of Spirit'),
(6542, 198847, 'Recipe: Willow Cape of the Whale'),
(6542, 198848, 'Recipe: Willow Cape of the Owl'),
(14123, 198849, 'Recipe: Ritual Cape of the Whale'),
(14123, 198850, 'Recipe: Ritual Cape of the Eagle'),
(14123, 198851, 'Recipe: Ritual Cape of the Owl'),
(15501, 198852, 'Recipe: Outrunner''s Cloak of the Whale'),
(15501, 198853, 'Recipe: Outrunner''s Cloak of the Eagle'),
(15501, 198854, 'Recipe: Outrunner''s Cloak of Healing'),
(14161, 198855, 'Recipe: Pagan Cape of the Whale'),
(14161, 198856, 'Recipe: Pagan Cape of the Eagle'),
(14161, 198857, 'Recipe: Pagan Cape of the Owl'),
(14167, 198858, 'Recipe: Buccaneer''s Cape of Spirit'),
(14167, 198859, 'Recipe: Buccaneer''s Cape of the Whale'),
(14167, 198860, 'Recipe: Buccaneer''s Cape of the Owl'),
(15508, 198861, 'Recipe: Grunt''s Cape of the Whale'),
(15508, 198862, 'Recipe: Grunt''s Cape of the Eagle'),
(15508, 198863, 'Recipe: Grunt''s Cape of Healing'),
(6585, 198864, 'Recipe: Scouting Cloak of the Whale'),
(6585, 198865, 'Recipe: Scouting Cloak of the Eagle'),
(6585, 198866, 'Recipe: Scouting Cloak of the Owl'),
(15309, 198867, 'Recipe: Feral Cloak of Intellect'),
(15309, 198868, 'Recipe: Feral Cloak of the Whale'),
(15309, 198869, 'Recipe: Feral Cloak of the Eagle'),
(9786, 198870, 'Recipe: Raider''s Cloak of the Whale'),
(9786, 198871, 'Recipe: Raider''s Cloak of the Eagle'),
(9786, 198872, 'Recipe: Raider''s Cloak of Healing'),
(9779, 198873, 'Recipe: Bandit Cloak of Spirit'),
(9779, 198874, 'Recipe: Bandit Cloak of the Eagle'),
(9779, 198875, 'Recipe: Bandit Cloak of the Owl'),
(15114, 198876, 'Recipe: Rigid Cape of Intellect'),
(15114, 198877, 'Recipe: Rigid Cape of the Eagle'),
(15114, 198878, 'Recipe: Rigid Cape of the Owl'),
(6575, 198879, 'Recipe: Defender Cloak of the Whale'),
(6575, 198880, 'Recipe: Defender Cloak of the Eagle'),
(6575, 198881, 'Recipe: Defender Cloak of Healing'),
(9770, 198882, 'Recipe: Greenweave Cloak of Spirit'),
(9770, 198883, 'Recipe: Greenweave Cloak of the Whale'),
(9770, 198884, 'Recipe: Greenweave Cloak of the Owl'),
(6564, 198885, 'Recipe: Shimmering Cloak of Spirit'),
(6564, 198886, 'Recipe: Shimmering Cloak of the Whale'),
(6564, 198887, 'Recipe: Shimmering Cloak of the Owl'),
(9812, 198888, 'Recipe: Fortified Cloak of the Whale'),
(9812, 198889, 'Recipe: Fortified Cloak of the Eagle'),
(9812, 198890, 'Recipe: Fortified Cloak of Stamina'),
(15519, 198891, 'Recipe: Spiked Chain Cloak of the Whale'),
(15519, 198892, 'Recipe: Spiked Chain Cloak of the Eagle'),
(15519, 198893, 'Recipe: Spiked Chain Cloak of Healing'),
(9805, 198894, 'Recipe: Superior Cloak of the Wolf'),
(9805, 198895, 'Recipe: Superior Cloak of the Eagle'),
(9805, 198896, 'Recipe: Superior Cloak of the Falcon'),
(9794, 198897, 'Recipe: Ivycloth Cloak of the Whale'),
(9794, 198898, 'Recipe: Ivycloth Cloak of the Eagle'),
(9794, 198899, 'Recipe: Ivycloth Cloak of the Owl'),
(15124, 198900, 'Recipe: Robust Cloak of the Wolf'),
(15124, 198901, 'Recipe: Robust Cloak of the Owl'),
(15124, 198902, 'Recipe: Robust Cloak of the Falcon'),
(15340, 198903, 'Recipe: Pathfinder Cloak of the Wolf'),
(15340, 198904, 'Recipe: Pathfinder Cloak of the Whale'),
(15340, 198905, 'Recipe: Pathfinder Cloak of the Eagle'),
(15537, 198906, 'Recipe: Wicked Chain Cloak of the Whale'),
(15537, 198907, 'Recipe: Wicked Chain Cloak of the Eagle'),
(15537, 198908, 'Recipe: Wicked Chain Cloak of Stamina'),
(9831, 198909, 'Recipe: Scaled Cloak of Spirit'),
(9831, 198910, 'Recipe: Scaled Cloak of Intellect'),
(9831, 198911, 'Recipe: Scaled Cloak of the Owl'),
(9838, 198912, 'Recipe: Banded Cloak of the Whale'),
(9838, 198913, 'Recipe: Banded Cloak of the Eagle'),
(9838, 198914, 'Recipe: Banded Cloak of Healing'),
(15333, 198915, 'Recipe: Wrangler''s Cloak of the Wolf'),
(15333, 198916, 'Recipe: Wrangler''s Cloak of the Eagle'),
(15333, 198917, 'Recipe: Wrangler''s Cloak of the Falcon'),
(14179, 198918, 'Recipe: Watcher''s Cape of Spirit'),
(14179, 198919, 'Recipe: Watcher''s Cape of the Whale'),
(14179, 198920, 'Recipe: Watcher''s Cape of the Owl'),
(15526, 198921, 'Recipe: Sentry''s Cape of the Whale'),
(15526, 198922, 'Recipe: Sentry''s Cape of the Eagle'),
(15526, 198923, 'Recipe: Sentry''s Cape of Stamina'),
(6593, 198924, 'Recipe: Battleforge Cloak of the Whale'),
(6593, 198925, 'Recipe: Battleforge Cloak of the Eagle'),
(6593, 198926, 'Recipe: Battleforge Cloak of Healing'),
(6604, 198927, 'Recipe: Dervish Cape of the Wolf'),
(6604, 198928, 'Recipe: Dervish Cape of the Owl'),
(6604, 198929, 'Recipe: Dervish Cape of the Falcon'),
(14188, 198930, 'Recipe: Raincaller Cloak of the Whale'),
(14188, 198931, 'Recipe: Raincaller Cloak of the Eagle'),
(14188, 198932, 'Recipe: Raincaller Cloak of the Owl'),
(6614, 198933, 'Recipe: Sage''s Cloak of Spirit'),
(6614, 198934, 'Recipe: Sage''s Cloak of Intellect'),
(6614, 198935, 'Recipe: Sage''s Cloak of the Owl'),
(9822, 198936, 'Recipe: Durable Cape of Spirit'),
(9822, 198937, 'Recipe: Durable Cape of Intellect'),
(9822, 198938, 'Recipe: Durable Cape of the Owl'),
(15547, 198939, 'Recipe: Thick Scale Cloak of the Whale'),
(15547, 198940, 'Recipe: Thick Scale Cloak of the Eagle'),
(15547, 198941, 'Recipe: Thick Scale Cloak of Stamina');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (6542, 14123, 15501, 14161, 14167, 15508, 6585, 15309, 9786, 9779, 15114, 6575, 9770, 6564, 9812, 15519, 9805, 9794, 15124, 15340, 15537, 9831, 9838, 15333, 14179, 15526, 6593, 6604, 14188, 6614, 9822, 15547) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
