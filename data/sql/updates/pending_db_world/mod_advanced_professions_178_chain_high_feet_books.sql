-- Книги эскизов Кожевника: кольчуга 36+, сапоги
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 7916 AND `stat_type2` = 3 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 1678 AND `stat_type1` = 4 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 14769 AND `stat_type2` = 6 AND `stat_value2` = 4;
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 14784 AND `stat_type2` = 5 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 8209 AND `stat_type2` = 6 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 8130 AND `stat_type1` = 3 AND `stat_value1` = 14;
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 13125 AND `stat_type3` = 6 AND `stat_value3` = 7;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1965360, 1965410, 1965470, 1965560, 1965570);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1965360, 196536, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Black Ogre Kickers'),
(1965360, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1965360, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1965360, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1965410, 196541, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dusty Mail Boots'),
(1965410, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1965410, 7909, 0, 0, 0, 1, 1, 1, 1, 'Aquamarine'),
(1965470, 196547, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Elven Chain Boots'),
(1965470, 4304, 0, 33.3333, 0, 1, 1, 1, 1, 'Thick Leather'),
(1965470, 185001, 0, 0, 0, 1, 1, 1, 1, 'Превосходный нефрит'),
(1965470, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl'),
(1965560, 196556, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Boots of the Endless Moor'),
(1965560, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1965560, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1965560, 13926, 0, 0, 0, 1, 1, 1, 1, 'Golden Pearl'),
(1965560, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1965570, 196557, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Malignant Footguards'),
(1965570, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1965570, 12363, 0, 0, 0, 1, 1, 1, 1, 'Arcane Crystal'),
(1965570, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(7916, 196535, 'Recipe: Barbaric Iron Boots'),
(1678, 196536, 'Recipe: Black Ogre Kickers'),
(3846, 196537, 'Recipe: Polished Steel Boots'),
(14762, 196538, 'Recipe: Enduring Boots'),
(6412, 196539, 'Recipe: Chief Brigadier Boots'),
(3847, 196540, 'Recipe: Golden Scale Boots'),
(19509, 196541, 'Recipe: Dusty Mail Boots'),
(14769, 196542, 'Recipe: Ravager''s Sandals'),
(6423, 196543, 'Recipe: Blackforge Greaves'),
(14784, 196544, 'Recipe: Khan''s Greaves'),
(8209, 196545, 'Recipe: Tough Scorpid Boots'),
(8130, 196546, 'Recipe: Myrmidon''s Greaves'),
(13125, 196547, 'Recipe: Elven Chain Boots'),
(14794, 196548, 'Recipe: Protector Ankleguards'),
(8269, 196549, 'Recipe: Ebonhold Boots'),
(12419, 196550, 'Recipe: Radiant Boots'),
(14799, 196551, 'Recipe: Bloodlust Boots'),
(8307, 196552, 'Recipe: Hero''s Boots'),
(16984, 196553, 'Recipe: Black Dragonscale Boots'),
(14809, 196554, 'Recipe: Warstrike Sabatons'),
(19048, 196555, 'Recipe: Heavy Timbermaw Boots'),
(20621, 196556, 'Recipe: Boots of the Endless Moor'),
(20629, 196557, 'Recipe: Malignant Footguards');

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
(9864, 196558, 'Recipe: Renegade Boots of the Gorilla'),
(9864, 196559, 'Recipe: Renegade Boots of the Eagle'),
(9864, 196560, 'Recipe: Renegade Boots of the Tiger'),
(7458, 196561, 'Recipe: Knight''s Boots of the Boar'),
(7458, 196562, 'Recipe: Knight''s Boots of the Bear'),
(7458, 196563, 'Recipe: Knight''s Boots of the Eagle'),
(15565, 196564, 'Recipe: Marauder''s Boots of the Gorilla'),
(15565, 196565, 'Recipe: Marauder''s Boots of the Whale'),
(15565, 196566, 'Recipe: Marauder''s Boots of the Tiger'),
(15576, 196567, 'Recipe: Sparkleshell Sabatons of the Boar'),
(15576, 196568, 'Recipe: Sparkleshell Sabatons of the Monkey'),
(15576, 196569, 'Recipe: Sparkleshell Sabatons of the Eagle'),
(9895, 196570, 'Recipe: Jazeraint Boots of Agility'),
(9895, 196571, 'Recipe: Jazeraint Boots of the Monkey'),
(9895, 196572, 'Recipe: Jazeraint Boots of the Falcon'),
(15589, 196573, 'Recipe: Steadfast Stompers of the Wolf'),
(15589, 196574, 'Recipe: Steadfast Stompers of Spirit'),
(15589, 196575, 'Recipe: Steadfast Stompers of the Eagle'),
(7490, 196576, 'Recipe: Captain''s Boots of Spirit'),
(7490, 196577, 'Recipe: Captain''s Boots of Agility'),
(7490, 196578, 'Recipe: Captain''s Boots of the Falcon'),
(9926, 196579, 'Recipe: Brigade Boots of Agility'),
(9926, 196580, 'Recipe: Brigade Boots of Stamina'),
(9926, 196581, 'Recipe: Brigade Boots of the Owl'),
(15599, 196582, 'Recipe: Ancient Greaves of the Wolf'),
(15599, 196583, 'Recipe: Ancient Greaves of Spirit'),
(15599, 196584, 'Recipe: Ancient Greaves of the Eagle'),
(15614, 196585, 'Recipe: Bonelink Sabatons of the Whale'),
(15614, 196586, 'Recipe: Bonelink Sabatons of the Bear'),
(15614, 196587, 'Recipe: Bonelink Sabatons of the Owl'),
(7542, 196588, 'Recipe: Champion''s Greaves of the Whale'),
(7542, 196589, 'Recipe: Champion''s Greaves of the Eagle'),
(7542, 196590, 'Recipe: Champion''s Greaves of the Owl'),
(15626, 196591, 'Recipe: Gryphon Mail Greaves of Spirit'),
(15626, 196592, 'Recipe: Gryphon Mail Greaves of the Monkey'),
(15626, 196593, 'Recipe: Gryphon Mail Greaves of the Falcon'),
(9962, 196594, 'Recipe: Warmonger''s Greaves of the Wolf'),
(9962, 196595, 'Recipe: Warmonger''s Greaves of Agility'),
(9962, 196596, 'Recipe: Warmonger''s Greaves of the Bear'),
(15630, 196597, 'Recipe: Formidable Sabatons of Agility'),
(15630, 196598, 'Recipe: Formidable Sabatons of the Monkey'),
(15630, 196599, 'Recipe: Formidable Sabatons of the Eagle'),
(10082, 196600, 'Recipe: Lord''s Boots of Spirit'),
(10082, 196601, 'Recipe: Lord''s Boots of Agility'),
(10082, 196602, 'Recipe: Lord''s Boots of Stamina'),
(10786, 196603, 'Recipe: Atal''ai Boots of Spirit'),
(10786, 196604, 'Recipe: Atal''ai Boots of the Whale'),
(10786, 196605, 'Recipe: Atal''ai Boots of the Owl'),
(15642, 196606, 'Recipe: Ironhide Greaves of the Monkey'),
(15642, 196607, 'Recipe: Ironhide Greaves of the Eagle'),
(15642, 196608, 'Recipe: Ironhide Greaves of the Owl'),
(10192, 196609, 'Recipe: Crusader''s Boots of the Monkey'),
(10192, 196610, 'Recipe: Crusader''s Boots of the Eagle'),
(10192, 196611, 'Recipe: Crusader''s Boots of the Owl'),
(15694, 196612, 'Recipe: Merciless Greaves of the Wolf'),
(15694, 196613, 'Recipe: Merciless Greaves of the Whale'),
(15694, 196614, 'Recipe: Merciless Greaves of the Bear'),
(10119, 196615, 'Recipe: Ornate Greaves of the Whale'),
(10119, 196616, 'Recipe: Ornate Greaves of the Bear'),
(10119, 196617, 'Recipe: Ornate Greaves of the Falcon'),
(10234, 196618, 'Recipe: Engraved Boots of the Wolf'),
(10234, 196619, 'Recipe: Engraved Boots of the Gorilla'),
(10234, 196620, 'Recipe: Engraved Boots of the Bear'),
(15658, 196621, 'Recipe: Impenetrable Sabatons of the Gorilla'),
(15658, 196622, 'Recipe: Impenetrable Sabatons of Agility'),
(15658, 196623, 'Recipe: Impenetrable Sabatons of the Falcon'),
(15674, 196624, 'Recipe: Magnificent Greaves of the Wolf'),
(15674, 196625, 'Recipe: Magnificent Greaves of the Gorilla'),
(15674, 196626, 'Recipe: Magnificent Greaves of the Bear'),
(20656, 196627, 'Recipe: Abyssal Mail Sabatons of Restoration'),
(20656, 196628, 'Recipe: Abyssal Mail Sabatons of Sorcery'),
(20656, 196629, 'Recipe: Abyssal Mail Sabatons of Striking'),
(10155, 196630, 'Recipe: Mercurial Greaves of the Wolf'),
(10155, 196631, 'Recipe: Mercurial Greaves of the Whale'),
(10155, 196632, 'Recipe: Mercurial Greaves of the Monkey'),
(10270, 196633, 'Recipe: Masterwork Boots of Agility'),
(10270, 196634, 'Recipe: Masterwork Boots of the Bear'),
(10270, 196635, 'Recipe: Masterwork Boots of the Eagle'),
(15678, 196636, 'Recipe: Triumphant Sabatons of the Monkey'),
(15678, 196637, 'Recipe: Triumphant Sabatons of the Eagle'),
(15678, 196638, 'Recipe: Triumphant Sabatons of the Falcon');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (9864, 7458, 15565, 15576, 9895, 15589, 7490, 9926, 15599, 15614, 7542, 15626, 9962, 15630, 10082, 10786, 15642, 10192, 15694, 10119, 10234, 15658, 15674, 20656, 10155, 10270, 15678) AND `Reference` = 0;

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
