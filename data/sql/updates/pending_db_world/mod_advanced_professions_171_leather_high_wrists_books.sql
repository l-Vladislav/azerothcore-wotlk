-- Книги эскизов Кожевника: кожа 36+, наручи
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 8118 AND `stat_type1` = 7 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value1` = 6 WHERE `entry` = 14663 AND `stat_type1` = 6 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 8257 AND `stat_type1` = 7 AND `stat_value1` = 11;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1958480, 1958570, 1958610, 1958620, 1958630, 1958650);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1958480, 195848, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Branded Leather Bracers'),
(1958480, 4234, 0, 33.3333, 0, 1, 1, 1, 1, 'Heavy Leather'),
(1958480, 3864, 0, 0, 0, 1, 1, 1, 1, 'Citrine'),
(1958570, 195857, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Deepfury Bracers'),
(1958570, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1958570, 12364, 0, 0, 0, 1, 1, 1, 1, 'Huge Emerald'),
(1958610, 195861, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Chillhide Bracers'),
(1958610, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1958610, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1958620, 195862, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Yeti Hide Bracers'),
(1958620, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1958620, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1958630, 195863, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Wristwraps of Undead Slaying'),
(1958630, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1958630, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1958630, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal'),
(1958650, 195865, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dragonspur Wraps'),
(1958650, 8170, 0, 33.3333, 0, 1, 1, 1, 1, 'Rugged Leather'),
(1958650, 7910, 0, 0, 0, 1, 1, 1, 1, 'Star Ruby'),
(1958650, 12799, 0, 0, 0, 1, 1, 1, 1, 'Large Opal');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(14600, 195847, 'Recipe: Warden''s Wristbands'),
(19508, 195848, 'Recipe: Branded Leather Bracers'),
(4061, 195849, 'Recipe: Imperial Leather Bracers'),
(14654, 195850, 'Recipe: Scorpashi Wristbands'),
(8118, 195851, 'Recipe: Heraldic Bracers'),
(14663, 195852, 'Recipe: Keeper''s Bindings'),
(8257, 195853, 'Recipe: Serpentskin Bracers'),
(18710, 195854, 'Recipe: Arena Bracers'),
(14672, 195855, 'Recipe: Pridelord Bands'),
(15084, 195856, 'Recipe: Wicked Leather Bracers'),
(13120, 195857, 'Recipe: Deepfury Bracers'),
(15092, 195858, 'Recipe: Runic Leather Bracers'),
(8295, 195859, 'Recipe: Traveler''s Bracers'),
(14682, 195860, 'Recipe: Indomitable Armguards'),
(13537, 195861, 'Recipe: Chillhide Bracers'),
(19113, 195862, 'Recipe: Yeti Hide Bracers'),
(23093, 195863, 'Recipe: Wristwraps of Undead Slaying'),
(19687, 195864, 'Recipe: Primal Batskin Bracers'),
(20615, 195865, 'Recipe: Dragonspur Wraps');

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
(7484, 195866, 'Recipe: Ranger Wristguards of Intellect'),
(7484, 195867, 'Recipe: Ranger Wristguards of Stamina'),
(7484, 195868, 'Recipe: Ranger Wristguards of the Owl'),
(15377, 195869, 'Recipe: Wolf Rider''s Wristbands of Spirit'),
(15377, 195870, 'Recipe: Wolf Rider''s Wristbands of Agility'),
(15377, 195871, 'Recipe: Wolf Rider''s Wristbands of Stamina'),
(15163, 195872, 'Recipe: Imposing Bracers of the Whale'),
(15163, 195873, 'Recipe: Imposing Bracers of the Bear'),
(15163, 195874, 'Recipe: Imposing Bracers of the Owl'),
(9925, 195875, 'Recipe: Tracker''s Wristguards of the Whale'),
(9925, 195876, 'Recipe: Tracker''s Wristguards of the Bear'),
(9925, 195877, 'Recipe: Tracker''s Wristguards of the Eagle'),
(7534, 195878, 'Recipe: Cabalist Bracers of the Whale'),
(7534, 195879, 'Recipe: Cabalist Bracers of the Bear'),
(7534, 195880, 'Recipe: Cabalist Bracers of the Eagle'),
(15380, 195881, 'Recipe: Rageclaw Bracers of the Monkey'),
(15380, 195882, 'Recipe: Rageclaw Bracers of the Eagle'),
(15380, 195883, 'Recipe: Rageclaw Bracers of the Owl'),
(15172, 195884, 'Recipe: Potent Bands of the Bear'),
(15172, 195885, 'Recipe: Potent Bands of the Eagle'),
(15172, 195886, 'Recipe: Potent Bands of the Owl'),
(9949, 195887, 'Recipe: Chieftain''s Bracers of the Whale'),
(9949, 195888, 'Recipe: Chieftain''s Bracers of the Bear'),
(9949, 195889, 'Recipe: Chieftain''s Bracers of the Eagle'),
(10069, 195890, 'Recipe: Righteous Bracers of Intellect'),
(10069, 195891, 'Recipe: Righteous Bracers of the Whale'),
(10069, 195892, 'Recipe: Righteous Bracers of the Owl'),
(15387, 195893, 'Recipe: Jadefire Bracelets of Spirit'),
(15387, 195894, 'Recipe: Jadefire Bracelets of Agility'),
(15387, 195895, 'Recipe: Jadefire Bracelets of the Bear'),
(15182, 195896, 'Recipe: Praetorian Wristbands of Spirit'),
(15182, 195897, 'Recipe: Praetorian Wristbands of Intellect'),
(15182, 195898, 'Recipe: Praetorian Wristbands of Stamina'),
(10184, 195899, 'Recipe: Swashbuckler''s Bracers of the Whale'),
(10184, 195900, 'Recipe: Swashbuckler''s Bracers of the Bear'),
(10184, 195901, 'Recipe: Swashbuckler''s Bracers of Stamina'),
(10107, 195902, 'Recipe: Wanderer''s Bracers of Spirit'),
(10107, 195903, 'Recipe: Wanderer''s Bracers of Agility'),
(10107, 195904, 'Recipe: Wanderer''s Bracers of the Bear'),
(15425, 195905, 'Recipe: Peerless Bracers of the Whale'),
(15425, 195906, 'Recipe: Peerless Bracers of the Bear'),
(15425, 195907, 'Recipe: Peerless Bracers of the Monkey'),
(15188, 195908, 'Recipe: Grand Armguards of Intellect'),
(15188, 195909, 'Recipe: Grand Armguards of Agility'),
(15188, 195910, 'Recipe: Grand Armguards of the Eagle'),
(10223, 195911, 'Recipe: Nightshade Armguards of the Gorilla'),
(10223, 195912, 'Recipe: Nightshade Armguards of the Bear'),
(10223, 195913, 'Recipe: Nightshade Armguards of the Tiger'),
(10147, 195914, 'Recipe: Mighty Armsplints of the Gorilla'),
(10147, 195915, 'Recipe: Mighty Armsplints of the Eagle'),
(10147, 195916, 'Recipe: Mighty Armsplints of the Tiger'),
(15436, 195917, 'Recipe: Supreme Bracers of the Gorilla'),
(15436, 195918, 'Recipe: Supreme Bracers of the Eagle'),
(15436, 195919, 'Recipe: Supreme Bracers of the Owl'),
(10256, 195920, 'Recipe: Adventurer''s Bracers of the Boar'),
(10256, 195921, 'Recipe: Adventurer''s Bracers of the Monkey'),
(10256, 195922, 'Recipe: Adventurer''s Bracers of the Owl'),
(20681, 195923, 'Recipe: Abyssal Leather Bracers of Restoration'),
(20681, 195924, 'Recipe: Abyssal Leather Bracers of Sorcery'),
(20681, 195925, 'Recipe: Abyssal Leather Bracers of Striking');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7484, 15377, 15163, 9925, 7534, 15380, 15172, 9949, 10069, 15387, 15182, 10184, 10107, 15425, 15188, 10223, 10147, 15436, 10256, 20681) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
