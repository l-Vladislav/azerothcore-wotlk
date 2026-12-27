-- Книги эскизов Кожевника: кожа 36+, поножи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value3` = 10 WHERE `entry` = 1718 AND `stat_type3` = 7 AND `stat_value3` = 8;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 8193 AND `stat_type2` = 7 AND `stat_value2` = 7;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1956540, 1956580, 1956620, 1956740, 1956770, 1956780, 1956800);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1956540, 195654, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Basilisk Hide Pants'),
(1956540, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1956540, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1956540, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1956580, 195658, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Oilskin Leggings'),
(1956580, 4304, 0, 33.3333, 0, 1, 1, 1, 1, 'Thick Leather'),
(1956580, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1956580, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1956620, 195662, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Brusslehide Leggings'),
(1956620, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1956620, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1956740, 195674, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Earthborn Kilt'),
(1956740, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1956740, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1956770, 195677, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Shaggy Leggings'),
(1956770, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1956770, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1956780, 195678, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Crypt Stalker Leggings'),
(1956780, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1956780, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1956800, 195680, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dark Heart Pants'),
(1956800, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1956800, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1956800, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4060, 195653, 'Recipe: Glyphed Leggings'),
(1718, 195654, 'Recipe: Basilisk Hide Pants'),
(14605, 195655, 'Recipe: Warden''s Woolies'),
(4062, 195656, 'Recipe: Imperial Leather Pants'),
(8193, 195657, 'Recipe: Nightscape Pants'),
(9414, 195658, 'Recipe: Oilskin Leggings'),
(8202, 195659, 'Recipe: Big Voodoo Pants'),
(14659, 195660, 'Recipe: Scorpashi Leggings'),
(8123, 195661, 'Recipe: Heraldic Leggings'),
(17751, 195662, 'Recipe: Brusslehide Leggings'),
(14668, 195663, 'Recipe: Keeper''s Woolies'),
(8262, 195664, 'Recipe: Serpentskin Leggings'),
(15054, 195665, 'Recipe: Volcanic Leggings'),
(15057, 195666, 'Recipe: Stormshroud Pants'),
(15072, 195667, 'Recipe: Chimeric Leggings'),
(15060, 195668, 'Recipe: Living Leggings'),
(15065, 195669, 'Recipe: Warbear Woolies'),
(15069, 195670, 'Recipe: Frostsaber Leggings'),
(14677, 195671, 'Recipe: Pridelord Pants'),
(15087, 195672, 'Recipe: Wicked Leather Pants'),
(8300, 195673, 'Recipe: Traveler''s Leggings'),
(9402, 195674, 'Recipe: Earthborn Kilt'),
(15062, 195675, 'Recipe: Devilsaur Leggings'),
(15095, 195676, 'Recipe: Runic Leather Pants'),
(18477, 195677, 'Recipe: Shaggy Leggings'),
(13531, 195678, 'Recipe: Crypt Stalker Leggings'),
(14687, 195679, 'Recipe: Indomitable Leggings'),
(20627, 195680, 'Recipe: Dark Heart Pants');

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
(15366, 195681, 'Recipe: Trickster''s Leggings of the Bear'),
(15366, 195682, 'Recipe: Trickster''s Leggings of the Owl'),
(15366, 195683, 'Recipe: Trickster''s Leggings of the Falcon'),
(15157, 195684, 'Recipe: Nocturnal Leggings of the Gorilla'),
(15157, 195685, 'Recipe: Nocturnal Leggings of the Bear'),
(15157, 195686, 'Recipe: Nocturnal Leggings of the Monkey'),
(9893, 195687, 'Recipe: Huntsman''s Leggings of the Monkey'),
(9893, 195688, 'Recipe: Huntsman''s Leggings of the Eagle'),
(9893, 195689, 'Recipe: Huntsman''s Leggings of the Owl'),
(7478, 195690, 'Recipe: Ranger Leggings of the Whale'),
(7478, 195691, 'Recipe: Ranger Leggings of the Bear'),
(7478, 195692, 'Recipe: Ranger Leggings of the Owl'),
(15374, 195693, 'Recipe: Wolf Rider''s Leggings of the Gorilla'),
(15374, 195694, 'Recipe: Wolf Rider''s Leggings of Spirit'),
(15374, 195695, 'Recipe: Wolf Rider''s Leggings of the Owl'),
(15168, 195696, 'Recipe: Imposing Pants of Agility'),
(15168, 195697, 'Recipe: Imposing Pants of the Monkey'),
(15168, 195698, 'Recipe: Imposing Pants of the Falcon'),
(9922, 195699, 'Recipe: Tracker''s Leggings of the Gorilla'),
(9922, 195700, 'Recipe: Tracker''s Leggings of the Bear'),
(9922, 195701, 'Recipe: Tracker''s Leggings of the Falcon'),
(7528, 195702, 'Recipe: Cabalist Leggings of the Whale'),
(7528, 195703, 'Recipe: Cabalist Leggings of the Eagle'),
(7528, 195704, 'Recipe: Cabalist Leggings of the Falcon'),
(15385, 195705, 'Recipe: Rageclaw Leggings of Spirit'),
(15385, 195706, 'Recipe: Rageclaw Leggings of Agility'),
(15385, 195707, 'Recipe: Rageclaw Leggings of the Bear'),
(8212, 195708, 'Recipe: Wild Leather Leggings of the Gorilla'),
(8212, 195709, 'Recipe: Wild Leather Leggings of the Eagle'),
(8212, 195710, 'Recipe: Wild Leather Leggings of the Falcon'),
(15176, 195711, 'Recipe: Potent Pants of the Whale'),
(15176, 195712, 'Recipe: Potent Pants of the Monkey'),
(15176, 195713, 'Recipe: Potent Pants of the Owl'),
(9954, 195714, 'Recipe: Chieftain''s Leggings of Spirit'),
(9954, 195715, 'Recipe: Chieftain''s Leggings of Agility'),
(9954, 195716, 'Recipe: Chieftain''s Leggings of the Bear'),
(10785, 195717, 'Recipe: Atal''ai Leggings of the Gorilla'),
(10785, 195718, 'Recipe: Atal''ai Leggings of the Monkey'),
(10785, 195719, 'Recipe: Atal''ai Leggings of the Eagle'),
(10074, 195720, 'Recipe: Righteous Leggings of the Gorilla'),
(10074, 195721, 'Recipe: Righteous Leggings of the Eagle'),
(10074, 195722, 'Recipe: Righteous Leggings of the Falcon'),
(15394, 195723, 'Recipe: Jadefire Pants of the Whale'),
(15394, 195724, 'Recipe: Jadefire Pants of Agility'),
(15394, 195725, 'Recipe: Jadefire Pants of the Bear'),
(15186, 195726, 'Recipe: Praetorian Leggings of the Whale'),
(15186, 195727, 'Recipe: Praetorian Leggings of the Monkey'),
(15186, 195728, 'Recipe: Praetorian Leggings of the Falcon'),
(10188, 195729, 'Recipe: Swashbuckler''s Leggings of Spirit'),
(10188, 195730, 'Recipe: Swashbuckler''s Leggings of the Whale'),
(10188, 195731, 'Recipe: Swashbuckler''s Leggings of the Owl'),
(10112, 195732, 'Recipe: Wanderer''s Leggings of the Gorilla'),
(10112, 195733, 'Recipe: Wanderer''s Leggings of the Owl'),
(10112, 195734, 'Recipe: Wanderer''s Leggings of the Falcon'),
(15431, 195735, 'Recipe: Peerless Leggings of the Gorilla'),
(15431, 195736, 'Recipe: Peerless Leggings of the Whale'),
(15431, 195737, 'Recipe: Peerless Leggings of the Bear'),
(15194, 195738, 'Recipe: Grand Legguards of the Bear'),
(15194, 195739, 'Recipe: Grand Legguards of the Eagle'),
(15194, 195740, 'Recipe: Grand Legguards of the Falcon'),
(10227, 195741, 'Recipe: Nightshade Leggings of the Wolf'),
(10227, 195742, 'Recipe: Nightshade Leggings of the Owl'),
(10227, 195743, 'Recipe: Nightshade Leggings of the Tiger'),
(20665, 195744, 'Recipe: Abyssal Leather Leggings of Restoration'),
(20665, 195745, 'Recipe: Abyssal Leather Leggings of Sorcery'),
(20665, 195746, 'Recipe: Abyssal Leather Leggings of Striking'),
(10152, 195747, 'Recipe: Mighty Leggings of the Whale'),
(10152, 195748, 'Recipe: Mighty Leggings of the Monkey'),
(10152, 195749, 'Recipe: Mighty Leggings of the Owl'),
(15440, 195750, 'Recipe: Supreme Leggings of the Monkey'),
(15440, 195751, 'Recipe: Supreme Leggings of the Falcon'),
(15440, 195752, 'Recipe: Supreme Leggings of the Tiger'),
(10262, 195753, 'Recipe: Adventurer''s Legguards of the Gorilla'),
(10262, 195754, 'Recipe: Adventurer''s Legguards of the Bear'),
(10262, 195755, 'Recipe: Adventurer''s Legguards of Stamina');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15366, 15157, 9893, 7478, 15374, 15168, 9922, 7528, 15385, 8212, 15176, 9954, 10785, 10074, 15394, 15186, 10188, 10112, 15431, 15194, 10227, 20665, 10152, 15440, 10262) AND `Reference` = 0;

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
