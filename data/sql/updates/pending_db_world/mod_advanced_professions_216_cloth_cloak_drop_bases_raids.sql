-- Основы добычи Портного: рейды: плащи
-- Сломанный предмет встает в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 18 WHERE `entry` = 19436 AND `stat_type1` = 3 AND `stat_value1` = 16;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(19857, 136927, 'Broken Cloak of Consumption'),
(19907, 136928, 'Broken Zulian Tigerhide Cloak'),
(22711, 136929, 'Broken Cloak of the Hakkari Worshippers'),
(22712, 136930, 'Broken Might of the Tribe'),
(19436, 136931, 'Broken Cloak of Draconic Might'),
(18811, 136932, 'Broken Fireproof Cloak'),
(19870, 136933, 'Broken Hakkari Loa Cloak'),
(19888, 136934, 'Broken Overlord''s Embrace'),
(17078, 136935, 'Broken Sapphiron Drape'),
(21456, 136936, 'Broken Sandstorm Cloak'),
(17107, 136937, 'Broken Dragon''s Blood Cape'),
(21701, 136938, 'Broken Cloak of Concentrated Hatred'),
(17102, 136939, 'Broken Cloak of the Shrouded Mists'),
(21470, 136940, 'Broken Cloak of the Savior'),
(19398, 136941, 'Broken Cloak of Firemaw'),
(19430, 136942, 'Broken Shroud of Pure Thought'),
(21697, 136943, 'Broken Cape of the Trinity'),
(19386, 136944, 'Broken Elementium Threaded Cloak'),
(21627, 136945, 'Broken Cloak of Untold Secrets'),
(21621, 136946, 'Broken Cloak of the Golden Hive'),
(19378, 136947, 'Broken Cloak of the Brood Lord'),
(22938, 136948, 'Broken Cryptfiend Silk Cloak'),
(22960, 136949, 'Broken Cloak of Suturing'),
(23017, 136950, 'Broken Veil of Eclipse'),
(23030, 136951, 'Broken Cloak of the Scourge'),
(21583, 136952, 'Broken Cloak of Clarity'),
(22731, 136953, 'Broken Cloak of the Devoured'),
(23045, 136954, 'Broken Shroud of Dominion'),
(23050, 136955, 'Broken Cloak of the Necropolis');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(136927, 199575, 1, 'Recipe: Cloak of Consumption'),
(136928, 199576, 1, 'Recipe: Zulian Tigerhide Cloak'),
(136929, 199577, 1, 'Recipe: Cloak of the Hakkari Worshippers'),
(136930, 199578, 1, 'Recipe: Might of the Tribe'),
(136931, 199579, 1, 'Recipe: Cloak of Draconic Might'),
(136932, 199580, 1, 'Recipe: Fireproof Cloak'),
(136933, 199581, 1, 'Recipe: Hakkari Loa Cloak'),
(136934, 199582, 1, 'Recipe: Overlord''s Embrace'),
(136935, 199583, 1, 'Recipe: Sapphiron Drape'),
(136936, 199584, 1, 'Recipe: Sandstorm Cloak'),
(136937, 199585, 1, 'Recipe: Dragon''s Blood Cape'),
(136938, 199586, 1, 'Recipe: Cloak of Concentrated Hatred'),
(136939, 199587, 1, 'Recipe: Cloak of the Shrouded Mists'),
(136940, 199588, 1, 'Recipe: Cloak of the Savior'),
(136941, 199589, 1, 'Recipe: Cloak of Firemaw'),
(136942, 199590, 1, 'Recipe: Shroud of Pure Thought'),
(136943, 199591, 1, 'Recipe: Cape of the Trinity'),
(136944, 199592, 1, 'Recipe: Elementium Threaded Cloak'),
(136945, 199593, 1, 'Recipe: Cloak of Untold Secrets'),
(136946, 199594, 1, 'Recipe: Cloak of the Golden Hive'),
(136947, 199595, 1, 'Recipe: Cloak of the Brood Lord'),
(136948, 199596, 1, 'Recipe: Cryptfiend Silk Cloak'),
(136949, 199597, 1, 'Recipe: Cloak of Suturing'),
(136950, 199598, 1, 'Recipe: Veil of Eclipse'),
(136951, 199599, 1, 'Recipe: Cloak of the Scourge'),
(136952, 199600, 1, 'Recipe: Cloak of Clarity'),
(136953, 199601, 1, 'Recipe: Cloak of the Devoured'),
(136954, 199602, 1, 'Recipe: Shroud of Dominion'),
(136955, 199603, 1, 'Recipe: Cloak of the Necropolis');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (199575, 199576, 199577, 199578, 199579, 199580, 199581, 199582, 199583, 199584, 199585, 199586, 199587, 199588, 199589, 199590, 199591, 199592, 199593, 199594, 199595, 199596, 199597, 199598, 199599, 199600, 199601, 199602, 199603);
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `creature_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

UPDATE `reference_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `reference_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (199575, 199576, 199577, 199578, 199579, 199580, 199581, 199582, 199583, 199584, 199585, 199586, 199587, 199588, 199589, 199590, 199591, 199592, 199593, 199594, 199595, 199596, 199597, 199598, 199599, 199600, 199601, 199602, 199603);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `reference_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

UPDATE `gameobject_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199575, 199576, 199577, 199578, 199579, 199580, 199581, 199582, 199583, 199584, 199585, 199586, 199587, 199588, 199589, 199590, 199591, 199592, 199593, 199594, 199595, 199596, 199597, 199598, 199599, 199600, 199601, 199602, 199603);
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `gameobject_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

UPDATE `item_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199575, 199576, 199577, 199578, 199579, 199580, 199581, 199582, 199583, 199584, 199585, 199586, 199587, 199588, 199589, 199590, 199591, 199592, 199593, 199594, 199595, 199596, 199597, 199598, 199599, 199600, 199601, 199602, 199603);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `item_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

-- Сумма шансов группы больше 100 %: книги Портного падают группой 21.
UPDATE `creature_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (15510, 15511, 15543, 15544, 15727) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

-- Сумма шансов группы больше 100 %: книги Портного падают группой 21.
UPDATE `reference_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (12000) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
