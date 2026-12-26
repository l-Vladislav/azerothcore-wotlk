-- Основы добычи щитов Бронника (подземелья)
-- Сломанный предмет встаёт в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 10835 AND `stat_type2` = 5 AND `stat_value2` = 7;
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(5443, 183103, 'Broken Gold-plated Buckler'),
(13245, 183104, 'Broken Kresh''s Back'),
(6630, 183105, 'Broken Seedcloud Buckler'),
(6320, 183106, 'Broken Commander''s Crest'),
(6694, 183107, 'Broken Heart of Agamaggan'),
(9458, 183108, 'Broken Thermaplugg''s Central Core'),
(9404, 183109, 'Broken Olaf''s All Purpose Shield'),
(10767, 183110, 'Broken Savage Boar''s Guard'),
(7726, 183111, 'Broken Aegis of the Scarlet Commander'),
(2040, 183112, 'Broken Troll Protector'),
(11631, 183113, 'Broken Stoneshell Guard'),
(17718, 183114, 'Broken Gizlock''s Hypertech Buckler'),
(10835, 183115, 'Broken Crest of Supremacy'),
(11785, 183116, 'Broken Rock Golem Bulwark'),
(13375, 183117, 'Broken Crest of Retribution'),
(13205, 183118, 'Broken Rhombeard Protector'),
(13529, 183119, 'Broken Husk of Nerub''enkan'),
(18485, 183120, 'Broken Observer''s Shield'),
(14528, 183121, 'Broken Rattlecage Buckler'),
(18499, 183122, 'Broken Barrier Shield'),
(18696, 183123, 'Broken Intricately Runed Shield'),
(18756, 183124, 'Broken Dreadguard''s Protector'),
(23139, 183125, 'Broken Lord Blackwood''s Buckler'),
(12602, 183126, 'Broken Draconian Deflector'),
(22336, 183127, 'Broken Draconian Aegis of the Legion');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(183103, 194440, 1, 'Recipe: Gold-plated Buckler'),
(183104, 194441, 1, 'Recipe: Kresh''s Back'),
(183105, 194442, 1, 'Recipe: Seedcloud Buckler'),
(183106, 194443, 1, 'Recipe: Commander''s Crest'),
(183107, 194444, 1, 'Recipe: Heart of Agamaggan'),
(183108, 194445, 1, 'Recipe: Thermaplugg''s Central Core'),
(183109, 194446, 1, 'Recipe: Olaf''s All Purpose Shield'),
(183110, 194447, 1, 'Recipe: Savage Boar''s Guard'),
(183111, 194448, 1, 'Recipe: Aegis of the Scarlet Commander'),
(183112, 194449, 1, 'Recipe: Troll Protector'),
(183113, 194450, 1, 'Recipe: Stoneshell Guard'),
(183114, 194451, 1, 'Recipe: Gizlock''s Hypertech Buckler'),
(183115, 194452, 1, 'Recipe: Crest of Supremacy'),
(183116, 194453, 1, 'Recipe: Rock Golem Bulwark'),
(183117, 194454, 1, 'Recipe: Crest of Retribution'),
(183118, 194455, 1, 'Recipe: Rhombeard Protector'),
(183119, 194456, 1, 'Recipe: Husk of Nerub''enkan'),
(183120, 194457, 1, 'Recipe: Observer''s Shield'),
(183121, 194458, 1, 'Recipe: Rattlecage Buckler'),
(183122, 194459, 1, 'Recipe: Barrier Shield'),
(183123, 194460, 1, 'Recipe: Intricately Runed Shield'),
(183124, 194461, 1, 'Recipe: Dreadguard''s Protector'),
(183125, 194462, 1, 'Recipe: Lord Blackwood''s Buckler'),
(183126, 194463, 1, 'Recipe: Draconian Deflector'),
(183127, 194464, 1, 'Recipe: Draconian Aegis of the Legion');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` = 20 AND `Item` IN (194440, 194441, 194442, 194443, 194444, 194445, 194446, 194447, 194448, 194449, 194450, 194451, 194452, 194453, 194454, 194455, 194456, 194457, 194458, 194459, 194460, 194461, 194462, 194463, 194464);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (194440, 194441, 194442, 194443, 194444, 194445, 194446, 194447, 194448, 194449, 194450, 194451, 194452, 194453, 194454, 194455, 194456, 194457, 194458, 194459, 194460, 194461, 194462, 194463, 194464);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (194440, 194441, 194442, 194443, 194444, 194445, 194446, 194447, 194448, 194449, 194450, 194451, 194452, 194453, 194454, 194455, 194456, 194457, 194458, 194459, 194460, 194461, 194462, 194463, 194464);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (194440, 194441, 194442, 194443, 194444, 194445, 194446, 194447, 194448, 194449, 194450, 194451, 194452, 194453, 194454, 194455, 194456, 194457, 194458, 194459, 194460, 194461, 194462, 194463, 194464);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `item_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
