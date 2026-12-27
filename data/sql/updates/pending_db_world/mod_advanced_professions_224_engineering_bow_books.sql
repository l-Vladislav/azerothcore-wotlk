-- Книги эскизов Инженера: луки
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 2 WHERE `entry` = 3021 AND `stat_type1` = 3 AND `stat_value1` = 1;

-- Таблица ссылок книги (номер книги × 10): книга, металл основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1996480, 1996520, 1996530, 1996560, 1996570, 1996610, 1996620, 1996630, 1996640, 1996650, 1996660, 1996680, 1996700);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1996480, 199648, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Hunting Bow'),
(1996480, 2840, 0, 33.3333, 0, 1, 1, 1, 1, 'Copper Bar'),
(1996480, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1996520, 199652, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ranger Bow'),
(1996520, 2841, 0, 33.3333, 0, 1, 1, 1, 1, 'Bronze Bar'),
(1996520, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1996530, 199653, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Naga Heartpiercer'),
(1996530, 2841, 0, 33.3333, 0, 1, 1, 1, 1, 'Bronze Bar'),
(1996530, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1996530, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1996560, 199656, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ravenwood Bow'),
(1996560, 3575, 0, 33.3333, 0, 1, 1, 1, 1, 'Iron Bar'),
(1996560, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade'),
(1996560, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1996570, 199657, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Harpyclaw Short Bow'),
(1996570, 3575, 0, 33.3333, 0, 1, 1, 1, 1, 'Iron Bar'),
(1996570, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1996570, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(1996610, 199661, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Skystriker Bow'),
(1996610, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1996610, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1996620, 199662, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Bow of Searing Arrows'),
(1996620, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1996620, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1996620, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(1996630, 199663, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Stinging Bow'),
(1996630, 3860, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Bar'),
(1996630, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1996640, 199664, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Needle Threader'),
(1996640, 3860, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Bar'),
(1996640, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1996640, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1996650, 199665, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Hurricane'),
(1996650, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1996650, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1996650, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1996660, 199666, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gryphonwing Long Bow'),
(1996660, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1996660, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1996680, 199668, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ogre Toothpick Shooter'),
(1996680, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1996680, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1996700, 199670, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Eaglehorn Long Bow'),
(1996700, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1996700, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(8180, 199648, 'Recipe: Hunting Bow'),
(3036, 199649, 'Recipe: Heavy Shortbow'),
(4576, 199650, 'Recipe: Light Bow'),
(3039, 199651, 'Recipe: Short Ash Bow'),
(3021, 199652, 'Recipe: Ranger Bow'),
(3078, 199653, 'Recipe: Naga Heartpiercer'),
(8183, 199654, 'Recipe: Precision Bow'),
(15284, 199655, 'Recipe: Long Battle Bow'),
(4474, 199656, 'Recipe: Ravenwood Bow'),
(13019, 199657, 'Recipe: Harpyclaw Short Bow'),
(15285, 199658, 'Recipe: Archer''s Longbow'),
(3037, 199659, 'Recipe: Whipwood Recurve Bow'),
(15286, 199660, 'Recipe: Long Redwood Bow'),
(13020, 199661, 'Recipe: Skystriker Bow'),
(2825, 199662, 'Recipe: Bow of Searing Arrows'),
(10624, 199663, 'Recipe: Stinging Bow'),
(13021, 199664, 'Recipe: Needle Threader'),
(2824, 199665, 'Recipe: Hurricane'),
(13022, 199666, 'Recipe: Gryphonwing Long Bow'),
(13175, 199667, 'Recipe: Voone''s Twitchbow'),
(18482, 199668, 'Recipe: Ogre Toothpick Shooter'),
(20663, 199669, 'Recipe: Deep Strike Bow'),
(13023, 199670, 'Recipe: Eaglehorn Long Bow');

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

-- Строка с условием добычи получает саму книгу, без таблицы материалов.
DELETE s FROM `ap_tmp_share` s
JOIN `conditions` c ON c.`SourceTypeOrReferenceId` = 1 AND c.`SourceGroup` = s.`Entry` AND c.`SourceEntry` = s.`Item`
WHERE s.`tbl` = 'creature';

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
-- Условие добычи оригинала переходит на его книгу.
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
  `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT c.`SourceTypeOrReferenceId`, c.`SourceGroup`, b.`book`, c.`SourceId`, c.`ElseGroup`, c.`ConditionTypeOrReference`,
  c.`ConditionTarget`, c.`ConditionValue1`, c.`ConditionValue2`, c.`ConditionValue3`, c.`NegativeCondition`, c.`ErrorType`, c.`ErrorTextId`, c.`ScriptName`, b.`comment`
FROM `conditions` c
JOIN `ap_tmp_single` b ON b.`original` = c.`SourceEntry`
JOIN `creature_loot_template` l ON l.`Entry` = c.`SourceGroup` AND l.`Item` = b.`book`
WHERE c.`SourceTypeOrReferenceId` = 1;
DELETE c FROM `conditions` c
JOIN `ap_tmp_single` b ON b.`original` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` = 1;

DROP TEMPORARY TABLE `ap_tmp_single`;

-- Оригинал со случайным суффиксом: шанс делится поровну между книгами его копий.
-- Доля в группе с равными шансами записывается явным шансом.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book`;
CREATE TEMPORARY TABLE `ap_tmp_book` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_book` VALUES
(4087, 199671, 'Recipe: Trueshot Bow of Spirit'),
(4087, 199672, 'Recipe: Trueshot Bow of the Eagle'),
(4087, 199673, 'Recipe: Trueshot Bow of the Owl'),
(15287, 199674, 'Recipe: Crusader Bow of Spirit'),
(15287, 199675, 'Recipe: Crusader Bow of the Whale'),
(15287, 199676, 'Recipe: Crusader Bow of the Owl'),
(15291, 199677, 'Recipe: Harpy Needler of the Whale'),
(15291, 199678, 'Recipe: Harpy Needler of the Eagle'),
(15291, 199679, 'Recipe: Harpy Needler of the Owl'),
(15294, 199680, 'Recipe: Siege Bow of Spirit'),
(15294, 199681, 'Recipe: Siege Bow of the Eagle'),
(15294, 199682, 'Recipe: Siege Bow of the Owl'),
(15295, 199683, 'Recipe: Quillfire Bow of Spirit'),
(15295, 199684, 'Recipe: Quillfire Bow of the Eagle'),
(15295, 199685, 'Recipe: Quillfire Bow of the Owl'),
(15288, 199686, 'Recipe: Blasthorn Bow of Marksmanship'),
(15296, 199687, 'Recipe: Hawkeye Bow of Spirit'),
(15296, 199688, 'Recipe: Hawkeye Bow of the Whale'),
(15296, 199689, 'Recipe: Hawkeye Bow of the Eagle'),
(15289, 199690, 'Recipe: Archstrike Bow of the Whale'),
(15289, 199691, 'Recipe: Archstrike Bow of the Eagle'),
(15289, 199692, 'Recipe: Archstrike Bow of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (4087, 15287, 15291, 15294, 15295, 15288, 15296, 15289) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
