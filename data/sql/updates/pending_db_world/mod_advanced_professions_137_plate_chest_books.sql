-- Книги эскизов лат Бронника: нагрудник
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 14821 AND `stat_type2` = 7 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 8138 AND `stat_type2` = 7 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 14835 AND `stat_type2` = 7 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 15 WHERE `entry` = 12106 AND `stat_type1` = 4 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value3` = 15 WHERE `entry` = 10368 AND `stat_type3` = 6 AND `stat_value3` = 14;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1933670, 1933810);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1933670, 193367, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Hydralick Armor'),
(1933670, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1933670, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1933810, 193381, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Breastplate of Undead Slaying'),
(1933810, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1933810, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1933810, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8157, 193358, 'Recipe: Jouster''s Chestplate'),
(14821, 193359, 'Recipe: Symbolic Breastplate'),
(7930, 193360, 'Recipe: Heavy Mithril Breastplate'),
(8138, 193361, 'Recipe: Chromite Chestplate'),
(7935, 193362, 'Recipe: Ornate Mithril Breastplate'),
(14835, 193363, 'Recipe: Tyrant''s Chestpiece'),
(7939, 193364, 'Recipe: Truesilver Breastplate'),
(12405, 193365, 'Recipe: Thorium Armor'),
(8274, 193366, 'Recipe: Valorous Chestguard'),
(13067, 193367, 'Recipe: Hydralick Armor'),
(14844, 193368, 'Recipe: Sunscale Chestguard'),
(8312, 193369, 'Recipe: Alabaster Breastplate'),
(12628, 193370, 'Recipe: Demon Forged Breastplate'),
(11604, 193371, 'Recipe: Dark Iron Plate'),
(14854, 193372, 'Recipe: Vanguard Breastplate'),
(12106, 193373, 'Recipe: Boulderskin Breastplate'),
(12422, 193374, 'Recipe: Imperial Plate Chest'),
(10368, 193375, 'Recipe: Imbued Plate Armor'),
(12613, 193376, 'Recipe: Runic Breastplate'),
(12618, 193377, 'Recipe: Enchanted Thorium Breastplate'),
(12970, 193378, 'Recipe: General''s Ceremonial Plate'),
(14862, 193379, 'Recipe: Warleader''s Breastplate'),
(20550, 193380, 'Recipe: Darkrune Breastplate'),
(23087, 193381, 'Recipe: Breastplate of Undead Slaying'),
(19693, 193382, 'Recipe: Darksoul Breastplate'),
(22762, 193383, 'Recipe: Ironvine Breastplate');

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
(14895, 193384, 'Recipe: Saltstone Surcoat of the Boar'),
(14895, 193385, 'Recipe: Saltstone Surcoat of the Bear'),
(14895, 193386, 'Recipe: Saltstone Surcoat of the Monkey'),
(9286, 193387, 'Recipe: Field Plate Armor of the Whale'),
(9286, 193388, 'Recipe: Field Plate Armor of the Tiger'),
(9286, 193389, 'Recipe: Field Plate Armor of the Boar'),
(9966, 193390, 'Recipe: Embossed Plate Armor of the Gorilla'),
(9966, 193391, 'Recipe: Embossed Plate Armor of the Eagle'),
(9966, 193392, 'Recipe: Embossed Plate Armor of the Monkey'),
(14939, 193393, 'Recipe: Warbringer''s Chestguard of the Whale'),
(14939, 193394, 'Recipe: Warbringer''s Chestguard of the Monkey'),
(14939, 193395, 'Recipe: Warbringer''s Chestguard of the Tiger'),
(10086, 193396, 'Recipe: Gothic Plate Armor of Stamina'),
(10086, 193397, 'Recipe: Gothic Plate Armor of the Whale'),
(10086, 193398, 'Recipe: Gothic Plate Armor of the Eagle'),
(14904, 193399, 'Recipe: Brutish Breastplate of Strength'),
(14904, 193400, 'Recipe: Brutish Breastplate of the Gorilla'),
(14904, 193401, 'Recipe: Brutish Breastplate of the Tiger'),
(14948, 193402, 'Recipe: Bloodforged Chestpiece of Strength'),
(14948, 193403, 'Recipe: Bloodforged Chestpiece of the Monkey'),
(14948, 193404, 'Recipe: Bloodforged Chestpiece of the Tiger'),
(10203, 193405, 'Recipe: Overlord''s Chestplate of the Eagle'),
(10203, 193406, 'Recipe: Overlord''s Chestplate of the Boar'),
(10203, 193407, 'Recipe: Overlord''s Chestplate of the Gorilla'),
(14915, 193408, 'Recipe: Jade Breastplate of the Boar'),
(14915, 193409, 'Recipe: Jade Breastplate of the Bear'),
(14915, 193410, 'Recipe: Jade Breastplate of the Monkey'),
(10128, 193411, 'Recipe: Revenant Chestplate of the Monkey'),
(10128, 193412, 'Recipe: Revenant Chestplate of the Gorilla'),
(10128, 193413, 'Recipe: Revenant Chestplate of the Whale'),
(10240, 193414, 'Recipe: Heavy Lamellar Chestpiece of the Bear'),
(10240, 193415, 'Recipe: Heavy Lamellar Chestpiece of the Eagle'),
(10240, 193416, 'Recipe: Heavy Lamellar Chestpiece of the Tiger'),
(14958, 193417, 'Recipe: High Chief''s Armor of the Gorilla'),
(14958, 193418, 'Recipe: High Chief''s Armor of the Whale'),
(14958, 193419, 'Recipe: High Chief''s Armor of the Eagle'),
(14924, 193420, 'Recipe: Lofty Breastplate of the Whale'),
(14924, 193421, 'Recipe: Lofty Breastplate of the Eagle'),
(14924, 193422, 'Recipe: Lofty Breastplate of the Tiger'),
(10164, 193423, 'Recipe: Templar Chestplate of the Tiger'),
(10164, 193424, 'Recipe: Templar Chestplate of the Owl'),
(10164, 193425, 'Recipe: Templar Chestplate of Strength'),
(10275, 193426, 'Recipe: Emerald Breastplate of the Boar'),
(10275, 193427, 'Recipe: Emerald Breastplate of the Owl'),
(10275, 193428, 'Recipe: Emerald Breastplate of the Eagle'),
(14966, 193429, 'Recipe: Glorious Breastplate of the Tiger'),
(14966, 193430, 'Recipe: Glorious Breastplate of the Boar'),
(14966, 193431, 'Recipe: Glorious Breastplate of the Eagle'),
(14931, 193432, 'Recipe: Heroic Armor of the Boar'),
(14931, 193433, 'Recipe: Heroic Armor of the Wolf'),
(14931, 193434, 'Recipe: Heroic Armor of the Whale'),
(10378, 193435, 'Recipe: Commander''s Armor of the Gorilla'),
(10378, 193436, 'Recipe: Commander''s Armor of the Monkey'),
(10378, 193437, 'Recipe: Commander''s Armor of the Bear'),
(10384, 193438, 'Recipe: Hyperion Armor of the Whale'),
(10384, 193439, 'Recipe: Hyperion Armor of the Bear'),
(10384, 193440, 'Recipe: Hyperion Armor of the Monkey'),
(14975, 193441, 'Recipe: Exalted Harness of the Gorilla'),
(14975, 193442, 'Recipe: Exalted Harness of the Falcon'),
(14975, 193443, 'Recipe: Exalted Harness of the Tiger');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14895, 9286, 9966, 14939, 10086, 14904, 14948, 10203, 14915, 10128, 10240, 14958, 14924, 10164, 10275, 14966, 14931, 10378, 10384, 14975) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
