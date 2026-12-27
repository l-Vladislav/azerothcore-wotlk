-- Книги эскизов Портного: плащи 51+
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 8266 AND `stat_type2` = 3 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 8297 AND `stat_type2` = 6 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 13122 AND `stat_type1` = 3 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 14044 AND `stat_type1` = 5 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 14813 AND `stat_type1` = 4 AND `stat_value1` = 7;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 20693 AND `stat_type2` = 7 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value3` = 9 WHERE `entry` = 20691 AND `stat_type3` = 4 AND `stat_value3` = 8;

-- Таблица ссылок книги (номер книги × 10): книга, рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1991560, 1991620, 1991690, 1991710, 1991730, 1991740, 1991770, 1991780, 1991790, 1991800, 1991810, 1991830);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1991560, 199156, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wingveil Cloak'),
(1991560, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991560, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1991620, 199162, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dark Phantom Cape'),
(1991620, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991620, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1991690, 199169, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Mageflame Cloak'),
(1991690, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991690, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1991690, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1991710, 199171, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Eidolon Cloak'),
(1991710, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991710, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1991730, 199173, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Amplifying Cloak'),
(1991730, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991730, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1991730, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1991740, 199174, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Zephyr Cloak'),
(1991740, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991740, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1991770, 199177, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Cloak of Flames'),
(1991770, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991770, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1991770, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1991780, 199178, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Windshear Cape'),
(1991780, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991780, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1991780, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1991780, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1991790, 199179, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Eskhandar''s Pelt'),
(1991790, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991790, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1991790, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1991800, 199180, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Drape of Benediction'),
(1991800, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991800, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1991800, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1991810, 199181, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Puissant Cape'),
(1991810, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991810, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1991810, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1991810, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1991830, 199183, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Green Dragonskin Cloak'),
(1991830, 14048, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Runecloth'),
(1991830, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8266, 199154, 'Recipe: Ebonhold Cloak'),
(14450, 199155, 'Recipe: Highborne Cloak'),
(10802, 199156, 'Recipe: Wingveil Cloak'),
(14673, 199157, 'Recipe: Pridelord Cape'),
(14801, 199158, 'Recipe: Bloodlust Cape'),
(13860, 199159, 'Recipe: Runecloth Cloak'),
(8286, 199160, 'Recipe: Arcane Cloak'),
(8297, 199161, 'Recipe: Traveler''s Cloak'),
(13122, 199162, 'Recipe: Dark Phantom Cape'),
(14044, 199163, 'Recipe: Cindercloth Cloak'),
(14103, 199164, 'Recipe: Brightcloth Cloak'),
(14134, 199165, 'Recipe: Cloak of Fire'),
(8304, 199166, 'Recipe: Hero''s Cape'),
(14459, 199167, 'Recipe: Elunarian Cloak'),
(14813, 199168, 'Recipe: Warstrike Cape'),
(13007, 199169, 'Recipe: Mageflame Cloak'),
(14683, 199170, 'Recipe: Indomitable Cloak'),
(18339, 199171, 'Recipe: Eidolon Cloak'),
(20693, 199172, 'Recipe: Weighted Cloak'),
(18350, 199173, 'Recipe: Amplifying Cloak'),
(18677, 199174, 'Recipe: Zephyr Cloak'),
(18413, 199175, 'Recipe: Cloak of Warding'),
(20697, 199176, 'Recipe: Crystalline Threaded Cape'),
(3475, 199177, 'Recipe: Cloak of Flames'),
(20691, 199178, 'Recipe: Windshear Cape'),
(18204, 199179, 'Recipe: Eskhandar''s Pelt'),
(18208, 199180, 'Recipe: Drape of Benediction'),
(18541, 199181, 'Recipe: Puissant Cape'),
(22660, 199182, 'Recipe: Gaea''s Embrace'),
(20579, 199183, 'Recipe: Green Dragonskin Cloak');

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
(10185, 199184, 'Recipe: Swashbuckler''s Cape of Intellect'),
(10185, 199185, 'Recipe: Swashbuckler''s Cape of Agility'),
(10185, 199186, 'Recipe: Swashbuckler''s Cape of the Bear'),
(15652, 199187, 'Recipe: Merciless Cloak of the Wolf'),
(15652, 199188, 'Recipe: Merciless Cloak of Intellect'),
(15652, 199189, 'Recipe: Merciless Cloak of the Falcon'),
(10174, 199190, 'Recipe: Mystical Cape of the Eagle'),
(10174, 199191, 'Recipe: Mystical Cape of Stamina'),
(10174, 199192, 'Recipe: Mystical Cape of the Owl'),
(14300, 199193, 'Recipe: Bonecaster''s Cape of the Whale'),
(14300, 199194, 'Recipe: Bonecaster''s Cape of the Eagle'),
(14300, 199195, 'Recipe: Bonecaster''s Cape of Frozen Wrath'),
(10098, 199196, 'Recipe: Councillor''s Cloak of Spirit'),
(10098, 199197, 'Recipe: Councillor''s Cloak of the Whale'),
(10098, 199198, 'Recipe: Councillor''s Cloak of the Owl'),
(10108, 199199, 'Recipe: Wanderer''s Cloak of Agility'),
(10108, 199200, 'Recipe: Wanderer''s Cloak of the Bear'),
(10108, 199201, 'Recipe: Wanderer''s Cloak of the Monkey'),
(10120, 199202, 'Recipe: Ornate Cloak of the Wolf'),
(10120, 199203, 'Recipe: Ornate Cloak of Nature''s Wrath'),
(10120, 199204, 'Recipe: Ornate Cloak of the Falcon'),
(14313, 199205, 'Recipe: Celestial Cape of Frozen Wrath'),
(14313, 199206, 'Recipe: Celestial Cape of Fiery Wrath'),
(14313, 199207, 'Recipe: Celestial Cape of Healing'),
(15427, 199208, 'Recipe: Peerless Cloak of Agility'),
(15427, 199209, 'Recipe: Peerless Cloak of the Bear'),
(15427, 199210, 'Recipe: Peerless Cloak of the Monkey'),
(15661, 199211, 'Recipe: Impenetrable Cloak of the Wolf'),
(15661, 199212, 'Recipe: Impenetrable Cloak of the Monkey'),
(15661, 199213, 'Recipe: Impenetrable Cloak of the Falcon'),
(10231, 199214, 'Recipe: Engraved Cape of the Wolf'),
(10231, 199215, 'Recipe: Engraved Cape of the Eagle'),
(10231, 199216, 'Recipe: Engraved Cape of the Falcon'),
(14321, 199217, 'Recipe: Resplendent Cloak of Spirit'),
(14321, 199218, 'Recipe: Resplendent Cloak of Intellect'),
(14321, 199219, 'Recipe: Resplendent Cloak of Stamina'),
(15190, 199220, 'Recipe: Grand Cloak of the Whale'),
(15190, 199221, 'Recipe: Grand Cloak of the Bear'),
(15190, 199222, 'Recipe: Grand Cloak of the Owl'),
(15671, 199223, 'Recipe: Magnificent Cloak of the Wolf'),
(15671, 199224, 'Recipe: Magnificent Cloak of Agility'),
(15671, 199225, 'Recipe: Magnificent Cloak of the Falcon'),
(10212, 199226, 'Recipe: Elegant Cloak of Intellect'),
(10212, 199227, 'Recipe: Elegant Cloak of the Eagle'),
(10212, 199228, 'Recipe: Elegant Cloak of Stamina'),
(10224, 199229, 'Recipe: Nightshade Cloak of the Bear'),
(10224, 199230, 'Recipe: Nightshade Cloak of the Monkey'),
(10224, 199231, 'Recipe: Nightshade Cloak of Healing'),
(10148, 199232, 'Recipe: Mighty Cloak of Intellect'),
(10148, 199233, 'Recipe: Mighty Cloak of the Whale'),
(10148, 199234, 'Recipe: Mighty Cloak of the Tiger'),
(14331, 199235, 'Recipe: Eternal Cloak of the Eagle'),
(14331, 199236, 'Recipe: Eternal Cloak of Stamina'),
(14331, 199237, 'Recipe: Eternal Cloak of the Owl'),
(15681, 199238, 'Recipe: Triumphant Cloak of the Wolf'),
(15681, 199239, 'Recipe: Triumphant Cloak of the Monkey'),
(15681, 199240, 'Recipe: Triumphant Cloak of the Falcon'),
(10138, 199241, 'Recipe: High Councillor''s Cloak of Spirit'),
(10138, 199242, 'Recipe: High Councillor''s Cloak of the Whale'),
(10138, 199243, 'Recipe: High Councillor''s Cloak of the Owl'),
(10159, 199244, 'Recipe: Mercurial Cloak of the Wolf'),
(10159, 199245, 'Recipe: Mercurial Cloak of the Eagle'),
(10159, 199246, 'Recipe: Mercurial Cloak of the Falcon'),
(10258, 199247, 'Recipe: Adventurer''s Cape of the Whale'),
(10258, 199248, 'Recipe: Adventurer''s Cape of the Bear'),
(10258, 199249, 'Recipe: Adventurer''s Cape of the Tiger'),
(10249, 199250, 'Recipe: Master''s Cloak of the Whale'),
(10249, 199251, 'Recipe: Master''s Cloak of the Eagle'),
(10249, 199252, 'Recipe: Master''s Cloak of the Owl'),
(10267, 199253, 'Recipe: Masterwork Cape of the Wolf'),
(10267, 199254, 'Recipe: Masterwork Cape of the Monkey'),
(10267, 199255, 'Recipe: Masterwork Cape of the Falcon'),
(15437, 199256, 'Recipe: Supreme Cape of the Bear'),
(15437, 199257, 'Recipe: Supreme Cape of the Monkey'),
(15437, 199258, 'Recipe: Supreme Cape of the Eagle');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (10185, 15652, 10174, 14300, 10098, 10108, 10120, 14313, 15427, 15661, 10231, 14321, 15190, 15671, 10212, 10224, 10148, 14331, 15681, 10138, 10159, 10258, 10249, 10267, 15437) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
