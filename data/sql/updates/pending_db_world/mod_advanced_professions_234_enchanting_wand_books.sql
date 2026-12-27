-- Книги эскизов Наложения чар: жезлы
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 13064 AND `stat_type2` = 6 AND `stat_value2` = 3;

-- Таблица ссылок книги (номер книги × 10): книга, пыль основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (2100690, 2100730, 2100760, 2100780, 2100820, 2100860, 2100870, 2100880, 2100890, 2100910);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(2100690, 210069, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Shadow Wand'),
(2100690, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100690, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(2100690, 5498, 0, 0, 0, 1, 1, 1, 1, 'Small Lustrous Pearl'),
(2100730, 210073, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Skycaller'),
(2100730, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100730, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(2100760, 210076, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Thunderwood'),
(2100760, 10940, 0, 33.3333, 0, 1, 1, 1, 1, 'Strange Dust'),
(2100760, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(2100780, 210078, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Gyromatic Icemaker'),
(2100780, 11083, 0, 33.3333, 0, 1, 1, 1, 1, 'Soul Dust'),
(2100780, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(2100820, 210082, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Starfaller'),
(2100820, 11083, 0, 33.3333, 0, 1, 1, 1, 1, 'Soul Dust'),
(2100820, 185000, 0, 0, 0, 1, 1, 1, 1, 'Превосходный камень теней'),
(2100860, 210086, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Jaina''s Firestarter'),
(2100860, 11137, 0, 33.3333, 0, 1, 1, 1, 1, 'Vision Dust'),
(2100860, 185002, 0, 0, 0, 1, 1, 1, 1, 'Малый чародейный кристалл'),
(2100860, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(2100870, 210087, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wand of Allistarj'),
(2100870, 11176, 0, 33.3333, 0, 1, 1, 1, 1, 'Dream Dust'),
(2100870, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(2100880, 210088, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Torch of Austen'),
(2100880, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100880, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(2100890, 210089, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Lethtendris''s Wand'),
(2100890, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100890, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(2100910, 210091, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Cold Snap'),
(2100910, 16204, 0, 33.3333, 0, 1, 1, 1, 1, 'Illusion Dust'),
(2100910, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(5069, 210068, 'Recipe: Fire Wand'),
(5071, 210069, 'Recipe: Shadow Wand'),
(11287, 210070, 'Recipe: Lesser Magic Wand'),
(5212, 210071, 'Recipe: Blazing Wand'),
(5207, 210072, 'Recipe: Opaque Wand'),
(12984, 210073, 'Recipe: Skycaller'),
(11288, 210074, 'Recipe: Greater Magic Wand'),
(8186, 210075, 'Recipe: Dire Wand'),
(13062, 210076, 'Recipe: Thunderwood'),
(8184, 210077, 'Recipe: Firestarter'),
(9489, 210078, 'Recipe: Gyromatic Icemaker'),
(11289, 210079, 'Recipe: Lesser Mystic Wand'),
(5214, 210080, 'Recipe: Wand of Eventide'),
(5245, 210081, 'Recipe: Summoner''s Wand'),
(13063, 210082, 'Recipe: Starfaller'),
(5213, 210083, 'Recipe: Scorching Wand'),
(11290, 210084, 'Recipe: Greater Mystic Wand'),
(9381, 210085, 'Recipe: Earthen Rod'),
(13064, 210086, 'Recipe: Jaina''s Firestarter'),
(13065, 210087, 'Recipe: Wand of Allistarj'),
(13004, 210088, 'Recipe: Torch of Austen'),
(18301, 210089, 'Recipe: Lethtendris''s Wand'),
(20672, 210090, 'Recipe: Sparkling Crystal Wand'),
(19130, 210091, 'Recipe: Cold Snap');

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
(5215, 210092, 'Recipe: Ember Wand of Spirit'),
(5215, 210093, 'Recipe: Ember Wand of the Whale'),
(5215, 210094, 'Recipe: Ember Wand of the Owl'),
(5216, 210095, 'Recipe: Umbral Wand of the Whale'),
(5216, 210096, 'Recipe: Umbral Wand of the Eagle'),
(5216, 210097, 'Recipe: Umbral Wand of the Owl'),
(15279, 210098, 'Recipe: Ivory Wand of the Whale'),
(15279, 210099, 'Recipe: Ivory Wand of the Eagle'),
(15279, 210100, 'Recipe: Ivory Wand of the Owl'),
(15280, 210101, 'Recipe: Wizard''s Hand of Spirit'),
(15280, 210102, 'Recipe: Wizard''s Hand of the Whale'),
(15280, 210103, 'Recipe: Wizard''s Hand of the Owl'),
(15281, 210104, 'Recipe: Glowstar Rod of Spirit'),
(15281, 210105, 'Recipe: Glowstar Rod of Intellect'),
(15281, 210106, 'Recipe: Glowstar Rod of the Owl'),
(15282, 210107, 'Recipe: Dragon Finger of Spirit'),
(15282, 210108, 'Recipe: Dragon Finger of Intellect'),
(15282, 210109, 'Recipe: Dragon Finger of the Eagle'),
(15283, 210110, 'Recipe: Lunar Wand of the Whale'),
(15283, 210111, 'Recipe: Lunar Wand of the Eagle'),
(15283, 210112, 'Recipe: Lunar Wand of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (5215, 5216, 15279, 15280, 15281, 15282, 15283) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;

-- Жезлы профессии: книги эскизов у учителей наложения чар вместо игровых рецептов.
DELETE FROM `trainer_spell` WHERE `SpellId` IN (14293, 14807, 14809, 14810);
DELETE FROM `npc_vendor` WHERE `item` IN (210070, 210074, 210079, 210084);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`) VALUES
(1317, 0, 210070, 0, 0, 0, 0),
(3011, 0, 210070, 0, 0, 0, 0),
(3345, 0, 210070, 0, 0, 0, 0),
(3606, 0, 210070, 0, 0, 0, 0),
(4213, 0, 210070, 0, 0, 0, 0),
(4616, 0, 210070, 0, 0, 0, 0),
(5157, 0, 210070, 0, 0, 0, 0),
(5695, 0, 210070, 0, 0, 0, 0),
(7949, 0, 210070, 0, 0, 0, 0),
(11065, 0, 210070, 0, 0, 0, 0),
(11066, 0, 210070, 0, 0, 0, 0),
(11067, 0, 210070, 0, 0, 0, 0),
(11068, 0, 210070, 0, 0, 0, 0),
(11070, 0, 210070, 0, 0, 0, 0),
(11071, 0, 210070, 0, 0, 0, 0),
(11072, 0, 210070, 0, 0, 0, 0),
(11073, 0, 210070, 0, 0, 0, 0),
(11074, 0, 210070, 0, 0, 0, 0),
(16160, 0, 210070, 0, 0, 0, 0),
(16633, 0, 210070, 0, 0, 0, 0),
(16725, 0, 210070, 0, 0, 0, 0),
(18753, 0, 210070, 0, 0, 0, 0),
(18773, 0, 210070, 0, 0, 0, 0),
(19251, 0, 210070, 0, 0, 0, 0),
(19252, 0, 210070, 0, 0, 0, 0),
(19540, 0, 210070, 0, 0, 0, 0),
(33633, 0, 210070, 0, 0, 0, 0),
(33676, 0, 210070, 0, 0, 0, 0),
(1317, 0, 210074, 0, 0, 0, 0),
(3011, 0, 210074, 0, 0, 0, 0),
(3345, 0, 210074, 0, 0, 0, 0),
(3606, 0, 210074, 0, 0, 0, 0),
(4213, 0, 210074, 0, 0, 0, 0),
(4616, 0, 210074, 0, 0, 0, 0),
(5157, 0, 210074, 0, 0, 0, 0),
(5695, 0, 210074, 0, 0, 0, 0),
(7949, 0, 210074, 0, 0, 0, 0),
(11065, 0, 210074, 0, 0, 0, 0),
(11066, 0, 210074, 0, 0, 0, 0),
(11067, 0, 210074, 0, 0, 0, 0),
(11068, 0, 210074, 0, 0, 0, 0),
(11070, 0, 210074, 0, 0, 0, 0),
(11071, 0, 210074, 0, 0, 0, 0),
(11072, 0, 210074, 0, 0, 0, 0),
(11073, 0, 210074, 0, 0, 0, 0),
(11074, 0, 210074, 0, 0, 0, 0),
(16160, 0, 210074, 0, 0, 0, 0),
(16633, 0, 210074, 0, 0, 0, 0),
(16725, 0, 210074, 0, 0, 0, 0),
(18753, 0, 210074, 0, 0, 0, 0),
(18773, 0, 210074, 0, 0, 0, 0),
(19251, 0, 210074, 0, 0, 0, 0),
(19252, 0, 210074, 0, 0, 0, 0),
(19540, 0, 210074, 0, 0, 0, 0),
(33633, 0, 210074, 0, 0, 0, 0),
(33676, 0, 210074, 0, 0, 0, 0),
(11072, 0, 210079, 0, 0, 0, 0),
(11073, 0, 210079, 0, 0, 0, 0),
(11074, 0, 210079, 0, 0, 0, 0),
(18753, 0, 210079, 0, 0, 0, 0),
(18773, 0, 210079, 0, 0, 0, 0),
(19252, 0, 210079, 0, 0, 0, 0),
(19540, 0, 210079, 0, 0, 0, 0),
(33633, 0, 210079, 0, 0, 0, 0),
(33676, 0, 210079, 0, 0, 0, 0),
(11072, 0, 210084, 0, 0, 0, 0),
(11073, 0, 210084, 0, 0, 0, 0),
(11074, 0, 210084, 0, 0, 0, 0),
(18753, 0, 210084, 0, 0, 0, 0),
(18773, 0, 210084, 0, 0, 0, 0),
(19252, 0, 210084, 0, 0, 0, 0),
(19540, 0, 210084, 0, 0, 0, 0),
(33633, 0, 210084, 0, 0, 0, 0),
(33676, 0, 210084, 0, 0, 0, 0);
