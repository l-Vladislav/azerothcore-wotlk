-- Книги эскизов Инженера: ружья
-- Таблица ссылок книги (номер книги × 10): книга, металл основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1996050, 1996080, 1996110, 1996130, 1996150, 1996160, 1996200, 1996220, 1996230, 1996260, 1996270, 1996280, 1996290);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1996050, 199605, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Compact Shotgun'),
(1996050, 4361, 0, 33.3333, 0, 1, 1, 1, 1, 'Copper Tube'),
(1996050, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1996050, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1996080, 199608, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Lil Timmy''s Peashooter'),
(1996080, 4371, 0, 33.3333, 0, 1, 1, 1, 1, 'Bronze Tube'),
(1996080, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1996110, 199611, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Double-barreled Shotgun'),
(1996110, 4371, 0, 33.3333, 0, 1, 1, 1, 1, 'Bronze Tube'),
(1996110, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1996130, 199613, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Hi-tech Supergun'),
(1996130, 4371, 0, 33.3333, 0, 1, 1, 1, 1, 'Bronze Tube'),
(1996130, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1996130, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1996150, 199615, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Chesterfall Musket'),
(1996150, 4387, 0, 33.3333, 0, 1, 1, 1, 1, 'Iron Strut'),
(1996150, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1996160, 199616, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ironweaver'),
(1996160, 4387, 0, 33.3333, 0, 1, 1, 1, 1, 'Iron Strut'),
(1996160, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1996160, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1996200, 199620, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: The Silencer'),
(1996200, 10559, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Tube'),
(1996200, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1996220, 199622, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Precisely Calibrated Boomstick'),
(1996220, 10559, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Tube'),
(1996220, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1996230, 199623, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Guttbuster'),
(1996230, 10559, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Tube'),
(1996230, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1996260, 199626, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Burstshot Harquebus'),
(1996260, 16000, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Tube'),
(1996260, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1996260, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1996270, 199627, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dwarven Hand Cannon'),
(1996270, 16000, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Tube'),
(1996270, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1996270, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1996280, 199628, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Shell Launcher Shotgun'),
(1996280, 16000, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Tube'),
(1996280, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1996290, 199629, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Unsophisticated Hand Cannon'),
(1996290, 16000, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Tube'),
(1996290, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4362, 199604, 'Recipe: Rough Boomstick'),
(4577, 199605, 'Recipe: Compact Shotgun'),
(3040, 199606, 'Recipe: Hunter''s Muzzle Loader'),
(4369, 199607, 'Recipe: Deadly Blunderbuss'),
(13136, 199608, 'Recipe: Lil Timmy''s Peashooter'),
(4372, 199609, 'Recipe: Lovingly Crafted Boomstick'),
(4379, 199610, 'Recipe: Silver-plated Shotgun'),
(2098, 199611, 'Recipe: Double-barreled Shotgun'),
(4383, 199612, 'Recipe: Moonsight Rifle'),
(9487, 199613, 'Recipe: Hi-tech Supergun'),
(3042, 199614, 'Recipe: BKP "Sparrow" Smallbore'),
(7729, 199615, 'Recipe: Chesterfall Musket'),
(13137, 199616, 'Recipe: Ironweaver'),
(8188, 199617, 'Recipe: Explosive Shotgun'),
(15322, 199618, 'Recipe: Smoothbore Gun'),
(10508, 199619, 'Recipe: Mithril Blunderbuss'),
(13138, 199620, 'Recipe: The Silencer'),
(10510, 199621, 'Recipe: Mithril Heavy-bore Rifle'),
(2100, 199622, 'Recipe: Precisely Calibrated Boomstick'),
(13139, 199623, 'Recipe: Guttbuster'),
(15995, 199624, 'Recipe: Thorium Rifle'),
(16004, 199625, 'Recipe: Dark Iron Rifle'),
(13248, 199626, 'Recipe: Burstshot Harquebus'),
(2099, 199627, 'Recipe: Dwarven Hand Cannon'),
(13146, 199628, 'Recipe: Shell Launcher Shotgun'),
(18460, 199629, 'Recipe: Unsophisticated Hand Cannon'),
(16007, 199630, 'Recipe: Flawless Arcanite Rifle'),
(18282, 199631, 'Recipe: Core Marksman Rifle'),
(20722, 199632, 'Recipe: Crystal Slugthrower');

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
(3430, 199633, 'Recipe: Sniper Rifle of the Whale'),
(3430, 199634, 'Recipe: Sniper Rifle of the Eagle'),
(3430, 199635, 'Recipe: Sniper Rifle of the Owl'),
(4089, 199636, 'Recipe: Ricochet Blunderbuss of the Whale'),
(4089, 199637, 'Recipe: Ricochet Blunderbuss of the Eagle'),
(4089, 199638, 'Recipe: Ricochet Blunderbuss of the Owl'),
(15323, 199639, 'Recipe: Percussion Shotgun of the Whale'),
(15323, 199640, 'Recipe: Percussion Shotgun of the Eagle'),
(15323, 199641, 'Recipe: Percussion Shotgun of the Owl'),
(15324, 199642, 'Recipe: Burnside Rifle of Spirit'),
(15324, 199643, 'Recipe: Burnside Rifle of the Whale'),
(15324, 199644, 'Recipe: Burnside Rifle of the Eagle'),
(15325, 199645, 'Recipe: Sharpshooter Harquebus of Spirit'),
(15325, 199646, 'Recipe: Sharpshooter Harquebus of the Whale'),
(15325, 199647, 'Recipe: Sharpshooter Harquebus of the Eagle');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (3430, 4089, 15323, 15324, 15325) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (3430, 4089, 15323, 15324, 15325) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (3430, 4089, 15323, 15324, 15325) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (3430, 4089, 15323, 15324, 15325) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (3430, 4089, 15323, 15324, 15325) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (3430, 4089, 15323, 15324, 15325) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (3430, 4089, 15323, 15324, 15325) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (3430, 4089, 15323, 15324, 15325) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (3430, 4089, 15323, 15324, 15325) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (3430, 4089, 15323, 15324, 15325) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (3430, 4089, 15323, 15324, 15325) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (3430, 4089, 15323, 15324, 15325) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
