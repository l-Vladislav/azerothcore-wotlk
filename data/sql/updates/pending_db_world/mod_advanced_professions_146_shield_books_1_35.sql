-- Книги эскизов щитов Бронника: 1-35
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 6383 AND `stat_type2` = 7 AND `stat_value2` = 2;
UPDATE `item_template` SET `stat_value1` = 3 WHERE `entry` = 15894 AND `stat_type1` = 3 AND `stat_value1` = 2;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 3656 AND `stat_type2` = 7 AND `stat_value2` = 2;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1941260, 1941270, 1941360, 1941380, 1941430, 1941480);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1941260, 194126, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Hunting Buckler'),
(1941260, 2840, 0, 33.3333, 0, 1, 1, 1, 1, 'Copper Bar'),
(1941260, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1941260, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1941270, 194127, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Brackwater Shield'),
(1941270, 2840, 0, 33.3333, 0, 1, 1, 1, 1, 'Copper Bar'),
(1941270, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1941270, 185008, 0, 0, 0, 1, 1, 1, 1, 'Moonstone Shard'),
(1941360, 194136, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Black Husk Shield'),
(1941360, 2841, 0, 33.3333, 0, 1, 1, 1, 1, 'Bronze Bar'),
(1941360, 5500, 0, 0, 0, 1, 1, 1, 1, 'Iridescent Pearl'),
(1941360, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone'),
(1941380, 194138, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Redbeard Crest'),
(1941380, 2841, 0, 33.3333, 0, 1, 1, 1, 1, 'Bronze Bar'),
(1941380, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1941430, 194143, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Shield of Thorsen'),
(1941430, 3575, 0, 33.3333, 0, 1, 1, 1, 1, 'Iron Bar'),
(1941430, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1941480, 194148, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Nefarious Buckler'),
(1941480, 3575, 0, 33.3333, 0, 1, 1, 1, 1, 'Iron Bar'),
(1941480, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1941480, 1705, 0, 0, 0, 1, 1, 1, 1, 'Lesser Moonstone');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3652, 194126, 'Recipe: Hunting Buckler'),
(3654, 194127, 'Recipe: Brackwater Shield'),
(3651, 194128, 'Recipe: Veteran Shield'),
(3653, 194129, 'Recipe: Ceremonial Buckler'),
(4290, 194130, 'Recipe: Dust Bowl'),
(6380, 194131, 'Recipe: Inscribed Buckler'),
(14729, 194132, 'Recipe: War Paint Shield'),
(2021, 194133, 'Recipe: Green Carapace Shield'),
(3655, 194134, 'Recipe: Burnished Shield'),
(15893, 194135, 'Recipe: Prospector''s Buckler'),
(4444, 194136, 'Recipe: Black Husk Shield'),
(6383, 194137, 'Recipe: Forest Buckler'),
(12997, 194138, 'Recipe: Redbeard Crest'),
(15894, 194139, 'Recipe: Bristlebark Buckler'),
(15891, 194140, 'Recipe: Hulking Shield'),
(3656, 194141, 'Recipe: Lambent Scale Shield'),
(4064, 194142, 'Recipe: Emblazoned Buckler'),
(13079, 194143, 'Recipe: Shield of Thorsen'),
(6400, 194144, 'Recipe: Glimmering Shield'),
(7787, 194145, 'Recipe: Resplendent Guardian'),
(14608, 194146, 'Recipe: Dokebi Buckler'),
(15892, 194147, 'Recipe: Slayer''s Shield'),
(4477, 194148, 'Recipe: Nefarious Buckler'),
(4066, 194149, 'Recipe: Insignia Buckler');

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
(7108, 194150, 'Recipe: Infantry Shield of the Boar'),
(7108, 194151, 'Recipe: Infantry Shield of Agility'),
(7108, 194152, 'Recipe: Infantry Shield of the Eagle'),
(9753, 194153, 'Recipe: Gypsy Buckler of Stamina'),
(9753, 194154, 'Recipe: Gypsy Buckler of the Tiger'),
(9753, 194155, 'Recipe: Gypsy Buckler of the Monkey'),
(15486, 194156, 'Recipe: War Torn Shield of the Gorilla'),
(15486, 194157, 'Recipe: War Torn Shield of the Bear'),
(15486, 194158, 'Recipe: War Torn Shield of Strength'),
(9764, 194159, 'Recipe: Cadet Shield of Agility'),
(9764, 194160, 'Recipe: Cadet Shield of Stamina'),
(9764, 194161, 'Recipe: Cadet Shield of Strength'),
(15298, 194162, 'Recipe: Grizzly Buckler of the Wolf'),
(15298, 194163, 'Recipe: Grizzly Buckler of Intellect'),
(15298, 194164, 'Recipe: Grizzly Buckler of the Falcon'),
(6559, 194165, 'Recipe: Bard''s Buckler of the Wolf'),
(6559, 194166, 'Recipe: Bard''s Buckler of the Tiger'),
(6559, 194167, 'Recipe: Bard''s Buckler of Strength'),
(6560, 194168, 'Recipe: Soldier''s Shield of the Monkey'),
(6560, 194169, 'Recipe: Soldier''s Shield of Strength'),
(6560, 194170, 'Recipe: Soldier''s Shield of the Owl'),
(15014, 194171, 'Recipe: Lupine Buckler of Spirit'),
(15014, 194172, 'Recipe: Lupine Buckler of the Whale'),
(15014, 194173, 'Recipe: Lupine Buckler of the Falcon'),
(15494, 194174, 'Recipe: Bloodspattered Shield of the Gorilla'),
(15494, 194175, 'Recipe: Bloodspattered Shield of Agility'),
(15494, 194176, 'Recipe: Bloodspattered Shield of Stamina'),
(9790, 194177, 'Recipe: Raider''s Shield of Agility'),
(9790, 194178, 'Recipe: Raider''s Shield of the Bear'),
(9790, 194179, 'Recipe: Raider''s Shield of Stamina'),
(15307, 194180, 'Recipe: Feral Buckler of the Eagle'),
(15307, 194181, 'Recipe: Feral Buckler of Stamina'),
(15307, 194182, 'Recipe: Feral Buckler of Agility'),
(9778, 194183, 'Recipe: Bandit Buckler of Strength'),
(9778, 194184, 'Recipe: Bandit Buckler of the Boar'),
(9778, 194185, 'Recipe: Bandit Buckler of Agility'),
(6571, 194186, 'Recipe: Scouting Buckler of the Boar'),
(6571, 194187, 'Recipe: Scouting Buckler of the Gorilla'),
(6571, 194188, 'Recipe: Scouting Buckler of the Monkey'),
(15504, 194189, 'Recipe: Outrunner''s Shield of Strength'),
(15504, 194190, 'Recipe: Outrunner''s Shield of the Tiger'),
(15504, 194191, 'Recipe: Outrunner''s Shield of Agility'),
(6572, 194192, 'Recipe: Defender Shield of the Boar'),
(6572, 194193, 'Recipe: Defender Shield of Stamina'),
(6572, 194194, 'Recipe: Defender Shield of the Gorilla'),
(15113, 194195, 'Recipe: Rigid Buckler of Strength'),
(15113, 194196, 'Recipe: Rigid Buckler of the Boar'),
(15113, 194197, 'Recipe: Rigid Buckler of the Monkey'),
(15512, 194198, 'Recipe: Grunt''s Shield of Agility'),
(15512, 194199, 'Recipe: Grunt''s Shield of the Bear'),
(15512, 194200, 'Recipe: Grunt''s Shield of the Tiger'),
(9816, 194201, 'Recipe: Fortified Shield of the Monkey'),
(9816, 194202, 'Recipe: Fortified Shield of the Gorilla'),
(9816, 194203, 'Recipe: Fortified Shield of the Bear'),
(9804, 194204, 'Recipe: Superior Buckler of the Monkey'),
(9804, 194205, 'Recipe: Superior Buckler of the Tiger'),
(9804, 194206, 'Recipe: Superior Buckler of the Boar'),
(15332, 194207, 'Recipe: Wrangler''s Buckler of the Wolf'),
(15332, 194208, 'Recipe: Wrangler''s Buckler of the Whale'),
(15332, 194209, 'Recipe: Wrangler''s Buckler of the Owl'),
(6598, 194210, 'Recipe: Dervish Buckler of the Gorilla'),
(6598, 194211, 'Recipe: Dervish Buckler of Agility'),
(6598, 194212, 'Recipe: Dervish Buckler of the Monkey'),
(15123, 194213, 'Recipe: Robust Buckler of Intellect'),
(15123, 194214, 'Recipe: Robust Buckler of the Eagle'),
(15123, 194215, 'Recipe: Robust Buckler of the Falcon'),
(6599, 194216, 'Recipe: Battleforge Shield of Agility'),
(6599, 194217, 'Recipe: Battleforge Shield of Strength'),
(6599, 194218, 'Recipe: Battleforge Shield of the Boar'),
(15522, 194219, 'Recipe: Spiked Chain Shield of Stamina'),
(15522, 194220, 'Recipe: Spiked Chain Shield of the Gorilla'),
(15522, 194221, 'Recipe: Spiked Chain Shield of the Tiger'),
(15342, 194222, 'Recipe: Pathfinder Guard of the Eagle'),
(15342, 194223, 'Recipe: Pathfinder Guard of the Owl'),
(15342, 194224, 'Recipe: Pathfinder Guard of the Falcon'),
(15530, 194225, 'Recipe: Sentry''s Shield of Agility'),
(15530, 194226, 'Recipe: Sentry''s Shield of the Boar'),
(15530, 194227, 'Recipe: Sentry''s Shield of Stamina'),
(9830, 194228, 'Recipe: Scaled Shield of Spirit'),
(9830, 194229, 'Recipe: Scaled Shield of the Wolf'),
(9830, 194230, 'Recipe: Scaled Shield of Intellect'),
(7330, 194231, 'Recipe: Infiltrator Buckler of Stamina'),
(7330, 194232, 'Recipe: Infiltrator Buckler of Strength'),
(7330, 194233, 'Recipe: Infiltrator Buckler of Agility'),
(9843, 194234, 'Recipe: Banded Shield of Strength'),
(9843, 194235, 'Recipe: Banded Shield of Agility'),
(9843, 194236, 'Recipe: Banded Shield of the Monkey'),
(15133, 194237, 'Recipe: Cutthroat''s Buckler of Intellect'),
(15133, 194238, 'Recipe: Cutthroat''s Buckler of the Whale'),
(15133, 194239, 'Recipe: Cutthroat''s Buckler of the Falcon'),
(7331, 194240, 'Recipe: Phalanx Shield of the Gorilla'),
(7331, 194241, 'Recipe: Phalanx Shield of the Monkey'),
(7331, 194242, 'Recipe: Phalanx Shield of Agility'),
(15352, 194243, 'Recipe: Headhunter''s Buckler of the Wolf'),
(15352, 194244, 'Recipe: Headhunter''s Buckler of Spirit'),
(15352, 194245, 'Recipe: Headhunter''s Buckler of Intellect'),
(15543, 194246, 'Recipe: Wicked Chain Shield of the Boar'),
(15543, 194247, 'Recipe: Wicked Chain Shield of the Tiger'),
(15543, 194248, 'Recipe: Wicked Chain Shield of the Gorilla');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (7108, 9753, 15486, 9764, 15298, 6559, 6560, 15014, 15494, 9790, 15307, 9778, 6571, 15504, 6572, 15113, 15512, 9816, 9804, 15332, 6598, 15123, 6599, 15522, 15342, 15530, 9830, 7330, 9843, 15133, 7331, 15352, 15543) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
