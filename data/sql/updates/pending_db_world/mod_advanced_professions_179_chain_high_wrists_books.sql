-- Книги эскизов Кожевника: кольчуга 36+, наручи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 13199 AND `stat_type2` = 7 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 6426 AND `stat_type2` = 6 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 14778 AND `stat_type2` = 6 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value3` = 6 WHERE `entry` = 8125 AND `stat_type3` = 6 AND `stat_value3` = 5;
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 8125 AND `stat_type1` = 3 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 14788 AND `stat_type1` = 7 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 15077 AND `stat_type2` = 6 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value3` = 9 WHERE `entry` = 13135 AND `stat_type3` = 7 AND `stat_value3` = 8;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 13135 AND `stat_type2` = 6 AND `stat_value2` = 8;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1966420, 1966550, 1966570, 1966580, 1966620);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1966420, 196642, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Crushridge Bindings'),
(1966420, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1966420, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1966550, 196655, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Lordly Armguards'),
(1966550, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1966550, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1966550, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1966570, 196657, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Modest Armguards'),
(1966570, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1966570, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1966580, 196658, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Twilight Void Bracers'),
(1966580, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1966580, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1966620, 196662, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wristguards of Undead Slaying'),
(1966620, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1966620, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1966620, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(10333, 196639, 'Recipe: Scarlet Wristguards'),
(6413, 196640, 'Recipe: Chief Brigadier Bracers'),
(14770, 196641, 'Recipe: Ravager''s Armguards'),
(13199, 196642, 'Recipe: Crushridge Bindings'),
(8198, 196643, 'Recipe: Turtle Scale Bracers'),
(6426, 196644, 'Recipe: Blackforge Bracers'),
(7924, 196645, 'Recipe: Mithril Scale Bracers'),
(8205, 196646, 'Recipe: Tough Scorpid Bracers'),
(14778, 196647, 'Recipe: Khan''s Bindings'),
(8125, 196648, 'Recipe: Myrmidon''s Bracers'),
(14788, 196649, 'Recipe: Protector Armguards'),
(18711, 196650, 'Recipe: Arena Bands'),
(15077, 196651, 'Recipe: Heavy Scorpid Bracers'),
(8264, 196652, 'Recipe: Ebonhold Wristguards'),
(14807, 196653, 'Recipe: Bloodlust Bracelets'),
(8302, 196654, 'Recipe: Hero''s Bracers'),
(13135, 196655, 'Recipe: Lordly Armguards'),
(14810, 196656, 'Recipe: Warstrike Armsplints'),
(18458, 196657, 'Recipe: Modest Armguards'),
(13528, 196658, 'Recipe: Twilight Void Bracers'),
(18508, 196659, 'Recipe: Swift Flight Bracers'),
(20476, 196660, 'Recipe: Sandstalker Bracers'),
(20481, 196661, 'Recipe: Spitfire Bracers'),
(23092, 196662, 'Recipe: Wristguards of Undead Slaying');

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
(7461, 196663, 'Recipe: Knight''s Bracers of the Gorilla'),
(7461, 196664, 'Recipe: Knight''s Bracers of the Bear'),
(7461, 196665, 'Recipe: Knight''s Bracers of Strength'),
(15577, 196666, 'Recipe: Sparkleshell Bracers of Stamina'),
(15577, 196667, 'Recipe: Sparkleshell Bracers of Strength'),
(15577, 196668, 'Recipe: Sparkleshell Bracers of the Tiger'),
(15590, 196669, 'Recipe: Steadfast Bracelets of the Boar'),
(15590, 196670, 'Recipe: Steadfast Bracelets of the Gorilla'),
(15590, 196671, 'Recipe: Steadfast Bracelets of the Monkey'),
(9896, 196672, 'Recipe: Jazeraint Bracers of the Boar'),
(9896, 196673, 'Recipe: Jazeraint Bracers of the Bear'),
(9896, 196674, 'Recipe: Jazeraint Bracers of the Tiger'),
(7493, 196675, 'Recipe: Captain''s Bracers of Agility'),
(7493, 196676, 'Recipe: Captain''s Bracers of the Owl'),
(7493, 196677, 'Recipe: Captain''s Bracers of the Falcon'),
(9388, 196678, 'Recipe: Revelosh''s Armguards of Spirit'),
(9388, 196679, 'Recipe: Revelosh''s Armguards of Intellect'),
(9388, 196680, 'Recipe: Revelosh''s Armguards of Agility'),
(9927, 196681, 'Recipe: Brigade Bracers of Spirit'),
(9927, 196682, 'Recipe: Brigade Bracers of Intellect'),
(9927, 196683, 'Recipe: Brigade Bracers of the Falcon'),
(15600, 196684, 'Recipe: Ancient Vambraces of Spirit'),
(15600, 196685, 'Recipe: Ancient Vambraces of Intellect'),
(15600, 196686, 'Recipe: Ancient Vambraces of the Eagle'),
(15610, 196687, 'Recipe: Bonelink Bracers of the Wolf'),
(15610, 196688, 'Recipe: Bonelink Bracers of the Owl'),
(15610, 196689, 'Recipe: Bonelink Bracers of the Falcon'),
(7545, 196690, 'Recipe: Champion''s Bracers of the Wolf'),
(7545, 196691, 'Recipe: Champion''s Bracers of the Monkey'),
(7545, 196692, 'Recipe: Champion''s Bracers of the Eagle'),
(9956, 196693, 'Recipe: Warmonger''s Bracers of the Wolf'),
(9956, 196694, 'Recipe: Warmonger''s Bracers of the Monkey'),
(9956, 196695, 'Recipe: Warmonger''s Bracers of the Eagle'),
(15620, 196696, 'Recipe: Gryphon Mail Bracelets of the Monkey'),
(15620, 196697, 'Recipe: Gryphon Mail Bracelets of the Owl'),
(15620, 196698, 'Recipe: Gryphon Mail Bracelets of the Falcon'),
(15629, 196699, 'Recipe: Formidable Bracers of the Wolf'),
(15629, 196700, 'Recipe: Formidable Bracers of the Whale'),
(15629, 196701, 'Recipe: Formidable Bracers of the Eagle'),
(10076, 196702, 'Recipe: Lord''s Armguards of Spirit'),
(10076, 196703, 'Recipe: Lord''s Armguards of Intellect'),
(10076, 196704, 'Recipe: Lord''s Armguards of the Falcon'),
(15639, 196705, 'Recipe: Ironhide Bracers of Agility'),
(15639, 196706, 'Recipe: Ironhide Bracers of Stamina'),
(15639, 196707, 'Recipe: Ironhide Bracers of the Falcon'),
(10191, 196708, 'Recipe: Crusader''s Armguards of Spirit'),
(10191, 196709, 'Recipe: Crusader''s Armguards of Intellect'),
(10191, 196710, 'Recipe: Crusader''s Armguards of Agility'),
(15649, 196711, 'Recipe: Merciless Bracers of Intellect'),
(15649, 196712, 'Recipe: Merciless Bracers of Agility'),
(15649, 196713, 'Recipe: Merciless Bracers of Stamina'),
(10126, 196714, 'Recipe: Ornate Bracers of the Wolf'),
(10126, 196715, 'Recipe: Ornate Bracers of the Monkey'),
(10126, 196716, 'Recipe: Ornate Bracers of the Owl'),
(15659, 196717, 'Recipe: Impenetrable Bindings of the Monkey'),
(15659, 196718, 'Recipe: Impenetrable Bindings of the Eagle'),
(15659, 196719, 'Recipe: Impenetrable Bindings of the Falcon'),
(10229, 196720, 'Recipe: Engraved Bracers of Intellect'),
(10229, 196721, 'Recipe: Engraved Bracers of the Eagle'),
(10229, 196722, 'Recipe: Engraved Bracers of the Owl'),
(15668, 196723, 'Recipe: Magnificent Bracers of the Wolf'),
(15668, 196724, 'Recipe: Magnificent Bracers of Spirit'),
(15668, 196725, 'Recipe: Magnificent Bracers of the Tiger'),
(10156, 196726, 'Recipe: Mercurial Bracers of the Monkey'),
(10156, 196727, 'Recipe: Mercurial Bracers of the Eagle'),
(10156, 196728, 'Recipe: Mercurial Bracers of the Tiger'),
(15679, 196729, 'Recipe: Triumphant Bracers of the Boar'),
(15679, 196730, 'Recipe: Triumphant Bracers of the Whale'),
(15679, 196731, 'Recipe: Triumphant Bracers of Agility'),
(10265, 196732, 'Recipe: Masterwork Bracers of the Boar'),
(10265, 196733, 'Recipe: Masterwork Bracers of the Wolf'),
(10265, 196734, 'Recipe: Masterwork Bracers of the Monkey'),
(20684, 196735, 'Recipe: Abyssal Mail Armguards of Restoration'),
(20684, 196736, 'Recipe: Abyssal Mail Armguards of Sorcery'),
(20684, 196737, 'Recipe: Abyssal Mail Armguards of Striking');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7461, 15577, 15590, 9896, 7493, 9388, 9927, 15600, 15610, 7545, 9956, 15620, 15629, 10076, 15639, 10191, 15649, 10126, 15659, 10229, 15668, 10156, 15679, 10265, 20684) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
