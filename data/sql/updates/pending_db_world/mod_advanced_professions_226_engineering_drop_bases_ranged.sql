-- Основы добычи Инженера: дальний бой
-- Сломанный предмет встает в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 4 WHERE `entry` = 9426 AND `stat_type2` = 3 AND `stat_value2` = 3;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 20038 AND `stat_type1` = 3 AND `stat_value1` = 11;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(9456, 140075, 'Broken Glass Shooter'),
(9422, 140076, 'Broken Shadowforge Bushmaster'),
(9412, 140077, 'Broken Galgann''s Fireblaster'),
(11629, 140078, 'Broken Houndmaster''s Rifle'),
(17717, 140079, 'Broken Megashot Rifle'),
(13380, 140080, 'Broken Willey''s Portable Howitzer'),
(18755, 140081, 'Broken Xorothian Firestick'),
(6469, 140082, 'Broken Venomstrike'),
(6696, 140083, 'Broken Nightstalker Bow'),
(10567, 140084, 'Broken Quillshooter'),
(9426, 140085, 'Broken Monolithic Bow'),
(11628, 140086, 'Broken Houndmaster''s Bow'),
(18323, 140087, 'Broken Satyr''s Bow'),
(12653, 140088, 'Broken Riphook'),
(18729, 140089, 'Broken Screeching Bow'),
(18680, 140090, 'Broken Ancient Bone Bow'),
(22318, 140091, 'Broken Malgen''s Long Bow'),
(12651, 140092, 'Broken Blackcrow'),
(18738, 140093, 'Broken Carapace Spine Crossbow'),
(18388, 140094, 'Broken Stoneshatter'),
(19853, 140095, 'Broken Gurubashi Dwarf Destroyer'),
(21800, 140096, 'Broken Silithid Husked Launcher'),
(17072, 140097, 'Broken Blastershot Launcher'),
(19368, 140098, 'Broken Dragonbreath Hand Cannon'),
(22810, 140099, 'Broken Toxin Injector'),
(23557, 140100, 'Broken Larvae of the Great Worm'),
(20038, 140101, 'Broken Mandokir''s Sting'),
(19993, 140102, 'Broken Hoodoo Hunting Bow'),
(21478, 140103, 'Broken Bow of Taut Sinew'),
(17069, 140104, 'Broken Striker''s Mark'),
(19350, 140105, 'Broken Heartstriker'),
(21616, 140106, 'Broken Huhuran''s Stinger'),
(22811, 140107, 'Broken Soulstring'),
(21459, 140108, 'Broken Crossbow of Imminent Doom'),
(19361, 140109, 'Broken Ashjre''thul, Crossbow of Smiting'),
(22812, 140110, 'Broken Nerubian Slavemaker');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(140075, 199699, 1, 'Recipe: Glass Shooter'),
(140076, 199700, 1, 'Recipe: Shadowforge Bushmaster'),
(140077, 199701, 1, 'Recipe: Galgann''s Fireblaster'),
(140078, 199702, 1, 'Recipe: Houndmaster''s Rifle'),
(140079, 199703, 1, 'Recipe: Megashot Rifle'),
(140080, 199704, 1, 'Recipe: Willey''s Portable Howitzer'),
(140081, 199705, 1, 'Recipe: Xorothian Firestick'),
(140082, 199706, 1, 'Recipe: Venomstrike'),
(140083, 199707, 1, 'Recipe: Nightstalker Bow'),
(140084, 199708, 1, 'Recipe: Quillshooter'),
(140085, 199709, 1, 'Recipe: Monolithic Bow'),
(140086, 199710, 1, 'Recipe: Houndmaster''s Bow'),
(140087, 199711, 1, 'Recipe: Satyr''s Bow'),
(140088, 199712, 1, 'Recipe: Riphook'),
(140089, 199713, 1, 'Recipe: Screeching Bow'),
(140090, 199714, 1, 'Recipe: Ancient Bone Bow'),
(140091, 199715, 1, 'Recipe: Malgen''s Long Bow'),
(140092, 199716, 1, 'Recipe: Blackcrow'),
(140093, 199717, 1, 'Recipe: Carapace Spine Crossbow'),
(140094, 199718, 1, 'Recipe: Stoneshatter'),
(140095, 199719, 1, 'Recipe: Gurubashi Dwarf Destroyer'),
(140096, 199720, 1, 'Recipe: Silithid Husked Launcher'),
(140097, 199721, 1, 'Recipe: Blastershot Launcher'),
(140098, 199722, 1, 'Recipe: Dragonbreath Hand Cannon'),
(140099, 199723, 1, 'Recipe: Toxin Injector'),
(140100, 199724, 1, 'Recipe: Larvae of the Great Worm'),
(140101, 199725, 1, 'Recipe: Mandokir''s Sting'),
(140102, 199726, 1, 'Recipe: Hoodoo Hunting Bow'),
(140103, 199727, 1, 'Recipe: Bow of Taut Sinew'),
(140104, 199728, 1, 'Recipe: Striker''s Mark'),
(140105, 199729, 1, 'Recipe: Heartstriker'),
(140106, 199730, 1, 'Recipe: Huhuran''s Stinger'),
(140107, 199731, 1, 'Recipe: Soulstring'),
(140108, 199732, 1, 'Recipe: Crossbow of Imminent Doom'),
(140109, 199733, 1, 'Recipe: Ashjre''thul, Crossbow of Smiting'),
(140110, 199734, 1, 'Recipe: Nerubian Slavemaker');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199699, 199700, 199701, 199702, 199703, 199704, 199705, 199706, 199707, 199708, 199709, 199710, 199711, 199712, 199713, 199714, 199715, 199716, 199717, 199718, 199719, 199720, 199721, 199722, 199723, 199724, 199725, 199726, 199727, 199728, 199729, 199730, 199731, 199732, 199733, 199734);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199699, 199700, 199701, 199702, 199703, 199704, 199705, 199706, 199707, 199708, 199709, 199710, 199711, 199712, 199713, 199714, 199715, 199716, 199717, 199718, 199719, 199720, 199721, 199722, 199723, 199724, 199725, 199726, 199727, 199728, 199729, 199730, 199731, 199732, 199733, 199734);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199699, 199700, 199701, 199702, 199703, 199704, 199705, 199706, 199707, 199708, 199709, 199710, 199711, 199712, 199713, 199714, 199715, 199716, 199717, 199718, 199719, 199720, 199721, 199722, 199723, 199724, 199725, 199726, 199727, 199728, 199729, 199730, 199731, 199732, 199733, 199734);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199699, 199700, 199701, 199702, 199703, 199704, 199705, 199706, 199707, 199708, 199709, 199710, 199711, 199712, 199713, 199714, 199715, 199716, 199717, 199718, 199719, 199720, 199721, 199722, 199723, 199724, 199725, 199726, 199727, 199728, 199729, 199730, 199731, 199732, 199733, 199734);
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
