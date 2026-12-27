-- Книги эскизов Кожевника: кольчуга 36+, пояс
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 10329 AND `stat_type2` = 7 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14773 AND `stat_type2` = 4 AND `stat_value2` = 6;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14783 AND `stat_type2` = 7 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 13134 AND `stat_type2` = 7 AND `stat_value2` = 7;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1963440, 1963540);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1963440, 196344, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Belt of the Gladiator'),
(1963440, 4304, 0, 33.3333, 0, 1, 1, 1, 1, 'Thick Leather'),
(1963440, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1963440, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1963540, 196354, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sash of the Windreaver'),
(1963540, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1963540, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(10329, 196338, 'Recipe: Scarlet Belt'),
(4727, 196339, 'Recipe: Chief Brigadier Girdle'),
(14773, 196340, 'Recipe: Ravager''s Cord'),
(6425, 196341, 'Recipe: Blackforge Girdle'),
(14783, 196342, 'Recipe: Khan''s Belt'),
(8129, 196343, 'Recipe: Myrmidon''s Girdle'),
(13134, 196344, 'Recipe: Belt of the Gladiator'),
(14793, 196345, 'Recipe: Protector Waistband'),
(12416, 196346, 'Recipe: Radiant Belt'),
(8268, 196347, 'Recipe: Ebonhold Girdle'),
(14803, 196348, 'Recipe: Bloodlust Belt'),
(15082, 196349, 'Recipe: Heavy Scorpid Belt'),
(19043, 196350, 'Recipe: Heavy Timbermaw Belt'),
(8306, 196351, 'Recipe: Hero''s Belt'),
(14808, 196352, 'Recipe: Warstrike Belt'),
(16989, 196353, 'Recipe: Fiery Chain Girdle'),
(18676, 196354, 'Recipe: Sash of the Windreaver'),
(22195, 196355, 'Recipe: Light Obsidian Belt');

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
(15575, 196356, 'Recipe: Sparkleshell Belt of the Boar'),
(15575, 196357, 'Recipe: Sparkleshell Belt of the Bear'),
(15575, 196358, 'Recipe: Sparkleshell Belt of Strength'),
(7462, 196359, 'Recipe: Knight''s Girdle of the Boar'),
(7462, 196360, 'Recipe: Knight''s Girdle of the Gorilla'),
(7462, 196361, 'Recipe: Knight''s Girdle of the Eagle'),
(15598, 196362, 'Recipe: Steadfast Girdle of the Whale'),
(15598, 196363, 'Recipe: Steadfast Girdle of the Eagle'),
(15598, 196364, 'Recipe: Steadfast Girdle of Strength'),
(9901, 196365, 'Recipe: Jazeraint Belt of Intellect'),
(9901, 196366, 'Recipe: Jazeraint Belt of the Eagle'),
(9901, 196367, 'Recipe: Jazeraint Belt of the Owl'),
(7494, 196368, 'Recipe: Captain''s Waistguard of the Wolf'),
(7494, 196369, 'Recipe: Captain''s Waistguard of the Owl'),
(7494, 196370, 'Recipe: Captain''s Waistguard of the Falcon'),
(15606, 196371, 'Recipe: Ancient Belt of the Boar'),
(15606, 196372, 'Recipe: Ancient Belt of the Whale'),
(15606, 196373, 'Recipe: Ancient Belt of the Tiger'),
(15613, 196374, 'Recipe: Bonelink Belt of the Whale'),
(15613, 196375, 'Recipe: Bonelink Belt of the Owl'),
(15613, 196376, 'Recipe: Bonelink Belt of the Tiger'),
(9931, 196377, 'Recipe: Brigade Girdle of Intellect'),
(9931, 196378, 'Recipe: Brigade Girdle of the Falcon'),
(9931, 196379, 'Recipe: Brigade Girdle of the Tiger'),
(7546, 196380, 'Recipe: Champion''s Girdle of the Boar'),
(7546, 196381, 'Recipe: Champion''s Girdle of the Bear'),
(7546, 196382, 'Recipe: Champion''s Girdle of the Falcon'),
(9961, 196383, 'Recipe: Warmonger''s Belt of the Wolf'),
(9961, 196384, 'Recipe: Warmonger''s Belt of the Whale'),
(9961, 196385, 'Recipe: Warmonger''s Belt of the Eagle'),
(15619, 196386, 'Recipe: Gryphon Mail Belt of the Monkey'),
(15619, 196387, 'Recipe: Gryphon Mail Belt of the Owl'),
(15619, 196388, 'Recipe: Gryphon Mail Belt of the Tiger'),
(15636, 196389, 'Recipe: Formidable Belt of the Boar'),
(15636, 196390, 'Recipe: Formidable Belt of the Wolf'),
(15636, 196391, 'Recipe: Formidable Belt of the Falcon'),
(10081, 196392, 'Recipe: Lord''s Girdle of Intellect'),
(10081, 196393, 'Recipe: Lord''s Girdle of the Bear'),
(10081, 196394, 'Recipe: Lord''s Girdle of the Tiger'),
(15641, 196395, 'Recipe: Ironhide Belt of the Boar'),
(15641, 196396, 'Recipe: Ironhide Belt of Intellect'),
(15641, 196397, 'Recipe: Ironhide Belt of the Bear'),
(10197, 196398, 'Recipe: Crusader''s Belt of the Boar'),
(10197, 196399, 'Recipe: Crusader''s Belt of the Bear'),
(10197, 196400, 'Recipe: Crusader''s Belt of the Monkey'),
(15654, 196401, 'Recipe: Merciless Belt of the Whale'),
(15654, 196402, 'Recipe: Merciless Belt of the Eagle'),
(15654, 196403, 'Recipe: Merciless Belt of the Falcon'),
(10122, 196404, 'Recipe: Ornate Girdle of Intellect'),
(10122, 196405, 'Recipe: Ornate Girdle of the Bear'),
(10122, 196406, 'Recipe: Ornate Girdle of the Falcon'),
(15663, 196407, 'Recipe: Impenetrable Belt of the Wolf'),
(15663, 196408, 'Recipe: Impenetrable Belt of the Monkey'),
(15663, 196409, 'Recipe: Impenetrable Belt of the Owl'),
(10233, 196410, 'Recipe: Engraved Girdle of the Monkey'),
(10233, 196411, 'Recipe: Engraved Girdle of the Eagle'),
(10233, 196412, 'Recipe: Engraved Girdle of the Tiger'),
(15673, 196413, 'Recipe: Magnificent Belt of the Boar'),
(15673, 196414, 'Recipe: Magnificent Belt of the Wolf'),
(15673, 196415, 'Recipe: Magnificent Belt of the Tiger'),
(15683, 196416, 'Recipe: Triumphant Girdle of the Boar'),
(15683, 196417, 'Recipe: Triumphant Girdle of the Owl'),
(15683, 196418, 'Recipe: Triumphant Girdle of the Tiger'),
(10154, 196419, 'Recipe: Mercurial Girdle of the Monkey'),
(10154, 196420, 'Recipe: Mercurial Girdle of the Falcon'),
(10154, 196421, 'Recipe: Mercurial Girdle of the Tiger'),
(10269, 196422, 'Recipe: Masterwork Girdle of the Wolf'),
(10269, 196423, 'Recipe: Masterwork Girdle of the Owl'),
(10269, 196424, 'Recipe: Masterwork Girdle of the Falcon'),
(20670, 196425, 'Recipe: Abyssal Mail Clutch of Restoration'),
(20670, 196426, 'Recipe: Abyssal Mail Clutch of Sorcery'),
(20670, 196427, 'Recipe: Abyssal Mail Clutch of Striking');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15575, 7462, 15598, 9901, 7494, 15606, 15613, 9931, 7546, 9961, 15619, 15636, 10081, 15641, 10197, 15654, 10122, 15663, 10233, 15673, 15683, 10154, 10269, 20670) AND `Reference` = 0;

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
