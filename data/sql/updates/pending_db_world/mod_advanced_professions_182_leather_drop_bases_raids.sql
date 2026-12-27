-- Основы добычи Кожевника: кожа, рейды
-- Сломанный предмет встаёт в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 21493 AND `stat_type2` = 7 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 19146 AND `stat_type2` = 7 AND `stat_value2` = 8;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(19945, 131956, 'Broken Foror''s Eyepatch'),
(16821, 131957, 'Broken Nightslayer Cover'),
(16834, 131958, 'Broken Cenarion Helm'),
(22718, 131959, 'Broken Blooddrenched Mask'),
(21484, 131960, 'Broken Helm of Regrowth'),
(21455, 131961, 'Broken Southwind Helm'),
(21693, 131962, 'Broken Guise of the Devourer'),
(16900, 131963, 'Broken Stormrage Cover'),
(16908, 131964, 'Broken Bloodfang Hood'),
(21669, 131965, 'Broken Creeping Vine Helm'),
(23020, 131966, 'Broken Polar Helmet'),
(16823, 131967, 'Broken Nightslayer Shoulder Pads'),
(16836, 131968, 'Broken Cenarion Spaulders'),
(19928, 131969, 'Broken Animist''s Spaulders'),
(18810, 131970, 'Broken Wild Growth Spaulders'),
(19139, 131971, 'Broken Fireguard Shoulders'),
(21474, 131972, 'Broken Chitinous Shoulderguards'),
(16832, 131973, 'Broken Bloodfang Spaulders'),
(16902, 131974, 'Broken Stormrage Pauldrons'),
(19389, 131975, 'Broken Taut Dragonhide Shoulderpads'),
(21665, 131976, 'Broken Mantle of Wicked Revenge'),
(22941, 131977, 'Broken Polar Shoulder Pads'),
(16820, 131978, 'Broken Nightslayer Chestpiece'),
(16833, 131979, 'Broken Cenarion Vestments'),
(21467, 131980, 'Broken Thick Silithid Chestguard'),
(19439, 131981, 'Broken Interlaced Shadow Jerkin'),
(19405, 131982, 'Broken Malfurion''s Blessed Bulwark'),
(16897, 131983, 'Broken Stormrage Chestguard'),
(16905, 131984, 'Broken Bloodfang Chestpiece'),
(21680, 131985, 'Broken Vest of Swift Execution'),
(23226, 131986, 'Broken Ghoul Skin Tunic'),
(20261, 131987, 'Broken Shadow Panther Hide Belt'),
(16827, 131988, 'Broken Nightslayer Belt'),
(16828, 131989, 'Broken Cenarion Belt'),
(21494, 131990, 'Broken Southwind''s Grasp'),
(19396, 131991, 'Broken Taut Dragonhide Belt'),
(16903, 131992, 'Broken Stormrage Belt'),
(16910, 131993, 'Broken Bloodfang Belt'),
(21675, 131994, 'Broken Thick Qirajihide Belt'),
(21609, 131995, 'Broken Regenerating Belt of Vek''nilash'),
(21586, 131996, 'Broken Belt of Never-ending Agony'),
(18875, 131997, 'Broken Salamander Scale Pants'),
(16822, 131998, 'Broken Nightslayer Pants'),
(16835, 131999, 'Broken Cenarion Leggings'),
(19877, 132000, 'Broken Animist''s Leggings'),
(19889, 132001, 'Broken Blooddrenched Leggings'),
(21698, 132002, 'Broken Leggings of Immersion'),
(16901, 132003, 'Broken Stormrage Legguards'),
(16909, 132004, 'Broken Bloodfang Pants'),
(23071, 132005, 'Broken Leggings of Apocalypse'),
(16824, 132006, 'Broken Nightslayer Boots'),
(16829, 132007, 'Broken Cenarion Boots'),
(21493, 132008, 'Broken Boots of the Vanguard'),
(19906, 132009, 'Broken Blooddrenched Footpads'),
(19892, 132010, 'Broken Animist''s Boots'),
(16898, 132011, 'Broken Stormrage Boots'),
(16906, 132012, 'Broken Bloodfang Boots'),
(21645, 132013, 'Broken Hive Tunneler''s Boots'),
(19381, 132014, 'Broken Boots of the Shadow Flame'),
(23073, 132015, 'Broken Boots of Displacement'),
(19146, 132016, 'Broken Wristguards of Stability'),
(16825, 132017, 'Broken Nightslayer Bracelets'),
(16830, 132018, 'Broken Cenarion Bracers'),
(21491, 132019, 'Broken Scaled Bracers of the Gorger'),
(21708, 132020, 'Broken Beetle Scaled Wristguards'),
(16904, 132021, 'Broken Stormrage Bracers'),
(16911, 132022, 'Broken Bloodfang Bracers'),
(21602, 132023, 'Broken Qiraji Execution Bracers'),
(20259, 132024, 'Broken Shadow Panther Hide Gloves'),
(16826, 132025, 'Broken Nightslayer Gloves'),
(16831, 132026, 'Broken Cenarion Gloves'),
(18823, 132027, 'Broken Aged Core Leather Gloves'),
(19869, 132028, 'Broken Blooddrenched Grips'),
(21501, 132029, 'Broken Toughened Silithid Hide Gloves'),
(21458, 132030, 'Broken Gauntlets of New Life'),
(21469, 132031, 'Broken Gauntlets of Southwind'),
(21689, 132032, 'Broken Gloves of Ebru'),
(16899, 132033, 'Broken Stormrage Handguards'),
(16907, 132034, 'Broken Bloodfang Gloves'),
(21672, 132035, 'Broken Gloves of Enforcement'),
(19390, 132036, 'Broken Taut Dragonhide Gloves'),
(21617, 132037, 'Broken Wasphide Gauntlets'),
(21682, 132038, 'Broken Bile-Covered Gauntlets'),
(21605, 132039, 'Broken Gloves of the Hidden Temple');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(131956, 196985, 1, 'Recipe: Foror''s Eyepatch'),
(131957, 196986, 1, 'Recipe: Nightslayer Cover'),
(131958, 196987, 1, 'Recipe: Cenarion Helm'),
(131959, 196988, 1, 'Recipe: Blooddrenched Mask'),
(131960, 196989, 1, 'Recipe: Helm of Regrowth'),
(131961, 196990, 1, 'Recipe: Southwind Helm'),
(131962, 196991, 1, 'Recipe: Guise of the Devourer'),
(131963, 196992, 1, 'Recipe: Stormrage Cover'),
(131964, 196993, 1, 'Recipe: Bloodfang Hood'),
(131965, 196994, 1, 'Recipe: Creeping Vine Helm'),
(131966, 196995, 1, 'Recipe: Polar Helmet'),
(131967, 196996, 1, 'Recipe: Nightslayer Shoulder Pads'),
(131968, 196997, 1, 'Recipe: Cenarion Spaulders'),
(131969, 196998, 1, 'Recipe: Animist''s Spaulders'),
(131970, 196999, 1, 'Recipe: Wild Growth Spaulders'),
(131971, 197000, 1, 'Recipe: Fireguard Shoulders'),
(131972, 197001, 1, 'Recipe: Chitinous Shoulderguards'),
(131973, 197002, 1, 'Recipe: Bloodfang Spaulders'),
(131974, 197003, 1, 'Recipe: Stormrage Pauldrons'),
(131975, 197004, 1, 'Recipe: Taut Dragonhide Shoulderpads'),
(131976, 197005, 1, 'Recipe: Mantle of Wicked Revenge'),
(131977, 197006, 1, 'Recipe: Polar Shoulder Pads'),
(131978, 197007, 1, 'Recipe: Nightslayer Chestpiece'),
(131979, 197008, 1, 'Recipe: Cenarion Vestments'),
(131980, 197009, 1, 'Recipe: Thick Silithid Chestguard'),
(131981, 197010, 1, 'Recipe: Interlaced Shadow Jerkin'),
(131982, 197011, 1, 'Recipe: Malfurion''s Blessed Bulwark'),
(131983, 197012, 1, 'Recipe: Stormrage Chestguard'),
(131984, 197013, 1, 'Recipe: Bloodfang Chestpiece'),
(131985, 197014, 1, 'Recipe: Vest of Swift Execution'),
(131986, 197015, 1, 'Recipe: Ghoul Skin Tunic'),
(131987, 197016, 1, 'Recipe: Shadow Panther Hide Belt'),
(131988, 197017, 1, 'Recipe: Nightslayer Belt'),
(131989, 197018, 1, 'Recipe: Cenarion Belt'),
(131990, 197019, 1, 'Recipe: Southwind''s Grasp'),
(131991, 197020, 1, 'Recipe: Taut Dragonhide Belt'),
(131992, 197021, 1, 'Recipe: Stormrage Belt'),
(131993, 197022, 1, 'Recipe: Bloodfang Belt'),
(131994, 197023, 1, 'Recipe: Thick Qirajihide Belt'),
(131995, 197024, 1, 'Recipe: Regenerating Belt of Vek''nilash'),
(131996, 197025, 1, 'Recipe: Belt of Never-ending Agony'),
(131997, 197026, 1, 'Recipe: Salamander Scale Pants'),
(131998, 197027, 1, 'Recipe: Nightslayer Pants'),
(131999, 197028, 1, 'Recipe: Cenarion Leggings'),
(132000, 197029, 1, 'Recipe: Animist''s Leggings'),
(132001, 197030, 1, 'Recipe: Blooddrenched Leggings'),
(132002, 197031, 1, 'Recipe: Leggings of Immersion'),
(132003, 197032, 1, 'Recipe: Stormrage Legguards'),
(132004, 197033, 1, 'Recipe: Bloodfang Pants'),
(132005, 197034, 1, 'Recipe: Leggings of Apocalypse'),
(132006, 197035, 1, 'Recipe: Nightslayer Boots'),
(132007, 197036, 1, 'Recipe: Cenarion Boots'),
(132008, 197037, 1, 'Recipe: Boots of the Vanguard'),
(132009, 197038, 1, 'Recipe: Blooddrenched Footpads'),
(132010, 197039, 1, 'Recipe: Animist''s Boots'),
(132011, 197040, 1, 'Recipe: Stormrage Boots'),
(132012, 197041, 1, 'Recipe: Bloodfang Boots'),
(132013, 197042, 1, 'Recipe: Hive Tunneler''s Boots'),
(132014, 197043, 1, 'Recipe: Boots of the Shadow Flame'),
(132015, 197044, 1, 'Recipe: Boots of Displacement'),
(132016, 197045, 1, 'Recipe: Wristguards of Stability'),
(132017, 197046, 1, 'Recipe: Nightslayer Bracelets'),
(132018, 197047, 1, 'Recipe: Cenarion Bracers'),
(132019, 197048, 1, 'Recipe: Scaled Bracers of the Gorger'),
(132020, 197049, 1, 'Recipe: Beetle Scaled Wristguards'),
(132021, 197050, 1, 'Recipe: Stormrage Bracers'),
(132022, 197051, 1, 'Recipe: Bloodfang Bracers'),
(132023, 197052, 1, 'Recipe: Qiraji Execution Bracers'),
(132024, 197053, 1, 'Recipe: Shadow Panther Hide Gloves'),
(132025, 197054, 1, 'Recipe: Nightslayer Gloves'),
(132026, 197055, 1, 'Recipe: Cenarion Gloves'),
(132027, 197056, 1, 'Recipe: Aged Core Leather Gloves'),
(132028, 197057, 1, 'Recipe: Blooddrenched Grips'),
(132029, 197058, 1, 'Recipe: Toughened Silithid Hide Gloves'),
(132030, 197059, 1, 'Recipe: Gauntlets of New Life'),
(132031, 197060, 1, 'Recipe: Gauntlets of Southwind'),
(132032, 197061, 1, 'Recipe: Gloves of Ebru'),
(132033, 197062, 1, 'Recipe: Stormrage Handguards'),
(132034, 197063, 1, 'Recipe: Bloodfang Gloves'),
(132035, 197064, 1, 'Recipe: Gloves of Enforcement'),
(132036, 197065, 1, 'Recipe: Taut Dragonhide Gloves'),
(132037, 197066, 1, 'Recipe: Wasphide Gauntlets'),
(132038, 197067, 1, 'Recipe: Bile-Covered Gauntlets'),
(132039, 197068, 1, 'Recipe: Gloves of the Hidden Temple');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (196985, 196986, 196987, 196988, 196989, 196990, 196991, 196992, 196993, 196994, 196995, 196996, 196997, 196998, 196999, 197000, 197001, 197002, 197003, 197004, 197005, 197006, 197007, 197008, 197009, 197010, 197011, 197012, 197013, 197014, 197015, 197016, 197017, 197018, 197019, 197020, 197021, 197022, 197023, 197024, 197025, 197026, 197027, 197028, 197029, 197030, 197031, 197032, 197033, 197034, 197035, 197036, 197037, 197038, 197039, 197040, 197041, 197042, 197043, 197044, 197045, 197046, 197047, 197048, 197049, 197050, 197051, 197052, 197053, 197054, 197055, 197056, 197057, 197058, 197059, 197060, 197061, 197062, 197063, 197064, 197065, 197066, 197067, 197068);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (196985, 196986, 196987, 196988, 196989, 196990, 196991, 196992, 196993, 196994, 196995, 196996, 196997, 196998, 196999, 197000, 197001, 197002, 197003, 197004, 197005, 197006, 197007, 197008, 197009, 197010, 197011, 197012, 197013, 197014, 197015, 197016, 197017, 197018, 197019, 197020, 197021, 197022, 197023, 197024, 197025, 197026, 197027, 197028, 197029, 197030, 197031, 197032, 197033, 197034, 197035, 197036, 197037, 197038, 197039, 197040, 197041, 197042, 197043, 197044, 197045, 197046, 197047, 197048, 197049, 197050, 197051, 197052, 197053, 197054, 197055, 197056, 197057, 197058, 197059, 197060, 197061, 197062, 197063, 197064, 197065, 197066, 197067, 197068);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (196985, 196986, 196987, 196988, 196989, 196990, 196991, 196992, 196993, 196994, 196995, 196996, 196997, 196998, 196999, 197000, 197001, 197002, 197003, 197004, 197005, 197006, 197007, 197008, 197009, 197010, 197011, 197012, 197013, 197014, 197015, 197016, 197017, 197018, 197019, 197020, 197021, 197022, 197023, 197024, 197025, 197026, 197027, 197028, 197029, 197030, 197031, 197032, 197033, 197034, 197035, 197036, 197037, 197038, 197039, 197040, 197041, 197042, 197043, 197044, 197045, 197046, 197047, 197048, 197049, 197050, 197051, 197052, 197053, 197054, 197055, 197056, 197057, 197058, 197059, 197060, 197061, 197062, 197063, 197064, 197065, 197066, 197067, 197068);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (196985, 196986, 196987, 196988, 196989, 196990, 196991, 196992, 196993, 196994, 196995, 196996, 196997, 196998, 196999, 197000, 197001, 197002, 197003, 197004, 197005, 197006, 197007, 197008, 197009, 197010, 197011, 197012, 197013, 197014, 197015, 197016, 197017, 197018, 197019, 197020, 197021, 197022, 197023, 197024, 197025, 197026, 197027, 197028, 197029, 197030, 197031, 197032, 197033, 197034, 197035, 197036, 197037, 197038, 197039, 197040, 197041, 197042, 197043, 197044, 197045, 197046, 197047, 197048, 197049, 197050, 197051, 197052, 197053, 197054, 197055, 197056, 197057, 197058, 197059, 197060, 197061, 197062, 197063, 197064, 197065, 197066, 197067, 197068);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `item_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

-- Сумма шансов группы 20 больше 100 %: книги Кожевника падают группой 21.
UPDATE `creature_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (15263, 15544) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
