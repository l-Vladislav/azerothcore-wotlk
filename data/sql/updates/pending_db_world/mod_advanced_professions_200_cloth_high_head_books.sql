-- Книги эскизов Портного: ткань 36+, шлем
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 2955 AND `stat_type1` = 7 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value1` = 13 WHERE `entry` = 5608 AND `stat_type1` = 7 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 5608 AND `stat_type2` = 6 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 2623 AND `stat_type2` = 6 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 10545 AND `stat_type2` = 7 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 10545 AND `stat_type1` = 3 AND `stat_value1` = 9;
UPDATE `item_template` SET `stat_value3` = 13 WHERE `entry` = 14421 AND `stat_type3` = 6 AND `stat_value3` = 10;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14421 AND `stat_type2` = 5 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 10008 AND `stat_type2` = 4 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 6429 AND `stat_type2` = 5 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value2` = 11 WHERE `entry` = 10503 AND `stat_type2` = 5 AND `stat_value2` = 12;
UPDATE `item_template` SET `stat_value3` = 5 WHERE `entry` = 14436 AND `stat_type3` = 6 AND `stat_value3` = 7;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 10033 AND `stat_type1` = 5 AND `stat_value1` = 20;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14441 AND `stat_type2` = 7 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 8254 AND `stat_type2` = 6 AND `stat_value2` = 15;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 10782 AND `stat_type1` = 7 AND `stat_value1` = 16;
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 8292 AND `stat_type2` = 5 AND `stat_value2` = 17;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 16008 AND `stat_type1` = 6 AND `stat_value1` = 17;
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 14140 AND `stat_type2` = 6 AND `stat_value2` = 15;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1979090, 1979190, 1979260, 1979300, 1979320);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1979090, 197909, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Cassandra''s Grace'),
(1979090, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1979090, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1979090, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1979190, 197919, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Eye of Flame'),
(1979190, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1979190, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1979190, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1979260, 197926, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Twilight Cultist Cowl'),
(1979260, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1979260, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1979260, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1979300, 197930, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Frost Runed Headdress'),
(1979300, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1979300, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1979320, 197932, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Crystal Adorned Crown'),
(1979320, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1979320, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(2955, 197891, 'Recipe: First Mate Hat'),
(5608, 197892, 'Recipe: Living Cowl'),
(2623, 197893, 'Recipe: Holy Diadem'),
(10500, 197894, 'Recipe: Fire Goggles'),
(10543, 197895, 'Recipe: Goblin Construction Helmet'),
(2624, 197896, 'Recipe: Thinking Cap'),
(10545, 197897, 'Recipe: Gnomish Goggles'),
(14421, 197898, 'Recipe: Silksand Circlet'),
(10008, 197899, 'Recipe: White Bandit Mask'),
(10502, 197900, 'Recipe: Spellpower Goggles Xtreme'),
(6429, 197901, 'Recipe: Mistscape Wizard Hat'),
(10501, 197902, 'Recipe: Catseye Ultra Goggles'),
(10024, 197903, 'Recipe: Black Mageweave Headband'),
(10503, 197904, 'Recipe: Rose Colored Goggles'),
(10506, 197905, 'Recipe: Deepdive Helmet'),
(14436, 197906, 'Recipe: Windchaser Coronet'),
(10588, 197907, 'Recipe: Goblin Rocket Helmet'),
(10726, 197908, 'Recipe: Gnomish Mind Control Cap'),
(13102, 197909, 'Recipe: Cassandra''s Grace'),
(8115, 197910, 'Recipe: Hibernal Cowl'),
(10030, 197911, 'Recipe: Admiral''s Hat'),
(10032, 197912, 'Recipe: Stormcloth Headband'),
(10033, 197913, 'Recipe: Red Mageweave Headband'),
(10025, 197914, 'Recipe: Shadoweave Mask'),
(10041, 197915, 'Recipe: Dreamweave Circlet'),
(14441, 197916, 'Recipe: Venomshroud Mask'),
(8254, 197917, 'Recipe: Imperial Red Circlet'),
(15999, 197918, 'Recipe: Spellpower Goggles Xtreme Plus'),
(3075, 197919, 'Recipe: Eye of Flame'),
(10782, 197920, 'Recipe: Hakkari Shroud'),
(14449, 197921, 'Recipe: Highborne Crown'),
(8292, 197922, 'Recipe: Arcane Cover'),
(14111, 197923, 'Recipe: Felcloth Hood'),
(16008, 197924, 'Recipe: Master Engineer''s Goggles'),
(13866, 197925, 'Recipe: Runecloth Headband'),
(20408, 197926, 'Recipe: Twilight Cultist Cowl'),
(14130, 197927, 'Recipe: Wizardweave Turban'),
(14140, 197928, 'Recipe: Mooncloth Circlet'),
(14460, 197929, 'Recipe: Elunarian Diadem'),
(19105, 197930, 'Recipe: Frost Runed Headdress'),
(19999, 197931, 'Recipe: Bloodvine Goggles'),
(19132, 197932, 'Recipe: Crystal Adorned Crown'),
(22757, 197933, 'Recipe: Sylvan Crown'),
(23761, 197934, 'Recipe: Power Amplification Goggles');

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
(14220, 197935, 'Recipe: Geomancer''s Cap of Intellect'),
(14220, 197936, 'Recipe: Geomancer''s Cap of Arcane Wrath'),
(14220, 197937, 'Recipe: Geomancer''s Cap of Stamina'),
(9878, 197938, 'Recipe: Sorcerer Hat of the Wolf'),
(9878, 197939, 'Recipe: Sorcerer Hat of Arcane Wrath'),
(9878, 197940, 'Recipe: Sorcerer Hat of Healing'),
(14228, 197941, 'Recipe: Embersilk Coronet of the Eagle'),
(14228, 197942, 'Recipe: Embersilk Coronet of Shadow Wrath'),
(14228, 197943, 'Recipe: Embersilk Coronet of Healing'),
(7470, 197944, 'Recipe: Regal Wizard Hat of the Wolf'),
(7470, 197945, 'Recipe: Regal Wizard Hat of the Whale'),
(7470, 197946, 'Recipe: Regal Wizard Hat of Stamina'),
(14246, 197947, 'Recipe: Darkmist Wizard Hat of the Wolf'),
(14246, 197948, 'Recipe: Darkmist Wizard Hat of the Eagle'),
(14246, 197949, 'Recipe: Darkmist Wizard Hat of the Owl'),
(9915, 197950, 'Recipe: Royal Headband of the Wolf'),
(9915, 197951, 'Recipe: Royal Headband of the Whale'),
(9915, 197952, 'Recipe: Royal Headband of the Eagle'),
(14252, 197953, 'Recipe: Lunar Coronet of the Wolf'),
(14252, 197954, 'Recipe: Lunar Coronet of the Whale'),
(14252, 197955, 'Recipe: Lunar Coronet of the Owl'),
(7520, 197956, 'Recipe: Gossamer Headpiece of the Wolf'),
(7520, 197957, 'Recipe: Gossamer Headpiece of Intellect'),
(7520, 197958, 'Recipe: Gossamer Headpiece of Stamina'),
(14263, 197959, 'Recipe: Bloodwoven Mask of the Wolf'),
(14263, 197960, 'Recipe: Bloodwoven Mask of the Whale'),
(14263, 197961, 'Recipe: Bloodwoven Mask of the Eagle'),
(10504, 197962, 'Recipe: Green Lens of the Whale'),
(10504, 197963, 'Recipe: Green Lens of the Eagle'),
(10504, 197964, 'Recipe: Green Lens of the Owl'),
(14271, 197965, 'Recipe: Gaea''s Circlet of Intellect'),
(14271, 197966, 'Recipe: Gaea''s Circlet of the Whale'),
(14271, 197967, 'Recipe: Gaea''s Circlet of the Eagle'),
(9940, 197968, 'Recipe: Abjurer''s Hood of the Wolf'),
(9940, 197969, 'Recipe: Abjurer''s Hood of the Whale'),
(9940, 197970, 'Recipe: Abjurer''s Hood of the Eagle'),
(10061, 197971, 'Recipe: Duskwoven Turban of Intellect'),
(10061, 197972, 'Recipe: Duskwoven Turban of Stamina'),
(10061, 197973, 'Recipe: Duskwoven Turban of Healing'),
(14281, 197974, 'Recipe: Opulent Crown of Intellect'),
(14281, 197975, 'Recipe: Opulent Crown of Fiery Wrath'),
(14281, 197976, 'Recipe: Opulent Crown of Stamina'),
(10175, 197977, 'Recipe: Mystical Headwrap of the Wolf'),
(10175, 197978, 'Recipe: Mystical Headwrap of the Whale'),
(10175, 197979, 'Recipe: Mystical Headwrap of Stamina'),
(14293, 197980, 'Recipe: Arachnidian Circlet of the Wolf'),
(14293, 197981, 'Recipe: Arachnidian Circlet of Intellect'),
(14293, 197982, 'Recipe: Arachnidian Circlet of the Whale'),
(10097, 197983, 'Recipe: Councillor''s Circlet of the Whale'),
(10097, 197984, 'Recipe: Councillor''s Circlet of the Eagle'),
(10097, 197985, 'Recipe: Councillor''s Circlet of the Owl'),
(14307, 197986, 'Recipe: Bonecaster''s Crown of the Wolf'),
(14307, 197987, 'Recipe: Bonecaster''s Crown of the Owl'),
(14307, 197988, 'Recipe: Bonecaster''s Crown of the Falcon'),
(10219, 197989, 'Recipe: Elegant Circlet of the Wolf'),
(10219, 197990, 'Recipe: Elegant Circlet of the Owl'),
(10219, 197991, 'Recipe: Elegant Circlet of the Tiger'),
(14312, 197992, 'Recipe: Celestial Crown of Spirit'),
(14312, 197993, 'Recipe: Celestial Crown of Sorcery'),
(14312, 197994, 'Recipe: Celestial Crown of the Falcon'),
(10139, 197995, 'Recipe: High Councillor''s Circlet of Sorcery'),
(10139, 197996, 'Recipe: High Councillor''s Circlet of Concentration'),
(10139, 197997, 'Recipe: High Councillor''s Circlet of the Owl'),
(14322, 197998, 'Recipe: Resplendent Circlet of the Wolf'),
(14322, 197999, 'Recipe: Resplendent Circlet of the Whale'),
(14322, 198000, 'Recipe: Resplendent Circlet of Sorcery'),
(10250, 198001, 'Recipe: Master''s Hat of Spirit'),
(10250, 198002, 'Recipe: Master''s Hat of Sorcery'),
(10250, 198003, 'Recipe: Master''s Hat of the Eagle'),
(14332, 198004, 'Recipe: Eternal Crown of the Wolf'),
(14332, 198005, 'Recipe: Eternal Crown of the Whale'),
(14332, 198006, 'Recipe: Eternal Crown of the Eagle');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (14220, 9878, 14228, 7470, 14246, 9915, 14252, 7520, 14263, 10504, 14271, 9940, 10061, 14281, 10175, 14293, 10097, 14307, 10219, 14312, 10139, 14322, 10250, 14332) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
