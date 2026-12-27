-- Книги эскизов Кожевника: кожа 1-35, перчатки
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 10401 AND `stat_type2` = 7 AND `stat_value2` = 1;

-- Таблица ссылок книги (номер книги × 10): книга, кожа основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1951910, 1951920, 1951970, 1952080, 1952160, 1952200);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1951910, 195191, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Metalworking Gloves'),
(1951910, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1951910, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1951920, 195192, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Woodworking Gloves'),
(1951920, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1951920, 1210, 0, 0, 0, 1, 1, 1, 1, 'Shadowgem'),
(1951970, 195197, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Ghoul Fingers'),
(1951970, 2318, 0, 33.3333, 0, 1, 1, 1, 1, 'Light Leather'),
(1951970, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite'),
(1951970, 818, 0, 0, 0, 1, 1, 1, 1, 'Tigerseye'),
(1952080, 195208, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Brawler Gloves'),
(1952080, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1952080, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1952160, 195216, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Dog Training Gloves'),
(1952160, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1952160, 1206, 0, 0, 0, 1, 1, 1, 1, 'Moss Agate'),
(1952200, 195220, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Swine Fists'),
(1952200, 2319, 0, 33.3333, 0, 1, 1, 1, 1, 'Medium Leather'),
(1952200, 1529, 0, 0, 0, 1, 1, 1, 1, 'Jade');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(2312, 195188, 'Recipe: Fine Leather Gloves'),
(2976, 195189, 'Recipe: Hunting Gloves'),
(3314, 195190, 'Recipe: Ceremonial Leather Gloves'),
(1944, 195191, 'Recipe: Metalworking Gloves'),
(1945, 195192, 'Recipe: Woodworking Gloves'),
(10401, 195193, 'Recipe: Blackened Defias Gloves'),
(2988, 195194, 'Recipe: Inscribed Leather Gloves'),
(10413, 195195, 'Recipe: Gloves of the Fang'),
(14564, 195196, 'Recipe: Prospector''s Mitts'),
(1314, 195197, 'Recipe: Ghoul Fingers'),
(2167, 195198, 'Recipe: Foreman''s Gloves'),
(6467, 195199, 'Recipe: Deviate Scale Gloves'),
(7284, 195200, 'Recipe: Red Whelp Gloves'),
(7285, 195201, 'Recipe: Nimble Leather Gloves'),
(14572, 195202, 'Recipe: Bristlebark Gloves'),
(3058, 195203, 'Recipe: Forest Leather Gloves'),
(7348, 195204, 'Recipe: Fletcher''s Gloves'),
(4248, 195205, 'Recipe: Dark Leather Gloves'),
(4253, 195206, 'Recipe: Toughened Leather Gloves'),
(7349, 195207, 'Recipe: Herbalist''s Gloves'),
(720, 195208, 'Recipe: Brawler Gloves'),
(7358, 195209, 'Recipe: Pilferer''s Gloves'),
(4247, 195210, 'Recipe: Hillman''s Leather Gloves'),
(6397, 195211, 'Recipe: Emblazoned Gloves'),
(7359, 195212, 'Recipe: Heavy Earthen Gloves'),
(4254, 195213, 'Recipe: Barbaric Gloves'),
(14583, 195214, 'Recipe: Dokebi Gloves'),
(6408, 195215, 'Recipe: Insignia Gloves'),
(7756, 195216, 'Recipe: Dog Training Gloves'),
(14594, 195217, 'Recipe: Hawkeye''s Gloves'),
(6419, 195218, 'Recipe: Glyphed Mitts'),
(17721, 195219, 'Recipe: Gloves of the Greatfather'),
(10760, 195220, 'Recipe: Swine Fists');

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
(15016, 195221, 'Recipe: Lupine Handwraps of the Gorilla'),
(15016, 195222, 'Recipe: Lupine Handwraps of the Whale'),
(15016, 195223, 'Recipe: Lupine Handwraps of the Bear'),
(6554, 195224, 'Recipe: Bard''s Gloves of the Wolf'),
(6554, 195225, 'Recipe: Bard''s Gloves of the Whale'),
(6554, 195226, 'Recipe: Bard''s Gloves of the Falcon'),
(15310, 195227, 'Recipe: Feral Gloves of the Whale'),
(15310, 195228, 'Recipe: Feral Gloves of the Eagle'),
(15310, 195229, 'Recipe: Feral Gloves of the Falcon'),
(9780, 195230, 'Recipe: Bandit Gloves of the Wolf'),
(9780, 195231, 'Recipe: Bandit Gloves of the Gorilla'),
(9780, 195232, 'Recipe: Bandit Gloves of Spirit'),
(15115, 195233, 'Recipe: Rigid Gloves of the Whale'),
(15115, 195234, 'Recipe: Rigid Gloves of the Eagle'),
(15115, 195235, 'Recipe: Rigid Gloves of the Falcon'),
(6586, 195236, 'Recipe: Scouting Gloves of the Gorilla'),
(6586, 195237, 'Recipe: Scouting Gloves of the Bear'),
(6586, 195238, 'Recipe: Scouting Gloves of the Monkey'),
(9806, 195239, 'Recipe: Superior Gloves of the Whale'),
(9806, 195240, 'Recipe: Superior Gloves of the Owl'),
(9806, 195241, 'Recipe: Superior Gloves of the Falcon'),
(15334, 195242, 'Recipe: Wrangler''s Gloves of the Wolf'),
(15334, 195243, 'Recipe: Wrangler''s Gloves of the Gorilla'),
(15334, 195244, 'Recipe: Wrangler''s Gloves of the Bear'),
(6605, 195245, 'Recipe: Dervish Gloves of Spirit'),
(6605, 195246, 'Recipe: Dervish Gloves of the Bear'),
(6605, 195247, 'Recipe: Dervish Gloves of the Monkey'),
(15125, 195248, 'Recipe: Robust Gloves of the Eagle'),
(15125, 195249, 'Recipe: Robust Gloves of the Owl'),
(15125, 195250, 'Recipe: Robust Gloves of the Falcon'),
(15343, 195251, 'Recipe: Pathfinder Gloves of Spirit'),
(15343, 195252, 'Recipe: Pathfinder Gloves of the Bear'),
(15343, 195253, 'Recipe: Pathfinder Gloves of the Eagle'),
(9832, 195254, 'Recipe: Scaled Leather Gloves of the Monkey'),
(9832, 195255, 'Recipe: Scaled Leather Gloves of the Owl'),
(9832, 195256, 'Recipe: Scaled Leather Gloves of the Falcon'),
(7412, 195257, 'Recipe: Infiltrator Gloves of the Gorilla'),
(7412, 195258, 'Recipe: Infiltrator Gloves of the Bear'),
(7412, 195259, 'Recipe: Infiltrator Gloves of the Monkey'),
(15137, 195260, 'Recipe: Cutthroat''s Mitts of the Gorilla'),
(15137, 195261, 'Recipe: Cutthroat''s Mitts of the Whale'),
(15137, 195262, 'Recipe: Cutthroat''s Mitts of the Owl'),
(15355, 195263, 'Recipe: Headhunter''s Mitts of the Whale'),
(15355, 195264, 'Recipe: Headhunter''s Mitts of the Eagle'),
(15355, 195265, 'Recipe: Headhunter''s Mitts of the Tiger'),
(9861, 195266, 'Recipe: Archer''s Gloves of the Wolf'),
(9861, 195267, 'Recipe: Archer''s Gloves of the Bear'),
(9861, 195268, 'Recipe: Archer''s Gloves of the Tiger'),
(15149, 195269, 'Recipe: Ghostwalker Gloves of Spirit'),
(15149, 195270, 'Recipe: Ghostwalker Gloves of the Eagle'),
(15149, 195271, 'Recipe: Ghostwalker Gloves of the Falcon'),
(7443, 195272, 'Recipe: Sentinel Gloves of the Gorilla'),
(7443, 195273, 'Recipe: Sentinel Gloves of Spirit'),
(7443, 195274, 'Recipe: Sentinel Gloves of the Owl'),
(15365, 195275, 'Recipe: Trickster''s Handwraps of Spirit'),
(15365, 195276, 'Recipe: Trickster''s Handwraps of the Bear'),
(15365, 195277, 'Recipe: Trickster''s Handwraps of the Falcon'),
(15155, 195278, 'Recipe: Nocturnal Gloves of the Wolf'),
(15155, 195279, 'Recipe: Nocturnal Gloves of the Eagle'),
(15155, 195280, 'Recipe: Nocturnal Gloves of the Owl');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15016, 6554, 15310, 9780, 15115, 6586, 9806, 15334, 6605, 15125, 15343, 9832, 7412, 15137, 15355, 9861, 15149, 7443, 15365, 15155) AND `Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
