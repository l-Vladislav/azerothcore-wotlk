-- Книги эскизов Наложения чар: сферы, основы ilvl 10-30
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value3` = 4 WHERE `entry` = 15962 AND `stat_type3` = 5 AND `stat_value3` = 6;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 15962 AND `stat_type1` = 3 AND `stat_value1` = 1;

-- Таблица ссылок книги (номер книги × 10): книга, пыль основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (2101130, 2101150, 2101180, 2101190, 2101210, 2101270, 2101310);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(2101130, 210113, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Journeyman''s Stave'),
(2101130, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2101130, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(2101150, 210115, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Runic Cane'),
(2101150, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2101150, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(2101180, 210118, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Eerie Stable Lantern'),
(2101180, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2101180, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(2101190, 210119, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Pulsating Hydra Heart'),
(2101190, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2101190, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(2101190, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(2101210, 210121, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Antipodean Rod'),
(2101210, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2101210, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(2101210, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(2101270, 210127, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Orb of Mistmantle'),
(2101270, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2101270, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(2101310, 210131, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Rod of Molten Fire'),
(2101310, 11083, 0, 33.3333, 0, 1, 1, 1, 1, 'Soul Dust'),
(2101310, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(2101310, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(15925, 210113, 'Recipe: Journeyman''s Stave'),
(15944, 210114, 'Recipe: Ancestral Orb'),
(7559, 210115, 'Recipe: Runic Cane'),
(15926, 210116, 'Recipe: Spellbinder Orb'),
(15945, 210117, 'Recipe: Runic Stave'),
(6341, 210118, 'Recipe: Eerie Stable Lantern'),
(5183, 210119, 'Recipe: Pulsating Hydra Heart'),
(7608, 210120, 'Recipe: Seer''s Fine Stein'),
(2879, 210121, 'Recipe: Antipodean Rod'),
(43515, 210122, 'Recipe: Mystic Tome'),
(15946, 210123, 'Recipe: Mystic''s Sphere'),
(43654, 210124, 'Recipe: Tome of the Dawn'),
(43655, 210125, 'Recipe: Book of Survival'),
(15927, 210126, 'Recipe: Bright Sphere'),
(13031, 210127, 'Recipe: Orb of Mistmantle'),
(15947, 210128, 'Recipe: Sanguine Star'),
(15928, 210129, 'Recipe: Silver-thread Rod'),
(15962, 210130, 'Recipe: Satyr''s Rod'),
(2565, 210131, 'Recipe: Rod of Molten Fire'),
(43656, 210132, 'Recipe: Tome of Kings'),
(43657, 210133, 'Recipe: Royal Guide of Escape Routes');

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
(15969, 210134, 'Recipe: Beaded Orb of Spirit'),
(15969, 210135, 'Recipe: Beaded Orb of Intellect'),
(15969, 210136, 'Recipe: Beaded Orb of the Whale'),
(15932, 210137, 'Recipe: Disciple''s Stein of the Whale'),
(15932, 210138, 'Recipe: Disciple''s Stein of the Eagle'),
(15932, 210139, 'Recipe: Disciple''s Stein of the Owl'),
(15933, 210140, 'Recipe: Simple Branch of Spirit'),
(15933, 210141, 'Recipe: Simple Branch of the Whale'),
(15933, 210142, 'Recipe: Simple Branch of the Owl'),
(15970, 210143, 'Recipe: Native Branch of Spirit'),
(15970, 210144, 'Recipe: Native Branch of Intellect'),
(15970, 210145, 'Recipe: Native Branch of the Eagle'),
(7554, 210146, 'Recipe: Willow Branch of Intellect'),
(7554, 210147, 'Recipe: Willow Branch of the Eagle'),
(7554, 210148, 'Recipe: Willow Branch of the Owl'),
(15971, 210149, 'Recipe: Aboriginal Rod of Spirit'),
(15971, 210150, 'Recipe: Aboriginal Rod of the Whale'),
(15971, 210151, 'Recipe: Aboriginal Rod of the Eagle'),
(15912, 210152, 'Recipe: Buccaneer''s Orb of Spirit'),
(15912, 210153, 'Recipe: Buccaneer''s Orb of the Whale'),
(15912, 210154, 'Recipe: Buccaneer''s Orb of the Eagle'),
(15972, 210155, 'Recipe: Ritual Stein of the Whale'),
(15972, 210156, 'Recipe: Ritual Stein of the Eagle'),
(15972, 210157, 'Recipe: Ritual Stein of the Owl'),
(7558, 210158, 'Recipe: Shimmering Stave of Spirit'),
(7558, 210159, 'Recipe: Shimmering Stave of the Whale'),
(7558, 210160, 'Recipe: Shimmering Stave of the Owl'),
(15974, 210161, 'Recipe: Pagan Rod of the Whale'),
(15974, 210162, 'Recipe: Pagan Rod of the Eagle'),
(15974, 210163, 'Recipe: Pagan Rod of the Owl'),
(9769, 210164, 'Recipe: Greenweave Branch of Spirit'),
(9769, 210165, 'Recipe: Greenweave Branch of Intellect'),
(9769, 210166, 'Recipe: Greenweave Branch of the Whale'),
(9800, 210167, 'Recipe: Ivy Orb of Spirit'),
(9800, 210168, 'Recipe: Ivy Orb of Intellect'),
(9800, 210169, 'Recipe: Ivy Orb of the Eagle'),
(15973, 210170, 'Recipe: Watcher''s Star of the Whale'),
(15973, 210171, 'Recipe: Watcher''s Star of the Eagle'),
(15973, 210172, 'Recipe: Watcher''s Star of the Owl'),
(15975, 210173, 'Recipe: Raincaller Scepter of Spirit'),
(15975, 210174, 'Recipe: Raincaller Scepter of Intellect'),
(15975, 210175, 'Recipe: Raincaller Scepter of the Eagle'),
(15934, 210176, 'Recipe: Sage''s Stave of Spirit'),
(15934, 210177, 'Recipe: Sage''s Stave of Intellect'),
(15934, 210178, 'Recipe: Sage''s Stave of the Eagle'),
(15935, 210179, 'Recipe: Durable Rod of Spirit'),
(15935, 210180, 'Recipe: Durable Rod of Intellect'),
(15935, 210181, 'Recipe: Durable Rod of the Whale'),
(7609, 210182, 'Recipe: Elder''s Amber Stave of Spirit'),
(7609, 210183, 'Recipe: Elder''s Amber Stave of Intellect'),
(7609, 210184, 'Recipe: Elder''s Amber Stave of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15969, 15932, 15933, 15970, 7554, 15971, 15912, 15972, 7558, 15974, 9769, 9800, 15973, 15975, 15934, 15935, 7609) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;

-- Предметы начертания: книги эскизов продают учителя наложения чар и начертания, обучение начертанию не меняется.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 129 WHERE `entry` IN (30706, 30709, 30710, 30711, 30713, 30715, 30716, 30717);
DELETE FROM `npc_vendor` WHERE `item` IN (210122, 210124, 210125, 210132, 210133);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`) VALUES
(1317, 0, 210122, 0, 0, 0, 0),
(3011, 0, 210122, 0, 0, 0, 0),
(3345, 0, 210122, 0, 0, 0, 0),
(4213, 0, 210122, 0, 0, 0, 0),
(4616, 0, 210122, 0, 0, 0, 0),
(5157, 0, 210122, 0, 0, 0, 0),
(11065, 0, 210122, 0, 0, 0, 0),
(11066, 0, 210122, 0, 0, 0, 0),
(11067, 0, 210122, 0, 0, 0, 0),
(11068, 0, 210122, 0, 0, 0, 0),
(11070, 0, 210122, 0, 0, 0, 0),
(11071, 0, 210122, 0, 0, 0, 0),
(16633, 0, 210122, 0, 0, 0, 0),
(16725, 0, 210122, 0, 0, 0, 0),
(30706, 0, 210122, 0, 0, 0, 0),
(30709, 0, 210122, 0, 0, 0, 0),
(30710, 0, 210122, 0, 0, 0, 0),
(30711, 0, 210122, 0, 0, 0, 0),
(30713, 0, 210122, 0, 0, 0, 0),
(30715, 0, 210122, 0, 0, 0, 0),
(30716, 0, 210122, 0, 0, 0, 0),
(30717, 0, 210122, 0, 0, 0, 0),
(1317, 0, 210124, 0, 0, 0, 0),
(3011, 0, 210124, 0, 0, 0, 0),
(3345, 0, 210124, 0, 0, 0, 0),
(4213, 0, 210124, 0, 0, 0, 0),
(4616, 0, 210124, 0, 0, 0, 0),
(5157, 0, 210124, 0, 0, 0, 0),
(11065, 0, 210124, 0, 0, 0, 0),
(11066, 0, 210124, 0, 0, 0, 0),
(11067, 0, 210124, 0, 0, 0, 0),
(11068, 0, 210124, 0, 0, 0, 0),
(11070, 0, 210124, 0, 0, 0, 0),
(11071, 0, 210124, 0, 0, 0, 0),
(16633, 0, 210124, 0, 0, 0, 0),
(16725, 0, 210124, 0, 0, 0, 0),
(30706, 0, 210124, 0, 0, 0, 0),
(30709, 0, 210124, 0, 0, 0, 0),
(30710, 0, 210124, 0, 0, 0, 0),
(30711, 0, 210124, 0, 0, 0, 0),
(30713, 0, 210124, 0, 0, 0, 0),
(30715, 0, 210124, 0, 0, 0, 0),
(30716, 0, 210124, 0, 0, 0, 0),
(30717, 0, 210124, 0, 0, 0, 0),
(1317, 0, 210125, 0, 0, 0, 0),
(3011, 0, 210125, 0, 0, 0, 0),
(3345, 0, 210125, 0, 0, 0, 0),
(4213, 0, 210125, 0, 0, 0, 0),
(4616, 0, 210125, 0, 0, 0, 0),
(5157, 0, 210125, 0, 0, 0, 0),
(11065, 0, 210125, 0, 0, 0, 0),
(11066, 0, 210125, 0, 0, 0, 0),
(11067, 0, 210125, 0, 0, 0, 0),
(11068, 0, 210125, 0, 0, 0, 0),
(11070, 0, 210125, 0, 0, 0, 0),
(11071, 0, 210125, 0, 0, 0, 0),
(16633, 0, 210125, 0, 0, 0, 0),
(16725, 0, 210125, 0, 0, 0, 0),
(30706, 0, 210125, 0, 0, 0, 0),
(30709, 0, 210125, 0, 0, 0, 0),
(30710, 0, 210125, 0, 0, 0, 0),
(30711, 0, 210125, 0, 0, 0, 0),
(30713, 0, 210125, 0, 0, 0, 0),
(30715, 0, 210125, 0, 0, 0, 0),
(30716, 0, 210125, 0, 0, 0, 0),
(30717, 0, 210125, 0, 0, 0, 0),
(11072, 0, 210132, 0, 0, 0, 0),
(11074, 0, 210132, 0, 0, 0, 0),
(11072, 0, 210133, 0, 0, 0, 0),
(11074, 0, 210133, 0, 0, 0, 0);
