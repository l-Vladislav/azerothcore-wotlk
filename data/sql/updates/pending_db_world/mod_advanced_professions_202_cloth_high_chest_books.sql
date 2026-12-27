-- Книги эскизов Портного: ткань 36+, нагрудник
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 20 WHERE `entry` = 14417 AND `stat_type2` = 5 AND `stat_value2` = 16;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 10020 AND `stat_type1` = 6 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value2` = 20 WHERE `entry` = 6427 AND `stat_type2` = 6 AND `stat_value2` = 18;
UPDATE `item_template` SET `stat_value2` = 17 WHERE `entry` = 7113 AND `stat_type2` = 6 AND `stat_value2` = 18;
UPDATE `item_template` SET `stat_value2` = 20 WHERE `entry` = 14434 AND `stat_type2` = 6 AND `stat_value2` = 17;
UPDATE `item_template` SET `stat_value2` = 17 WHERE `entry` = 8113 AND `stat_type2` = 5 AND `stat_value2` = 20;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 8113 AND `stat_type1` = 7 AND `stat_value1` = 4;
UPDATE `item_template` SET `stat_value2` = 17 WHERE `entry` = 8245 AND `stat_type2` = 6 AND `stat_value2` = 21;
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 8245 AND `stat_type1` = 7 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value3` = 15 WHERE `entry` = 18486 AND `stat_type3` = 7 AND `stat_value3` = 12;
UPDATE `item_template` SET `stat_value2` = 15 WHERE `entry` = 18486 AND `stat_type2` = 6 AND `stat_value2` = 12;
UPDATE `item_template` SET `stat_value1` = 15 WHERE `entry` = 14464 AND `stat_type1` = 7 AND `stat_value1` = 12;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1983520, 1983600, 1983700, 1983800, 1983830, 1983840, 1983920, 1983930, 1983940, 1983980);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1983520, 198352, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Elemental Raiment'),
(1983520, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1983520, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1983520, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1983600, 198360, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Robes of Insight'),
(1983600, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1983600, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1983600, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1983700, 198370, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Chan''s Imperial Robes'),
(1983700, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1983700, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1983800, 198380, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Coldtouch Phantom Wraps'),
(1983800, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1983800, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1983800, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1983830, 198383, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Robe of Combustion'),
(1983830, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1983830, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1983840, 198384, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Twilight Cultist Robe'),
(1983840, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1983840, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1983840, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1983920, 198392, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Robe of Undead Cleansing'),
(1983920, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1983920, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1983930, 198393, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Elunarian Vest'),
(1983930, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1983930, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1983940, 198394, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Elunarian Silk Robes'),
(1983940, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1983940, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1983940, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1983980, 198398, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Jade Inlaid Vestments'),
(1983980, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1983980, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1983980, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(7112, 198351, 'Recipe: Aurora Armor'),
(9434, 198352, 'Recipe: Elemental Raiment'),
(9998, 198353, 'Recipe: Black Mageweave Vest'),
(10007, 198354, 'Recipe: Red Mageweave Vest'),
(14417, 198355, 'Recipe: Silksand Tunic'),
(10020, 198356, 'Recipe: Stormcloth Vest'),
(10021, 198357, 'Recipe: Dreamweave Vest'),
(6427, 198358, 'Recipe: Mistscape Robe'),
(7113, 198359, 'Recipe: Mistscape Armor'),
(940, 198360, 'Recipe: Robes of Insight'),
(14427, 198361, 'Recipe: Windchaser Wraps'),
(14434, 198362, 'Recipe: Windchaser Robes'),
(8106, 198363, 'Recipe: Hibernal Armor'),
(8113, 198364, 'Recipe: Hibernal Robe'),
(13868, 198365, 'Recipe: Frostweave Robe'),
(13869, 198366, 'Recipe: Frostweave Tunic'),
(13857, 198367, 'Recipe: Runecloth Tunic'),
(13858, 198368, 'Recipe: Runecloth Robe'),
(14042, 198369, 'Recipe: Cindercloth Vest'),
(17050, 198370, 'Recipe: Chan''s Imperial Robes'),
(14100, 198371, 'Recipe: Brightcloth Robe'),
(14437, 198372, 'Recipe: Venomshroud Vest'),
(14445, 198373, 'Recipe: Venomshroud Silk Robes'),
(14141, 198374, 'Recipe: Ghostweave Vest'),
(8245, 198375, 'Recipe: Imperial Red Tunic'),
(8252, 198376, 'Recipe: Imperial Red Robe'),
(14136, 198377, 'Recipe: Robe of Winter Night'),
(14453, 198378, 'Recipe: Highborne Robes'),
(14455, 198379, 'Recipe: Highborne Padded Armor'),
(13535, 198380, 'Recipe: Coldtouch Phantom Wraps'),
(14128, 198381, 'Recipe: Wizardweave Robe'),
(14138, 198382, 'Recipe: Mooncloth Vest'),
(18450, 198383, 'Recipe: Robe of Combustion'),
(20407, 198384, 'Recipe: Twilight Cultist Robe'),
(8283, 198385, 'Recipe: Arcane Armor'),
(8290, 198386, 'Recipe: Arcane Robe'),
(14106, 198387, 'Recipe: Felcloth Robe'),
(18486, 198388, 'Recipe: Mooncloth Robe'),
(14152, 198389, 'Recipe: Robe of the Archmage'),
(14153, 198390, 'Recipe: Robe of the Void'),
(14154, 198391, 'Recipe: Truefaith Vestments'),
(23085, 198392, 'Recipe: Robe of Undead Cleansing'),
(14456, 198393, 'Recipe: Elunarian Vest'),
(14464, 198394, 'Recipe: Elunarian Silk Robes'),
(19682, 198395, 'Recipe: Bloodvine Vest'),
(19156, 198396, 'Recipe: Flarecore Robe'),
(22756, 198397, 'Recipe: Sylvan Vest'),
(20635, 198398, 'Recipe: Jade Inlaid Vestments');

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
(7429, 198399, 'Recipe: Twilight Armor of Spirit'),
(7429, 198400, 'Recipe: Twilight Armor of Intellect'),
(7429, 198401, 'Recipe: Twilight Armor of the Whale'),
(14216, 198402, 'Recipe: Geomancer''s Jerkin of the Whale'),
(14216, 198403, 'Recipe: Geomancer''s Jerkin of the Eagle'),
(14216, 198404, 'Recipe: Geomancer''s Jerkin of the Owl'),
(14230, 198405, 'Recipe: Embersilk Tunic of Spirit'),
(14230, 198406, 'Recipe: Embersilk Tunic of Intellect'),
(14230, 198407, 'Recipe: Embersilk Tunic of the Eagle'),
(9874, 198408, 'Recipe: Sorcerer Drape of Spirit'),
(9874, 198409, 'Recipe: Sorcerer Drape of the Whale'),
(9874, 198410, 'Recipe: Sorcerer Drape of the Eagle'),
(7332, 198411, 'Recipe: Regal Armor of Spirit'),
(7332, 198412, 'Recipe: Regal Armor of Intellect'),
(7332, 198413, 'Recipe: Regal Armor of the Whale'),
(14237, 198414, 'Recipe: Darkmist Armor of Spirit'),
(14237, 198415, 'Recipe: Darkmist Armor of Intellect'),
(14237, 198416, 'Recipe: Darkmist Armor of Frozen Wrath'),
(14244, 198417, 'Recipe: Darkmist Wraps of Spirit'),
(14244, 198418, 'Recipe: Darkmist Wraps of Intellect'),
(14244, 198419, 'Recipe: Darkmist Wraps of Stamina'),
(14249, 198420, 'Recipe: Lunar Vest of the Whale'),
(14249, 198421, 'Recipe: Lunar Vest of Frozen Wrath'),
(14249, 198422, 'Recipe: Lunar Vest of Stamina'),
(14254, 198423, 'Recipe: Lunar Raiment of the Eagle'),
(14254, 198424, 'Recipe: Lunar Raiment of Stamina'),
(14254, 198425, 'Recipe: Lunar Raiment of the Owl'),
(9905, 198426, 'Recipe: Royal Blouse of the Whale'),
(9905, 198427, 'Recipe: Royal Blouse of the Eagle'),
(9905, 198428, 'Recipe: Royal Blouse of the Owl'),
(9913, 198429, 'Recipe: Royal Gown of Intellect'),
(9913, 198430, 'Recipe: Royal Gown of the Eagle'),
(9913, 198431, 'Recipe: Royal Gown of the Owl'),
(7517, 198432, 'Recipe: Gossamer Tunic of the Wolf'),
(7517, 198433, 'Recipe: Gossamer Tunic of Intellect'),
(7517, 198434, 'Recipe: Gossamer Tunic of Stamina'),
(7518, 198435, 'Recipe: Gossamer Robe of the Wolf'),
(7518, 198436, 'Recipe: Gossamer Robe of Intellect'),
(7518, 198437, 'Recipe: Gossamer Robe of Stamina'),
(14265, 198438, 'Recipe: Bloodwoven Wraps of the Wolf'),
(14265, 198439, 'Recipe: Bloodwoven Wraps of Restoration'),
(14265, 198440, 'Recipe: Bloodwoven Wraps of Agility'),
(14267, 198441, 'Recipe: Bloodwoven Jerkin of Restoration'),
(14267, 198442, 'Recipe: Bloodwoven Jerkin of Agility'),
(14267, 198443, 'Recipe: Bloodwoven Jerkin of Striking'),
(14275, 198444, 'Recipe: Gaea''s Raiment of Intellect'),
(14275, 198445, 'Recipe: Gaea''s Raiment of the Owl'),
(14275, 198446, 'Recipe: Gaea''s Raiment of Striking'),
(14277, 198447, 'Recipe: Gaea''s Tunic of Spirit'),
(14277, 198448, 'Recipe: Gaea''s Tunic of Intellect'),
(14277, 198449, 'Recipe: Gaea''s Tunic of Striking'),
(9943, 198450, 'Recipe: Abjurer''s Robe of the Whale'),
(9943, 198451, 'Recipe: Abjurer''s Robe of Frozen Wrath'),
(9943, 198452, 'Recipe: Abjurer''s Robe of Striking'),
(9946, 198453, 'Recipe: Abjurer''s Tunic of the Whale'),
(9946, 198454, 'Recipe: Abjurer''s Tunic of the Eagle'),
(9946, 198455, 'Recipe: Abjurer''s Tunic of Striking'),
(10057, 198456, 'Recipe: Duskwoven Tunic of the Boar'),
(10057, 198457, 'Recipe: Duskwoven Tunic of the Whale'),
(10057, 198458, 'Recipe: Duskwoven Tunic of the Falcon'),
(10065, 198459, 'Recipe: Duskwoven Robe of Frozen Wrath'),
(10065, 198460, 'Recipe: Duskwoven Robe of the Falcon'),
(10065, 198461, 'Recipe: Duskwoven Robe of Nature Resistance'),
(14284, 198462, 'Recipe: Opulent Robes of the Boar'),
(14284, 198463, 'Recipe: Opulent Robes of the Whale'),
(14284, 198464, 'Recipe: Opulent Robes of the Falcon'),
(14287, 198465, 'Recipe: Opulent Tunic of the Boar'),
(14287, 198466, 'Recipe: Opulent Tunic of the Whale'),
(14287, 198467, 'Recipe: Opulent Tunic of the Falcon'),
(14288, 198468, 'Recipe: Arachnidian Armor of the Boar'),
(14288, 198469, 'Recipe: Arachnidian Armor of the Eagle'),
(14288, 198470, 'Recipe: Arachnidian Armor of the Falcon'),
(14297, 198471, 'Recipe: Arachnidian Robes of the Boar'),
(14297, 198472, 'Recipe: Arachnidian Robes of Stamina'),
(14297, 198473, 'Recipe: Arachnidian Robes of the Falcon'),
(10178, 198474, 'Recipe: Mystical Robe of the Boar'),
(10178, 198475, 'Recipe: Mystical Robe of the Wolf'),
(10178, 198476, 'Recipe: Mystical Robe of the Falcon'),
(10181, 198477, 'Recipe: Mystical Armor of the Boar'),
(10181, 198478, 'Recipe: Mystical Armor of the Wolf'),
(10181, 198479, 'Recipe: Mystical Armor of the Monkey'),
(10102, 198480, 'Recipe: Councillor''s Robes of the Boar'),
(10102, 198481, 'Recipe: Councillor''s Robes of the Wolf'),
(10102, 198482, 'Recipe: Councillor''s Robes of the Falcon'),
(10104, 198483, 'Recipe: Councillor''s Tunic of the Boar'),
(10104, 198484, 'Recipe: Councillor''s Tunic of the Wolf'),
(10104, 198485, 'Recipe: Councillor''s Tunic of the Falcon'),
(14303, 198486, 'Recipe: Bonecaster''s Shroud of the Wolf'),
(14303, 198487, 'Recipe: Bonecaster''s Shroud of the Monkey'),
(14303, 198488, 'Recipe: Bonecaster''s Shroud of the Falcon'),
(14306, 198489, 'Recipe: Bonecaster''s Vest of the Wolf'),
(14306, 198490, 'Recipe: Bonecaster''s Vest of Spirit'),
(14306, 198491, 'Recipe: Bonecaster''s Vest of the Monkey'),
(14308, 198492, 'Recipe: Celestial Tunic of the Whale'),
(14308, 198493, 'Recipe: Celestial Tunic of the Eagle'),
(14308, 198494, 'Recipe: Celestial Tunic of Stamina'),
(14317, 198495, 'Recipe: Celestial Silk Robes of the Whale'),
(14317, 198496, 'Recipe: Celestial Silk Robes of Stamina'),
(14317, 198497, 'Recipe: Celestial Silk Robes of the Owl'),
(10215, 198498, 'Recipe: Elegant Robes of Spirit'),
(10215, 198499, 'Recipe: Elegant Robes of the Eagle'),
(10215, 198500, 'Recipe: Elegant Robes of the Owl'),
(10218, 198501, 'Recipe: Elegant Tunic of the Gorilla'),
(10218, 198502, 'Recipe: Elegant Tunic of the Whale'),
(10218, 198503, 'Recipe: Elegant Tunic of the Eagle'),
(14318, 198504, 'Recipe: Resplendent Tunic of the Gorilla'),
(14318, 198505, 'Recipe: Resplendent Tunic of the Whale'),
(14318, 198506, 'Recipe: Resplendent Tunic of Stamina'),
(14326, 198507, 'Recipe: Resplendent Robes of Spirit'),
(14326, 198508, 'Recipe: Resplendent Robes of the Eagle'),
(14326, 198509, 'Recipe: Resplendent Robes of the Owl'),
(10135, 198510, 'Recipe: High Councillor''s Tunic of Spirit'),
(10135, 198511, 'Recipe: High Councillor''s Tunic of the Bear'),
(10135, 198512, 'Recipe: High Councillor''s Tunic of Healing'),
(10143, 198513, 'Recipe: High Councillor''s Robe of Intellect'),
(10143, 198514, 'Recipe: High Councillor''s Robe of the Bear'),
(10143, 198515, 'Recipe: High Councillor''s Robe of Strength'),
(10246, 198516, 'Recipe: Master''s Vest of Intellect'),
(10246, 198517, 'Recipe: Master''s Vest of the Bear'),
(10246, 198518, 'Recipe: Master''s Vest of the Monkey'),
(10254, 198519, 'Recipe: Master''s Robe of Agility'),
(10254, 198520, 'Recipe: Master''s Robe of the Bear'),
(10254, 198521, 'Recipe: Master''s Robe of Stamina'),
(14328, 198522, 'Recipe: Eternal Chestguard of the Bear'),
(14328, 198523, 'Recipe: Eternal Chestguard of Stamina'),
(14328, 198524, 'Recipe: Eternal Chestguard of Strength'),
(14336, 198525, 'Recipe: Eternal Wraps of Agility'),
(14336, 198526, 'Recipe: Eternal Wraps of the Bear'),
(14336, 198527, 'Recipe: Eternal Wraps of the Monkey');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7429, 14216, 14230, 9874, 7332, 14237, 14244, 14249, 14254, 9905, 9913, 7517, 7518, 14265, 14267, 14275, 14277, 9943, 9946, 10057, 10065, 14284, 14287, 14288, 14297, 10178, 10181, 10102, 10104, 14303, 14306, 14308, 14317, 10215, 10218, 14318, 14326, 10135, 10143, 10246, 10254, 14328, 14336) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
