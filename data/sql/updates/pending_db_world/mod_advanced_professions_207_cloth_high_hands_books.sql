-- Книги эскизов Портного: ткань 36+, перчатки
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 6428 AND `stat_type2` = 3 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 14431 AND `stat_type1` = 6 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 14442 AND `stat_type2` = 5 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 8249 AND `stat_type1` = 7 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 14451 AND `stat_type2` = 5 AND `stat_value2` = 10;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1985480, 1985490, 1985560);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1985480, 198548, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gloves of Shadowy Mist'),
(1985480, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1985480, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1985490, 198549, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Darkbind Fingers'),
(1985490, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1985490, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1985560, 198556, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gloves of Delusional Power'),
(1985560, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1985560, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1985560, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1985560, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(1659, 198528, 'Recipe: Engineering Gloves'),
(14422, 198529, 'Recipe: Silksand Gloves'),
(7064, 198530, 'Recipe: Crimson Silk Gloves'),
(6428, 198531, 'Recipe: Mistscape Gloves'),
(10003, 198532, 'Recipe: Black Mageweave Gloves'),
(10011, 198533, 'Recipe: Stormcloth Gloves'),
(14431, 198534, 'Recipe: Windchaser Handguards'),
(10018, 198535, 'Recipe: Red Mageweave Gloves'),
(10019, 198536, 'Recipe: Dreamweave Gloves'),
(10023, 198537, 'Recipe: Shadoweave Gloves'),
(8110, 198538, 'Recipe: Hibernal Gloves'),
(14442, 198539, 'Recipe: Venomshroud Mitts'),
(8249, 198540, 'Recipe: Imperial Red Gloves'),
(13870, 198541, 'Recipe: Frostweave Gloves'),
(14451, 198542, 'Recipe: Highborne Gloves'),
(14043, 198543, 'Recipe: Cindercloth Gloves'),
(14101, 198544, 'Recipe: Brightcloth Gloves'),
(14142, 198545, 'Recipe: Ghostweave Gloves'),
(13863, 198546, 'Recipe: Runecloth Gloves'),
(8287, 198547, 'Recipe: Arcane Gloves'),
(18306, 198548, 'Recipe: Gloves of Shadowy Mist'),
(13525, 198549, 'Recipe: Darkbind Fingers'),
(14146, 198550, 'Recipe: Gloves of Spell Mastery'),
(14461, 198551, 'Recipe: Elunarian Handgrips'),
(16979, 198552, 'Recipe: Flarecore Gloves'),
(18407, 198553, 'Recipe: Felcloth Gloves'),
(18408, 198554, 'Recipe: Inferno Gloves'),
(18409, 198555, 'Recipe: Mooncloth Gloves'),
(20618, 198556, 'Recipe: Gloves of Delusional Power');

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
(9390, 198557, 'Recipe: Revelosh''s Gloves of Spirit'),
(9390, 198558, 'Recipe: Revelosh''s Gloves of the Whale'),
(9390, 198559, 'Recipe: Revelosh''s Gloves of the Eagle'),
(9880, 198560, 'Recipe: Sorcerer Gloves of the Eagle'),
(9880, 198561, 'Recipe: Sorcerer Gloves of the Owl'),
(9880, 198562, 'Recipe: Sorcerer Gloves of the Falcon'),
(14241, 198563, 'Recipe: Darkmist Handguards of the Eagle'),
(14241, 198564, 'Recipe: Darkmist Handguards of Fiery Wrath'),
(14241, 198565, 'Recipe: Darkmist Handguards of the Falcon'),
(7471, 198566, 'Recipe: Regal Gloves of Spirit'),
(7471, 198567, 'Recipe: Regal Gloves of the Eagle'),
(7471, 198568, 'Recipe: Regal Gloves of the Falcon'),
(14253, 198569, 'Recipe: Lunar Handwraps of Spirit'),
(14253, 198570, 'Recipe: Lunar Handwraps of the Whale'),
(14253, 198571, 'Recipe: Lunar Handwraps of the Owl'),
(9910, 198572, 'Recipe: Royal Gloves of Spirit'),
(9910, 198573, 'Recipe: Royal Gloves of the Whale'),
(9910, 198574, 'Recipe: Royal Gloves of the Eagle'),
(14262, 198575, 'Recipe: Bloodwoven Mitts of the Eagle'),
(14262, 198576, 'Recipe: Bloodwoven Mitts of the Owl'),
(14262, 198577, 'Recipe: Bloodwoven Mitts of the Falcon'),
(7521, 198578, 'Recipe: Gossamer Gloves of Spirit'),
(7521, 198579, 'Recipe: Gossamer Gloves of the Eagle'),
(7521, 198580, 'Recipe: Gossamer Gloves of the Owl'),
(14272, 198581, 'Recipe: Gaea''s Handwraps of Spirit'),
(14272, 198582, 'Recipe: Gaea''s Handwraps of the Whale'),
(14272, 198583, 'Recipe: Gaea''s Handwraps of the Owl'),
(9939, 198584, 'Recipe: Abjurer''s Gloves of Spirit'),
(9939, 198585, 'Recipe: Abjurer''s Gloves of the Eagle'),
(9939, 198586, 'Recipe: Abjurer''s Gloves of Fiery Wrath'),
(14282, 198587, 'Recipe: Opulent Gloves of Spirit'),
(14282, 198588, 'Recipe: Opulent Gloves of the Eagle'),
(14282, 198589, 'Recipe: Opulent Gloves of the Owl'),
(10062, 198590, 'Recipe: Duskwoven Gloves of Spirit'),
(10062, 198591, 'Recipe: Duskwoven Gloves of Fiery Wrath'),
(10062, 198592, 'Recipe: Duskwoven Gloves of Healing'),
(14294, 198593, 'Recipe: Arachnidian Gloves of Spirit'),
(14294, 198594, 'Recipe: Arachnidian Gloves of Healing'),
(14294, 198595, 'Recipe: Arachnidian Gloves of the Owl'),
(10176, 198596, 'Recipe: Mystical Gloves of Spirit'),
(10176, 198597, 'Recipe: Mystical Gloves of the Eagle'),
(10176, 198598, 'Recipe: Mystical Gloves of the Owl'),
(10099, 198599, 'Recipe: Councillor''s Gloves of the Wolf'),
(10099, 198600, 'Recipe: Councillor''s Gloves of the Eagle'),
(10099, 198601, 'Recipe: Councillor''s Gloves of the Falcon'),
(14302, 198602, 'Recipe: Bonecaster''s Gloves of the Wolf'),
(14302, 198603, 'Recipe: Bonecaster''s Gloves of the Whale'),
(14302, 198604, 'Recipe: Bonecaster''s Gloves of the Eagle'),
(14314, 198605, 'Recipe: Celestial Handwraps of Spirit'),
(14314, 198606, 'Recipe: Celestial Handwraps of the Whale'),
(14314, 198607, 'Recipe: Celestial Handwraps of the Falcon'),
(10214, 198608, 'Recipe: Elegant Gloves of the Whale'),
(10214, 198609, 'Recipe: Elegant Gloves of the Eagle'),
(10214, 198610, 'Recipe: Elegant Gloves of the Falcon'),
(14323, 198611, 'Recipe: Resplendent Gauntlets of the Whale'),
(14323, 198612, 'Recipe: Resplendent Gauntlets of the Owl'),
(14323, 198613, 'Recipe: Resplendent Gauntlets of the Falcon'),
(20655, 198614, 'Recipe: Abyssal Cloth Handwraps of Restoration'),
(20655, 198615, 'Recipe: Abyssal Cloth Handwraps of Sorcery'),
(10140, 198616, 'Recipe: High Councillor''s Gloves of Restoration'),
(10140, 198617, 'Recipe: High Councillor''s Gloves of the Eagle'),
(10140, 198618, 'Recipe: High Councillor''s Gloves of the Owl'),
(10251, 198619, 'Recipe: Master''s Gloves of Intellect'),
(10251, 198620, 'Recipe: Master''s Gloves of the Whale'),
(10251, 198621, 'Recipe: Master''s Gloves of the Eagle'),
(14333, 198622, 'Recipe: Eternal Gloves of the Whale'),
(14333, 198623, 'Recipe: Eternal Gloves of the Eagle'),
(14333, 198624, 'Recipe: Eternal Gloves of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9390, 9880, 14241, 7471, 14253, 9910, 14262, 7521, 14272, 9939, 14282, 10062, 14294, 10176, 10099, 14302, 14314, 10214, 14323, 20655, 10140, 10251, 14333) AND `Reference` = 0;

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
