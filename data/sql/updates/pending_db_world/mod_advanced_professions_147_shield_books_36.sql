-- Книги эскизов щитов Бронника: 36+
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 13081 AND `stat_type2` = 7 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 4067 AND `stat_type2` = 7 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 15990 AND `stat_type2` = 7 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 4070 AND `stat_type1` = 7 AND `stat_value1` = 9;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 14825 AND `stat_type2` = 4 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 8135 AND `stat_type2` = 7 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 4069 AND `stat_type1` = 6 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 14842 AND `stat_type2` = 7 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 14780 AND `stat_type1` = 7 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 1979 AND `stat_type1` = 4 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 1203 AND `stat_type1` = 7 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 15890 AND `stat_type2` = 6 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 15943 AND `stat_type2` = 7 AND `stat_value2` = 14;
UPDATE `item_template` SET `stat_value3` = 18 WHERE `entry` = 13083 AND `stat_type3` = 6 AND `stat_value3` = 17;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 15991 AND `stat_type1` = 7 AND `stat_value1` = 14;
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 14812 AND `stat_type2` = 6 AND `stat_value2` = 15;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1942510, 1942550, 1942590, 1942610, 1942650, 1942680, 1942730, 1942760, 1942780, 1942800, 1942820, 1942830);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1942510, 194251, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Skullance Shield'),
(1942510, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1942510, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1942510, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1942550, 194255, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: The Green Tower'),
(1942550, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1942550, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1942550, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1942590, 194259, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Blackskull Shield'),
(1942590, 3860, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Bar'),
(1942590, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1942590, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1942610, 194261, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Mountainside Buckler'),
(1942610, 3860, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Bar'),
(1942610, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1942650, 194265, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wall of the Dead'),
(1942650, 3860, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Bar'),
(1942650, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1942650, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1942680, 194268, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Aegis of Stormwind'),
(1942680, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1942680, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1942730, 194273, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Skullflame Shield'),
(1942730, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1942730, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1942730, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1942760, 194276, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Avalanchion''s Stony Hide'),
(1942760, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1942760, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1942780, 194278, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Petrified Bark Shield'),
(1942780, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1942780, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1942800, 194280, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Garrett Family Crest'),
(1942800, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1942800, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1942820, 194282, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Warstrike Buckler'),
(1942820, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1942820, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1942830, 194283, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Earthen Guard'),
(1942830, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1942830, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4065, 194249, 'Recipe: Combat Shield'),
(14607, 194250, 'Recipe: Hawkeye''s Buckler'),
(13081, 194251, 'Recipe: Skullance Shield'),
(4067, 194252, 'Recipe: Glyphed Buckler'),
(15990, 194253, 'Recipe: Enduring Shield'),
(4068, 194254, 'Recipe: Chief Brigadier Shield'),
(1204, 194255, 'Recipe: The Green Tower'),
(4070, 194256, 'Recipe: Jouster''s Crest'),
(14825, 194257, 'Recipe: Symbolic Crest'),
(14777, 194258, 'Recipe: Ravager''s Shield'),
(1169, 194259, 'Recipe: Blackskull Shield'),
(8135, 194260, 'Recipe: Chromite Shield'),
(13082, 194261, 'Recipe: Mountainside Buckler'),
(4069, 194262, 'Recipe: Blackforge Buckler'),
(14842, 194263, 'Recipe: Tyrant''s Shield'),
(14780, 194264, 'Recipe: Khan''s Buckler'),
(1979, 194265, 'Recipe: Wall of the Dead'),
(8134, 194266, 'Recipe: Myrmidon''s Defender'),
(8282, 194267, 'Recipe: Valorous Shield'),
(1203, 194268, 'Recipe: Aegis of Stormwind'),
(14790, 194269, 'Recipe: Protector Buckler'),
(14852, 194270, 'Recipe: Sunscale Shield'),
(8275, 194271, 'Recipe: Ebonhold Buckler'),
(8320, 194272, 'Recipe: Alabaster Shield'),
(1168, 194273, 'Recipe: Skullflame Shield'),
(14800, 194274, 'Recipe: Bloodlust Buckler'),
(15890, 194275, 'Recipe: Vanguard Shield'),
(18673, 194276, 'Recipe: Avalanchion''s Stony Hide'),
(15943, 194277, 'Recipe: Imbued Shield'),
(18352, 194278, 'Recipe: Petrified Bark Shield'),
(8313, 194279, 'Recipe: Hero''s Buckler'),
(13083, 194280, 'Recipe: Garrett Family Crest'),
(15991, 194281, 'Recipe: Warleader''s Shield'),
(14812, 194282, 'Recipe: Warstrike Buckler'),
(20688, 194283, 'Recipe: Earthen Guard'),
(22198, 194284, 'Recipe: Jagged Obsidian Shield');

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
(9858, 194285, 'Recipe: Archer''s Buckler of Stamina'),
(9858, 194286, 'Recipe: Archer''s Buckler of Agility'),
(9858, 194287, 'Recipe: Archer''s Buckler of Strength'),
(15145, 194288, 'Recipe: Ghostwalker Buckler of Spirit'),
(15145, 194289, 'Recipe: Ghostwalker Buckler of Intellect'),
(15145, 194290, 'Recipe: Ghostwalker Buckler of the Owl'),
(15552, 194291, 'Recipe: Thick Scale Shield of Agility'),
(15552, 194292, 'Recipe: Thick Scale Shield of Strength'),
(15552, 194293, 'Recipe: Thick Scale Shield of the Tiger'),
(9873, 194294, 'Recipe: Renegade Shield of the Boar'),
(9873, 194295, 'Recipe: Renegade Shield of the Monkey'),
(9873, 194296, 'Recipe: Renegade Shield of Stamina'),
(15563, 194297, 'Recipe: Pillager''s Shield of the Monkey'),
(15563, 194298, 'Recipe: Pillager''s Shield of the Tiger'),
(15563, 194299, 'Recipe: Pillager''s Shield of the Bear'),
(7463, 194300, 'Recipe: Sentinel Buckler of the Tiger'),
(7463, 194301, 'Recipe: Sentinel Buckler of the Boar'),
(7463, 194302, 'Recipe: Sentinel Buckler of the Gorilla'),
(7465, 194303, 'Recipe: Knight''s Crest of the Gorilla'),
(7465, 194304, 'Recipe: Knight''s Crest of the Bear'),
(7465, 194305, 'Recipe: Knight''s Crest of the Boar'),
(15367, 194306, 'Recipe: Trickster''s Protector of the Wolf'),
(15367, 194307, 'Recipe: Trickster''s Protector of the Eagle'),
(15367, 194308, 'Recipe: Trickster''s Protector of the Falcon'),
(15569, 194309, 'Recipe: Marauder''s Crest of the Tiger'),
(15569, 194310, 'Recipe: Marauder''s Crest of Strength'),
(15569, 194311, 'Recipe: Marauder''s Crest of Agility'),
(14902, 194312, 'Recipe: Saltstone Shield of the Bear'),
(14902, 194313, 'Recipe: Saltstone Shield of Agility'),
(14902, 194314, 'Recipe: Saltstone Shield of Stamina'),
(15584, 194315, 'Recipe: Sparkleshell Shield of the Wolf'),
(15584, 194316, 'Recipe: Sparkleshell Shield of the Whale'),
(15584, 194317, 'Recipe: Sparkleshell Shield of the Owl'),
(9899, 194318, 'Recipe: Jazeraint Shield of the Monkey'),
(9899, 194319, 'Recipe: Jazeraint Shield of the Boar'),
(9899, 194320, 'Recipe: Jazeraint Shield of Strength'),
(7496, 194321, 'Recipe: Field Plate Shield of the Gorilla'),
(7496, 194322, 'Recipe: Field Plate Shield of the Boar'),
(7496, 194323, 'Recipe: Field Plate Shield of the Bear'),
(15592, 194324, 'Recipe: Steadfast Buckler of the Eagle'),
(15592, 194325, 'Recipe: Steadfast Buckler of the Falcon'),
(15592, 194326, 'Recipe: Steadfast Buckler of Intellect'),
(7495, 194327, 'Recipe: Captain''s Buckler of the Boar'),
(7495, 194328, 'Recipe: Captain''s Buckler of the Gorilla'),
(7495, 194329, 'Recipe: Captain''s Buckler of the Monkey'),
(9918, 194330, 'Recipe: Brigade Defender of the Boar'),
(9918, 194331, 'Recipe: Brigade Defender of the Gorilla'),
(9918, 194332, 'Recipe: Brigade Defender of the Tiger'),
(9935, 194333, 'Recipe: Embossed Plate Shield of Agility'),
(9935, 194334, 'Recipe: Embossed Plate Shield of the Monkey'),
(9935, 194335, 'Recipe: Embossed Plate Shield of the Tiger'),
(14947, 194336, 'Recipe: Warbringer''s Shield of the Monkey'),
(14947, 194337, 'Recipe: Warbringer''s Shield of the Tiger'),
(14947, 194338, 'Recipe: Warbringer''s Shield of the Gorilla'),
(15604, 194339, 'Recipe: Ancient Defender of the Whale'),
(15604, 194340, 'Recipe: Ancient Defender of the Owl'),
(15604, 194341, 'Recipe: Ancient Defender of the Falcon'),
(15618, 194342, 'Recipe: Bonelink Wall Shield of the Wolf'),
(15618, 194343, 'Recipe: Bonelink Wall Shield of the Eagle'),
(15618, 194344, 'Recipe: Bonelink Wall Shield of Intellect'),
(7536, 194345, 'Recipe: Champion''s Wall Shield of the Tiger'),
(7536, 194346, 'Recipe: Champion''s Wall Shield of the Monkey'),
(7536, 194347, 'Recipe: Champion''s Wall Shield of the Boar'),
(7537, 194348, 'Recipe: Gothic Shield of the Gorilla'),
(7537, 194349, 'Recipe: Gothic Shield of Agility'),
(7537, 194350, 'Recipe: Gothic Shield of the Boar'),
(9958, 194351, 'Recipe: Warmonger''s Buckler of the Boar'),
(9958, 194352, 'Recipe: Warmonger''s Buckler of Stamina'),
(9958, 194353, 'Recipe: Warmonger''s Buckler of the Gorilla'),
(14912, 194354, 'Recipe: Brutish Shield of the Bear'),
(14912, 194355, 'Recipe: Brutish Shield of Strength'),
(14912, 194356, 'Recipe: Brutish Shield of the Monkey'),
(13254, 194357, 'Recipe: Astral Guard of Stamina'),
(13254, 194358, 'Recipe: Astral Guard of Intellect'),
(14954, 194359, 'Recipe: Bloodforged Shield of the Gorilla'),
(14954, 194360, 'Recipe: Bloodforged Shield of the Monkey'),
(14954, 194361, 'Recipe: Bloodforged Shield of the Tiger'),
(15621, 194362, 'Recipe: Gryphon Mail Buckler of Spirit'),
(15621, 194363, 'Recipe: Gryphon Mail Buckler of Intellect'),
(15621, 194364, 'Recipe: Gryphon Mail Buckler of the Wolf'),
(9974, 194365, 'Recipe: Overlord''s Shield of the Boar'),
(9974, 194366, 'Recipe: Overlord''s Shield of the Wolf'),
(9974, 194367, 'Recipe: Overlord''s Shield of the Monkey'),
(15633, 194368, 'Recipe: Formidable Crest of the Whale'),
(15633, 194369, 'Recipe: Formidable Crest of the Eagle'),
(15633, 194370, 'Recipe: Formidable Crest of the Falcon'),
(10078, 194371, 'Recipe: Lord''s Crest of Agility'),
(10078, 194372, 'Recipe: Lord''s Crest of Strength'),
(10078, 194373, 'Recipe: Lord''s Crest of Stamina'),
(14916, 194374, 'Recipe: Jade Deflector of the Bear'),
(14916, 194375, 'Recipe: Jade Deflector of Agility'),
(14916, 194376, 'Recipe: Jade Deflector of the Eagle'),
(10093, 194377, 'Recipe: Revenant Deflector of Strength'),
(10093, 194378, 'Recipe: Revenant Deflector of the Wolf'),
(10093, 194379, 'Recipe: Revenant Deflector of the Tiger'),
(10195, 194380, 'Recipe: Crusader''s Shield of the Monkey'),
(10195, 194381, 'Recipe: Crusader''s Shield of the Gorilla'),
(10195, 194382, 'Recipe: Crusader''s Shield of the Bear'),
(10204, 194383, 'Recipe: Heavy Lamellar Shield of the Tiger'),
(10204, 194384, 'Recipe: Heavy Lamellar Shield of the Monkey'),
(10204, 194385, 'Recipe: Heavy Lamellar Shield of the Gorilla'),
(14964, 194386, 'Recipe: High Chief''s Shield of the Gorilla'),
(14964, 194387, 'Recipe: High Chief''s Shield of the Boar'),
(14964, 194388, 'Recipe: High Chief''s Shield of the Monkey'),
(15648, 194389, 'Recipe: Ironhide Shield of the Wolf'),
(15648, 194390, 'Recipe: Ironhide Shield of the Eagle'),
(15648, 194391, 'Recipe: Ironhide Shield of Intellect'),
(14930, 194392, 'Recipe: Lofty Shield of the Boar'),
(14930, 194393, 'Recipe: Lofty Shield of Agility'),
(14930, 194394, 'Recipe: Lofty Shield of the Tiger'),
(15657, 194395, 'Recipe: Merciless Shield of the Owl'),
(15657, 194396, 'Recipe: Merciless Shield of the Whale'),
(15657, 194397, 'Recipe: Merciless Shield of the Falcon'),
(10362, 194398, 'Recipe: Ornate Shield of the Bear'),
(10362, 194399, 'Recipe: Ornate Shield of the Boar'),
(10362, 194400, 'Recipe: Ornate Shield of the Tiger'),
(10364, 194401, 'Recipe: Templar Shield of the Bear'),
(10364, 194402, 'Recipe: Templar Shield of the Monkey'),
(10364, 194403, 'Recipe: Templar Shield of the Owl'),
(10365, 194404, 'Recipe: Emerald Shield of the Boar'),
(10365, 194405, 'Recipe: Emerald Shield of the Tiger'),
(10365, 194406, 'Recipe: Emerald Shield of the Gorilla'),
(10363, 194407, 'Recipe: Engraved Wall of Stamina'),
(10363, 194408, 'Recipe: Engraved Wall of the Owl'),
(10363, 194409, 'Recipe: Engraved Wall of the Monkey'),
(14973, 194410, 'Recipe: Glorious Shield of the Boar'),
(14973, 194411, 'Recipe: Glorious Shield of Strength'),
(14973, 194412, 'Recipe: Glorious Shield of the Owl'),
(15667, 194413, 'Recipe: Impenetrable Wall of the Eagle'),
(15667, 194414, 'Recipe: Impenetrable Wall of the Falcon'),
(15667, 194415, 'Recipe: Impenetrable Wall of the Whale'),
(15675, 194416, 'Recipe: Magnificent Guard of the Wolf'),
(15675, 194417, 'Recipe: Magnificent Guard of the Whale'),
(15675, 194418, 'Recipe: Magnificent Guard of the Eagle'),
(15887, 194419, 'Recipe: Heroic Guard of the Gorilla'),
(15887, 194420, 'Recipe: Heroic Guard of Agility'),
(15887, 194421, 'Recipe: Heroic Guard of the Bear'),
(10366, 194422, 'Recipe: Demon Guard of the Boar'),
(10366, 194423, 'Recipe: Demon Guard of the Tiger'),
(10366, 194424, 'Recipe: Demon Guard of the Bear'),
(10158, 194425, 'Recipe: Mercurial Guard of the Gorilla'),
(10158, 194426, 'Recipe: Mercurial Guard of the Monkey'),
(10158, 194427, 'Recipe: Mercurial Guard of the Tiger'),
(10271, 194428, 'Recipe: Masterwork Shield of the Boar'),
(10271, 194429, 'Recipe: Masterwork Shield of the Gorilla'),
(10271, 194430, 'Recipe: Masterwork Shield of the Tiger'),
(10367, 194431, 'Recipe: Hyperion Shield of Intellect'),
(10367, 194432, 'Recipe: Hyperion Shield of Agility'),
(10367, 194433, 'Recipe: Hyperion Shield of the Gorilla'),
(14982, 194434, 'Recipe: Exalted Shield of Strength'),
(14982, 194435, 'Recipe: Exalted Shield of the Bear'),
(14982, 194436, 'Recipe: Exalted Shield of the Monkey'),
(15687, 194437, 'Recipe: Triumphant Shield of the Wolf'),
(15687, 194438, 'Recipe: Triumphant Shield of the Eagle'),
(15687, 194439, 'Recipe: Triumphant Shield of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9858, 15145, 15552, 9873, 15563, 7463, 7465, 15367, 15569, 14902, 15584, 9899, 7496, 15592, 7495, 9918, 9935, 14947, 15604, 15618, 7536, 7537, 9958, 14912, 13254, 14954, 15621, 9974, 15633, 10078, 14916, 10093, 10195, 10204, 14964, 15648, 14930, 15657, 10362, 10364, 10365, 10363, 14973, 15667, 15675, 15887, 10366, 10158, 10271, 10367, 14982, 15687) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
