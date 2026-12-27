-- Книги эскизов Инженера: арбалеты
-- Таблица ссылок книги (номер книги × 10): книга, металл основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1996940, 1996950, 1996960, 1996970, 1996980);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1996940, 199694, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Crystalpine Stinger'),
(1996940, 3575, 0, 33.3333, 0, 1, 1, 1, 1, 'Iron Bar'),
(1996940, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1996950, 199695, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Swiftwind'),
(1996950, 3859, 0, 33.3333, 0, 1, 1, 1, 1, 'Steel Bar'),
(1996950, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1996960, 199696, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Skull Splitting Crossbow'),
(1996960, 3860, 0, 33.3333, 0, 1, 1, 1, 1, 'Mithril Bar'),
(1996960, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1996970, 199697, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Heartseeking Crossbow'),
(1996970, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1996970, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1996970, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1996980, 199698, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Polished Ironwood Crossbow'),
(1996980, 12359, 0, 33.3333, 0, 1, 1, 1, 1, 'Thorium Bar'),
(1996980, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1996980, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(6315, 199693, 'Recipe: Steelarrow Crossbow'),
(13037, 199694, 'Recipe: Crystalpine Stinger'),
(13038, 199695, 'Recipe: Swiftwind'),
(13039, 199696, 'Recipe: Skull Splitting Crossbow'),
(13040, 199697, 'Recipe: Heartseeking Crossbow'),
(20599, 199698, 'Recipe: Polished Ironwood Crossbow');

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
