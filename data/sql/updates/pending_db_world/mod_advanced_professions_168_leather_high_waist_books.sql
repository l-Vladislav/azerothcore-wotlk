-- Книги эскизов Кожевника: кожа 36+, пояс
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 14598 AND `stat_type3` = 7 AND `stat_value3` = 6;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14652 AND `stat_type2` = 7 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14661 AND `stat_type2` = 5 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 8255 AND `stat_type1` = 7 AND `stat_value1` = 7;
UPDATE `item_template` SET `stat_value1` = 24 WHERE `entry` = 18504 AND `stat_type1` = 5 AND `stat_value1` = 23;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1955710, 1955800, 1955840, 1955850, 1955860, 1955890);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1955710, 195571, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ogron''s Sash'),
(1955710, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1955710, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1955710, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1955710, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1955800, 195580, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Serpentine Sash'),
(1955800, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1955800, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1955800, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1955840, 195584, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Hyena Hide Belt'),
(1955840, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1955840, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1955850, 195585, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Sash of Mercy'),
(1955850, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1955850, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1955850, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1955860, 195586, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Flamescarred Girdle'),
(1955860, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1955860, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1955890, 195589, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Flayed Doomguard Belt'),
(1955890, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1955890, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1955890, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1955890, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(4264, 195568, 'Recipe: Barbaric Belt'),
(14598, 195569, 'Recipe: Warden''s Waistband'),
(4738, 195570, 'Recipe: Imperial Leather Belt'),
(13117, 195571, 'Recipe: Ogron''s Sash'),
(10721, 195572, 'Recipe: Gnomish Harm Prevention Belt'),
(14652, 195573, 'Recipe: Scorpashi Sash'),
(8116, 195574, 'Recipe: Heraldic Belt'),
(14661, 195575, 'Recipe: Keeper''s Cord'),
(8255, 195576, 'Recipe: Serpentskin Girdle'),
(14674, 195577, 'Recipe: Pridelord Girdle'),
(8293, 195578, 'Recipe: Traveler''s Belt'),
(15093, 195579, 'Recipe: Runic Leather Belt'),
(13118, 195580, 'Recipe: Serpentine Sash'),
(19044, 195581, 'Recipe: Might of the Timbermaw'),
(14684, 195582, 'Recipe: Indomitable Belt'),
(15088, 195583, 'Recipe: Wicked Leather Belt'),
(18451, 195584, 'Recipe: Hyena Hide Belt'),
(14553, 195585, 'Recipe: Sash of Mercy'),
(13526, 195586, 'Recipe: Flamescarred Girdle'),
(18504, 195587, 'Recipe: Girdle of Insight'),
(19149, 195588, 'Recipe: Lava Belt'),
(19134, 195589, 'Recipe: Flayed Doomguard Belt'),
(19162, 195590, 'Recipe: Corehound Belt'),
(19163, 195591, 'Recipe: Molten Belt'),
(22761, 195592, 'Recipe: Bramblewood Belt');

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
(7485, 195593, 'Recipe: Ranger Cord of Intellect'),
(7485, 195594, 'Recipe: Ranger Cord of the Falcon'),
(7485, 195595, 'Recipe: Ranger Cord of the Tiger'),
(15369, 195596, 'Recipe: Wolf Rider''s Belt of the Boar'),
(15369, 195597, 'Recipe: Wolf Rider''s Belt of the Whale'),
(15369, 195598, 'Recipe: Wolf Rider''s Belt of the Bear'),
(15161, 195599, 'Recipe: Imposing Belt of the Monkey'),
(15161, 195600, 'Recipe: Imposing Belt of the Eagle'),
(15161, 195601, 'Recipe: Imposing Belt of the Owl'),
(9916, 195602, 'Recipe: Tracker''s Belt of the Boar'),
(9916, 195603, 'Recipe: Tracker''s Belt of the Wolf'),
(9916, 195604, 'Recipe: Tracker''s Belt of the Monkey'),
(7535, 195605, 'Recipe: Cabalist Belt of the Boar'),
(7535, 195606, 'Recipe: Cabalist Belt of Intellect'),
(7535, 195607, 'Recipe: Cabalist Belt of the Owl'),
(15378, 195608, 'Recipe: Rageclaw Belt of the Boar'),
(15378, 195609, 'Recipe: Rageclaw Belt of the Eagle'),
(15378, 195610, 'Recipe: Rageclaw Belt of the Falcon'),
(15178, 195611, 'Recipe: Potent Belt of the Whale'),
(15178, 195612, 'Recipe: Potent Belt of the Monkey'),
(15178, 195613, 'Recipe: Potent Belt of the Eagle'),
(9947, 195614, 'Recipe: Chieftain''s Belt of the Boar'),
(9947, 195615, 'Recipe: Chieftain''s Belt of the Wolf'),
(9947, 195616, 'Recipe: Chieftain''s Belt of the Tiger'),
(10067, 195617, 'Recipe: Righteous Waistguard of the Wolf'),
(10067, 195618, 'Recipe: Righteous Waistguard of Intellect'),
(10067, 195619, 'Recipe: Righteous Waistguard of the Falcon'),
(10190, 195620, 'Recipe: Swashbuckler''s Belt of the Boar'),
(10190, 195621, 'Recipe: Swashbuckler''s Belt of the Bear'),
(10190, 195622, 'Recipe: Swashbuckler''s Belt of the Owl'),
(15388, 195623, 'Recipe: Jadefire Belt of Intellect'),
(15388, 195624, 'Recipe: Jadefire Belt of the Whale'),
(15388, 195625, 'Recipe: Jadefire Belt of the Owl'),
(15180, 195626, 'Recipe: Praetorian Girdle of the Boar'),
(15180, 195627, 'Recipe: Praetorian Girdle of the Monkey'),
(15180, 195628, 'Recipe: Praetorian Girdle of the Falcon'),
(10109, 195629, 'Recipe: Wanderer''s Belt of the Bear'),
(10109, 195630, 'Recipe: Wanderer''s Belt of the Monkey'),
(10109, 195631, 'Recipe: Wanderer''s Belt of the Eagle'),
(15428, 195632, 'Recipe: Peerless Belt of the Whale'),
(15428, 195633, 'Recipe: Peerless Belt of the Eagle'),
(15428, 195634, 'Recipe: Peerless Belt of the Falcon'),
(15191, 195635, 'Recipe: Grand Belt of the Wolf'),
(15191, 195636, 'Recipe: Grand Belt of the Falcon'),
(15191, 195637, 'Recipe: Grand Belt of the Tiger'),
(10221, 195638, 'Recipe: Nightshade Girdle of the Wolf'),
(10221, 195639, 'Recipe: Nightshade Girdle of the Bear'),
(10221, 195640, 'Recipe: Nightshade Girdle of Strength'),
(10145, 195641, 'Recipe: Mighty Girdle of the Boar'),
(10145, 195642, 'Recipe: Mighty Girdle of the Bear'),
(10145, 195643, 'Recipe: Mighty Girdle of the Tiger'),
(15434, 195644, 'Recipe: Supreme Sash of the Boar'),
(15434, 195645, 'Recipe: Supreme Sash of the Owl'),
(15434, 195646, 'Recipe: Supreme Sash of the Tiger'),
(10259, 195647, 'Recipe: Adventurer''s Belt of the Wolf'),
(10259, 195648, 'Recipe: Adventurer''s Belt of the Monkey'),
(10259, 195649, 'Recipe: Adventurer''s Belt of the Falcon'),
(20667, 195650, 'Recipe: Abyssal Leather Belt of Restoration'),
(20667, 195651, 'Recipe: Abyssal Leather Belt of Sorcery'),
(20667, 195652, 'Recipe: Abyssal Leather Belt of Striking');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7485, 15369, 15161, 9916, 7535, 15378, 15178, 9947, 10067, 10190, 15388, 15180, 10109, 15428, 15191, 10221, 10145, 15434, 10259, 20667) AND `Reference` = 0;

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
