-- Книги эскизов Кожевника: кожа 36+, шлем
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 8174 AND `stat_type1` = 7 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 14591 AND `stat_type1` = 3 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14591 AND `stat_type2` = 7 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value1` = 13 WHERE `entry` = 6433 AND `stat_type1` = 5 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 6433 AND `stat_type2` = 6 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 14604 AND `stat_type1` = 3 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14604 AND `stat_type2` = 7 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8122 AND `stat_type2` = 5 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value2` = 24 WHERE `entry` = 13112 AND `stat_type2` = 5 AND `stat_value2` = 23;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 14667 AND `stat_type1` = 6 AND `stat_value1` = 16;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 8261 AND `stat_type1` = 5 AND `stat_value1` = 16;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 15086 AND `stat_type1` = 3 AND `stat_value1` = 16;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 14676 AND `stat_type1` = 3 AND `stat_value1` = 17;
UPDATE `item_template` SET `stat_value3` = 18 WHERE `entry` = 8299 AND `stat_type3` = 6 AND `stat_value3` = 14;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1952890, 1952970, 1953000, 1953040, 1953050);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1952890, 195289, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Winged Helm'),
(1952890, 4304, 0, 33.3333, 0, 1, 1, 1, 1, 'Thick Leather'),
(1952890, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1952970, 195297, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Clever Hat'),
(1952970, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1952970, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1953000, 195300, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Feathermoon Headdress'),
(1953000, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1953000, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1953000, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1953040, 195304, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Circlet of Restless Dreams'),
(1953040, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1953040, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1953040, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1953040, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1953050, 195305, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Deviate Growth Cap'),
(1953050, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1953050, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8174, 195281, 'Recipe: Comfortable Leather Hat'),
(14591, 195282, 'Recipe: Hawkeye''s Helm'),
(8176, 195283, 'Recipe: Nightscape Headband'),
(6433, 195284, 'Recipe: Imperial Leather Helm'),
(8201, 195285, 'Recipe: Big Voodoo Mask'),
(8345, 195286, 'Recipe: Wolfshead Helm'),
(14604, 195287, 'Recipe: Warden''s Wizard Hat'),
(8122, 195288, 'Recipe: Heraldic Headpiece'),
(13112, 195289, 'Recipe: Winged Helm'),
(14658, 195290, 'Recipe: Scorpashi Skullcap'),
(8348, 195291, 'Recipe: Helm of Fire'),
(14667, 195292, 'Recipe: Keeper''s Wreath'),
(8261, 195293, 'Recipe: Serpentskin Helm'),
(15086, 195294, 'Recipe: Wicked Leather Headband'),
(14676, 195295, 'Recipe: Pridelord Halo'),
(15094, 195296, 'Recipe: Runic Leather Headband'),
(18308, 195297, 'Recipe: Clever Hat'),
(8299, 195298, 'Recipe: Traveler''s Helm'),
(16983, 195299, 'Recipe: Molten Helm'),
(13113, 195300, 'Recipe: Feathermoon Headdress'),
(14686, 195301, 'Recipe: Indomitable Headdress'),
(19998, 195302, 'Recipe: Bloodvine Lens'),
(22759, 195303, 'Recipe: Bramblewood Helm'),
(20623, 195304, 'Recipe: Circlet of Restless Dreams'),
(20628, 195305, 'Recipe: Deviate Growth Cap');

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
(9889, 195306, 'Recipe: Huntsman''s Cap of the Bear'),
(9889, 195307, 'Recipe: Huntsman''s Cap of the Eagle'),
(9889, 195308, 'Recipe: Huntsman''s Cap of Stamina'),
(7479, 195309, 'Recipe: Ranger Helm of the Wolf'),
(7479, 195310, 'Recipe: Ranger Helm of Intellect'),
(7479, 195311, 'Recipe: Ranger Helm of the Bear'),
(15363, 195312, 'Recipe: Trickster''s Headdress of Intellect'),
(15363, 195313, 'Recipe: Trickster''s Headdress of Stamina'),
(15363, 195314, 'Recipe: Trickster''s Headdress of the Owl'),
(15156, 195315, 'Recipe: Nocturnal Cap of the Wolf'),
(15156, 195316, 'Recipe: Nocturnal Cap of the Bear'),
(15156, 195317, 'Recipe: Nocturnal Cap of the Monkey'),
(8214, 195318, 'Recipe: Wild Leather Helmet of the Whale'),
(8214, 195319, 'Recipe: Wild Leather Helmet of the Eagle'),
(8214, 195320, 'Recipe: Wild Leather Helmet of the Owl'),
(9921, 195321, 'Recipe: Tracker''s Headband of the Boar'),
(9921, 195322, 'Recipe: Tracker''s Headband of the Owl'),
(9921, 195323, 'Recipe: Tracker''s Headband of the Tiger'),
(7529, 195324, 'Recipe: Cabalist Helm of the Whale'),
(7529, 195325, 'Recipe: Cabalist Helm of the Bear'),
(7529, 195326, 'Recipe: Cabalist Helm of the Tiger'),
(15373, 195327, 'Recipe: Wolf Rider''s Headgear of the Wolf'),
(15373, 195328, 'Recipe: Wolf Rider''s Headgear of the Bear'),
(15373, 195329, 'Recipe: Wolf Rider''s Headgear of the Tiger'),
(15167, 195330, 'Recipe: Imposing Bandana of Intellect'),
(15167, 195331, 'Recipe: Imposing Bandana of the Owl'),
(15167, 195332, 'Recipe: Imposing Bandana of the Tiger'),
(9953, 195333, 'Recipe: Chieftain''s Headdress of Intellect'),
(9953, 195334, 'Recipe: Chieftain''s Headdress of the Eagle'),
(9953, 195335, 'Recipe: Chieftain''s Headdress of Stamina'),
(15384, 195336, 'Recipe: Rageclaw Helm of the Boar'),
(15384, 195337, 'Recipe: Rageclaw Helm of Intellect'),
(15384, 195338, 'Recipe: Rageclaw Helm of the Owl'),
(15175, 195339, 'Recipe: Potent Helmet of Intellect'),
(15175, 195340, 'Recipe: Potent Helmet of Stamina'),
(15175, 195341, 'Recipe: Potent Helmet of the Tiger'),
(10073, 195342, 'Recipe: Righteous Helmet of Intellect'),
(10073, 195343, 'Recipe: Righteous Helmet of the Monkey'),
(10073, 195344, 'Recipe: Righteous Helmet of Stamina'),
(10187, 195345, 'Recipe: Swashbuckler''s Eyepatch of the Boar'),
(10187, 195346, 'Recipe: Swashbuckler''s Eyepatch of the Gorilla'),
(10187, 195347, 'Recipe: Swashbuckler''s Eyepatch of the Eagle'),
(15391, 195348, 'Recipe: Jadefire Cap of the Boar'),
(15391, 195349, 'Recipe: Jadefire Cap of the Wolf'),
(15391, 195350, 'Recipe: Jadefire Cap of Stamina'),
(10111, 195351, 'Recipe: Wanderer''s Hat of the Whale'),
(10111, 195352, 'Recipe: Wanderer''s Hat of the Bear'),
(10111, 195353, 'Recipe: Wanderer''s Hat of the Monkey'),
(15185, 195354, 'Recipe: Praetorian Coif of the Gorilla'),
(15185, 195355, 'Recipe: Praetorian Coif of Intellect'),
(15185, 195356, 'Recipe: Praetorian Coif of the Bear'),
(15430, 195357, 'Recipe: Peerless Headband of the Wolf'),
(15430, 195358, 'Recipe: Peerless Headband of Stamina'),
(15430, 195359, 'Recipe: Peerless Headband of the Tiger'),
(10226, 195360, 'Recipe: Nightshade Helmet of Spirit'),
(10226, 195361, 'Recipe: Nightshade Helmet of the Eagle'),
(10226, 195362, 'Recipe: Nightshade Helmet of the Tiger'),
(10150, 195363, 'Recipe: Mighty Helmet of the Monkey'),
(10150, 195364, 'Recipe: Mighty Helmet of Strength'),
(10150, 195365, 'Recipe: Mighty Helmet of the Owl'),
(15193, 195366, 'Recipe: Grand Crown of the Whale'),
(15193, 195367, 'Recipe: Grand Crown of the Monkey'),
(15193, 195368, 'Recipe: Grand Crown of the Owl'),
(10261, 195369, 'Recipe: Adventurer''s Bandana of the Boar'),
(10261, 195370, 'Recipe: Adventurer''s Bandana of the Wolf'),
(10261, 195371, 'Recipe: Adventurer''s Bandana of the Bear'),
(15439, 195372, 'Recipe: Supreme Crown of the Boar'),
(15439, 195373, 'Recipe: Supreme Crown of the Bear'),
(15439, 195374, 'Recipe: Supreme Crown of the Tiger');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9889, 7479, 15363, 15156, 8214, 9921, 7529, 15373, 15167, 9953, 15384, 15175, 10073, 10187, 15391, 10111, 15185, 15430, 10226, 10150, 15193, 10261, 15439) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
