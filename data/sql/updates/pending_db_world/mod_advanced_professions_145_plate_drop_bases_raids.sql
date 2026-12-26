-- Основы добычи лат Бронника 36+ (рейды)
-- Сломанный предмет встаёт в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 16866 AND `stat_type2` = 4 AND `stat_value2` = 15;
UPDATE `item_template` SET `stat_value4` = 18 WHERE `entry` = 16955 AND `stat_type4` = 4 AND `stat_value4` = 17;
UPDATE `item_template` SET `stat_value2` = 18 WHERE `entry` = 16963 AND `stat_type2` = 4 AND `stat_value2` = 17;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 21639 AND `stat_type2` = 4 AND `stat_value2` = 11;
UPDATE `item_template` SET `stat_value3` = 15 WHERE `entry` = 21652 AND `stat_type3` = 3 AND `stat_value3` = 14;
UPDATE `item_template` SET `stat_value3` = 12 WHERE `entry` = 21486 AND `stat_type3` = 4 AND `stat_value3` = 11;
-- Предмет кузнечного дела: сломанная основа - рядом с чертежом (22222).
DELETE FROM `creature_loot_template` WHERE `Item` = 182762;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT `Entry`, 182762, 0, `Chance`, 0, `LootMode`, `GroupId`, 1, 1, 'Broken Thick Obsidian Breastplate' FROM `creature_loot_template` WHERE `Item` = 22222 AND `Reference` = 0;
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(20263, 182739, 'Broken Gurubashi Helm'),
(16854, 182740, 'Broken Lawbringer Helm'),
(16866, 182741, 'Broken Helm of Might'),
(21803, 182742, 'Broken Helm of the Holy Avenger'),
(21460, 182743, 'Broken Helm of Domination'),
(19372, 182744, 'Broken Helm of Endless Rage'),
(16955, 182745, 'Broken Judgement Crown'),
(16963, 182746, 'Broken Helm of Wrath'),
(23019, 182747, 'Broken Icebane Helmet'),
(16856, 182748, 'Broken Lawbringer Spaulders'),
(16868, 182749, 'Broken Pauldrons of Might'),
(21805, 182750, 'Broken Polished Obsidian Pauldrons'),
(19878, 182751, 'Broken Bloodsoaked Pauldrons'),
(21453, 182752, 'Broken Mantle of the Horusath'),
(19394, 182753, 'Broken Drake Talon Pauldrons'),
(16953, 182754, 'Broken Judgement Spaulders'),
(16961, 182755, 'Broken Pauldrons of Wrath'),
(21683, 182756, 'Broken Mantle of the Desert Crusade'),
(21639, 182757, 'Broken Pauldrons of the Unrelenting'),
(22940, 182758, 'Broken Icebane Pauldrons'),
(23667, 182759, 'Broken Spaulders of the Grand Crusader'),
(16853, 182760, 'Broken Lawbringer Chestguard'),
(16865, 182761, 'Broken Breastplate of Might'),
(22196, 182762, 'Broken Thick Obsidian Breastplate'),
(21814, 182763, 'Broken Breastplate of Annihilation'),
(16958, 182764, 'Broken Judgement Breastplate'),
(16966, 182765, 'Broken Breastplate of Wrath'),
(21652, 182766, 'Broken Silithid Carapace Chestguard'),
(23000, 182767, 'Broken Plated Abomination Ribcage'),
(16858, 182768, 'Broken Lawbringer Belt'),
(16864, 182769, 'Broken Belt of Might'),
(21503, 182770, 'Broken Belt of the Sand Reaver'),
(21692, 182771, 'Broken Triad Girdle'),
(16952, 182772, 'Broken Judgement Belt'),
(16960, 182773, 'Broken Waistband of Wrath'),
(19392, 182774, 'Broken Girdle of the Fallen Crusader'),
(19137, 182775, 'Broken Onslaught Girdle'),
(21598, 182776, 'Broken Royal Qiraji Belt'),
(21606, 182777, 'Broken Belt of the Fallen Emperor'),
(23219, 182778, 'Broken Girdle of the Mentor'),
(23666, 182779, 'Broken Belt of the Grand Crusader'),
(18861, 182780, 'Broken Flamewaker Legplates'),
(16855, 182781, 'Broken Lawbringer Legplates'),
(16867, 182782, 'Broken Legplates of Might'),
(19855, 182783, 'Broken Bloodsoaked Legplates'),
(20266, 182784, 'Broken Peacekeeper Leggings'),
(21495, 182785, 'Broken Legplates of the Qiraji Command'),
(21475, 182786, 'Broken Legplates of the Destroyer'),
(19402, 182787, 'Broken Legguards of the Fallen Crusader'),
(16954, 182788, 'Broken Judgement Legplates'),
(16962, 182789, 'Broken Legplates of Wrath'),
(21667, 182790, 'Broken Legplates of Blazing Light'),
(23068, 182791, 'Broken Legplates of Carnage'),
(23668, 182792, 'Broken Leggings of the Grand Crusader'),
(16859, 182793, 'Broken Lawbringer Boots'),
(16862, 182794, 'Broken Sabatons of Might'),
(19913, 182795, 'Broken Bloodsoaked Greaves'),
(20265, 182796, 'Broken Peacekeeper Boots'),
(18806, 182797, 'Broken Core Forged Greaves'),
(18824, 182798, 'Broken Magma Tempered Boots'),
(21481, 182799, 'Broken Boots of the Desert Protector'),
(21490, 182800, 'Broken Slime Kickers'),
(21704, 182801, 'Broken Boots of the Redeemed Prophecy'),
(21706, 182802, 'Broken Boots of the Unwavering Will'),
(21688, 182803, 'Broken Boots of the Fallen Hero'),
(16957, 182804, 'Broken Judgement Sabatons'),
(16965, 182805, 'Broken Sabatons of Wrath'),
(19387, 182806, 'Broken Chromatic Boots'),
(16857, 182807, 'Broken Lawbringer Bracers'),
(16861, 182808, 'Broken Bracers of Might'),
(21457, 182809, 'Broken Bracers of Brutality'),
(16951, 182810, 'Broken Judgement Bindings'),
(16959, 182811, 'Broken Bracelets of Wrath'),
(21618, 182812, 'Broken Hive Defiler Wristguards'),
(22936, 182813, 'Broken Wristguards of Vengeance'),
(16860, 182814, 'Broken Lawbringer Gauntlets'),
(16863, 182815, 'Broken Gauntlets of Might'),
(20264, 182816, 'Broken Peacekeeper Gauntlets'),
(21479, 182817, 'Broken Gauntlets of the Immovable'),
(21486, 182818, 'Broken Gloves of the Swarm'),
(22714, 182819, 'Broken Sacrificial Gauntlets'),
(19143, 182820, 'Broken Flameguard Gauntlets'),
(19894, 182821, 'Broken Bloodsoaked Gauntlets'),
(21691, 182822, 'Broken Ooze-ridden Gauntlets'),
(21889, 182823, 'Broken Gloves of the Redeemed Prophecy'),
(16956, 182824, 'Broken Judgement Gauntlets'),
(16964, 182825, 'Broken Gauntlets of Wrath'),
(21674, 182826, 'Broken Gauntlets of Steadfast Determination'),
(21623, 182827, 'Broken Gauntlets of the Righteous Champion'),
(21581, 182828, 'Broken Gauntlets of Annihilation');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(182739, 194036, 1, 'Recipe: Gurubashi Helm'),
(182740, 194037, 1, 'Recipe: Lawbringer Helm'),
(182741, 194038, 1, 'Recipe: Helm of Might'),
(182742, 194039, 1, 'Recipe: Helm of the Holy Avenger'),
(182743, 194040, 1, 'Recipe: Helm of Domination'),
(182744, 194041, 1, 'Recipe: Helm of Endless Rage'),
(182745, 194042, 1, 'Recipe: Judgement Crown'),
(182746, 194043, 1, 'Recipe: Helm of Wrath'),
(182747, 194044, 1, 'Recipe: Icebane Helmet'),
(182748, 194045, 1, 'Recipe: Lawbringer Spaulders'),
(182749, 194046, 1, 'Recipe: Pauldrons of Might'),
(182750, 194047, 1, 'Recipe: Polished Obsidian Pauldrons'),
(182751, 194048, 1, 'Recipe: Bloodsoaked Pauldrons'),
(182752, 194049, 1, 'Recipe: Mantle of the Horusath'),
(182753, 194050, 1, 'Recipe: Drake Talon Pauldrons'),
(182754, 194051, 1, 'Recipe: Judgement Spaulders'),
(182755, 194052, 1, 'Recipe: Pauldrons of Wrath'),
(182756, 194053, 1, 'Recipe: Mantle of the Desert Crusade'),
(182757, 194054, 1, 'Recipe: Pauldrons of the Unrelenting'),
(182758, 194055, 1, 'Recipe: Icebane Pauldrons'),
(182759, 194056, 1, 'Recipe: Spaulders of the Grand Crusader'),
(182760, 194057, 1, 'Recipe: Lawbringer Chestguard'),
(182761, 194058, 1, 'Recipe: Breastplate of Might'),
(182762, 194059, 1, 'Recipe: Thick Obsidian Breastplate'),
(182763, 194060, 1, 'Recipe: Breastplate of Annihilation'),
(182764, 194061, 1, 'Recipe: Judgement Breastplate'),
(182765, 194062, 1, 'Recipe: Breastplate of Wrath'),
(182766, 194063, 1, 'Recipe: Silithid Carapace Chestguard'),
(182767, 194064, 1, 'Recipe: Plated Abomination Ribcage'),
(182768, 194065, 1, 'Recipe: Lawbringer Belt'),
(182769, 194066, 1, 'Recipe: Belt of Might'),
(182770, 194067, 1, 'Recipe: Belt of the Sand Reaver'),
(182771, 194068, 1, 'Recipe: Triad Girdle'),
(182772, 194069, 1, 'Recipe: Judgement Belt'),
(182773, 194070, 1, 'Recipe: Waistband of Wrath'),
(182774, 194071, 1, 'Recipe: Girdle of the Fallen Crusader'),
(182775, 194072, 1, 'Recipe: Onslaught Girdle'),
(182776, 194073, 1, 'Recipe: Royal Qiraji Belt'),
(182777, 194074, 1, 'Recipe: Belt of the Fallen Emperor'),
(182778, 194075, 1, 'Recipe: Girdle of the Mentor'),
(182779, 194076, 1, 'Recipe: Belt of the Grand Crusader'),
(182780, 194077, 1, 'Recipe: Flamewaker Legplates'),
(182781, 194078, 1, 'Recipe: Lawbringer Legplates'),
(182782, 194079, 1, 'Recipe: Legplates of Might'),
(182783, 194080, 1, 'Recipe: Bloodsoaked Legplates'),
(182784, 194081, 1, 'Recipe: Peacekeeper Leggings'),
(182785, 194082, 1, 'Recipe: Legplates of the Qiraji Command'),
(182786, 194083, 1, 'Recipe: Legplates of the Destroyer'),
(182787, 194084, 1, 'Recipe: Legguards of the Fallen Crusader'),
(182788, 194085, 1, 'Recipe: Judgement Legplates'),
(182789, 194086, 1, 'Recipe: Legplates of Wrath'),
(182790, 194087, 1, 'Recipe: Legplates of Blazing Light'),
(182791, 194088, 1, 'Recipe: Legplates of Carnage'),
(182792, 194089, 1, 'Recipe: Leggings of the Grand Crusader'),
(182793, 194090, 1, 'Recipe: Lawbringer Boots'),
(182794, 194091, 1, 'Recipe: Sabatons of Might'),
(182795, 194092, 1, 'Recipe: Bloodsoaked Greaves'),
(182796, 194093, 1, 'Recipe: Peacekeeper Boots'),
(182797, 194094, 1, 'Recipe: Core Forged Greaves'),
(182798, 194095, 1, 'Recipe: Magma Tempered Boots'),
(182799, 194096, 1, 'Recipe: Boots of the Desert Protector'),
(182800, 194097, 1, 'Recipe: Slime Kickers'),
(182801, 194098, 1, 'Recipe: Boots of the Redeemed Prophecy'),
(182802, 194099, 1, 'Recipe: Boots of the Unwavering Will'),
(182803, 194100, 1, 'Recipe: Boots of the Fallen Hero'),
(182804, 194101, 1, 'Recipe: Judgement Sabatons'),
(182805, 194102, 1, 'Recipe: Sabatons of Wrath'),
(182806, 194103, 1, 'Recipe: Chromatic Boots'),
(182807, 194104, 1, 'Recipe: Lawbringer Bracers'),
(182808, 194105, 1, 'Recipe: Bracers of Might'),
(182809, 194106, 1, 'Recipe: Bracers of Brutality'),
(182810, 194107, 1, 'Recipe: Judgement Bindings'),
(182811, 194108, 1, 'Recipe: Bracelets of Wrath'),
(182812, 194109, 1, 'Recipe: Hive Defiler Wristguards'),
(182813, 194110, 1, 'Recipe: Wristguards of Vengeance'),
(182814, 194111, 1, 'Recipe: Lawbringer Gauntlets'),
(182815, 194112, 1, 'Recipe: Gauntlets of Might'),
(182816, 194113, 1, 'Recipe: Peacekeeper Gauntlets'),
(182817, 194114, 1, 'Recipe: Gauntlets of the Immovable'),
(182818, 194115, 1, 'Recipe: Gloves of the Swarm'),
(182819, 194116, 1, 'Recipe: Sacrificial Gauntlets'),
(182820, 194117, 1, 'Recipe: Flameguard Gauntlets'),
(182821, 194118, 1, 'Recipe: Bloodsoaked Gauntlets'),
(182822, 194119, 1, 'Recipe: Ooze-ridden Gauntlets'),
(182823, 194120, 1, 'Recipe: Gloves of the Redeemed Prophecy'),
(182824, 194121, 1, 'Recipe: Judgement Gauntlets'),
(182825, 194122, 1, 'Recipe: Gauntlets of Wrath'),
(182826, 194123, 1, 'Recipe: Gauntlets of Steadfast Determination'),
(182827, 194124, 1, 'Recipe: Gauntlets of the Righteous Champion'),
(182828, 194125, 1, 'Recipe: Gauntlets of Annihilation');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` = 20 AND `Item` IN (194036, 194037, 194038, 194039, 194040, 194041, 194042, 194043, 194044, 194045, 194046, 194047, 194048, 194049, 194050, 194051, 194052, 194053, 194054, 194055, 194056, 194057, 194058, 194059, 194060, 194061, 194062, 194063, 194064, 194065, 194066, 194067, 194068, 194069, 194070, 194071, 194072, 194073, 194074, 194075, 194076, 194077, 194078, 194079, 194080, 194081, 194082, 194083, 194084, 194085, 194086, 194087, 194088, 194089, 194090, 194091, 194092, 194093, 194094, 194095, 194096, 194097, 194098, 194099, 194100, 194101, 194102, 194103, 194104, 194105, 194106, 194107, 194108, 194109, 194110, 194111, 194112, 194113, 194114, 194115, 194116, 194117, 194118, 194119, 194120, 194121, 194122, 194123, 194124, 194125);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (194036, 194037, 194038, 194039, 194040, 194041, 194042, 194043, 194044, 194045, 194046, 194047, 194048, 194049, 194050, 194051, 194052, 194053, 194054, 194055, 194056, 194057, 194058, 194059, 194060, 194061, 194062, 194063, 194064, 194065, 194066, 194067, 194068, 194069, 194070, 194071, 194072, 194073, 194074, 194075, 194076, 194077, 194078, 194079, 194080, 194081, 194082, 194083, 194084, 194085, 194086, 194087, 194088, 194089, 194090, 194091, 194092, 194093, 194094, 194095, 194096, 194097, 194098, 194099, 194100, 194101, 194102, 194103, 194104, 194105, 194106, 194107, 194108, 194109, 194110, 194111, 194112, 194113, 194114, 194115, 194116, 194117, 194118, 194119, 194120, 194121, 194122, 194123, 194124, 194125);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (194036, 194037, 194038, 194039, 194040, 194041, 194042, 194043, 194044, 194045, 194046, 194047, 194048, 194049, 194050, 194051, 194052, 194053, 194054, 194055, 194056, 194057, 194058, 194059, 194060, 194061, 194062, 194063, 194064, 194065, 194066, 194067, 194068, 194069, 194070, 194071, 194072, 194073, 194074, 194075, 194076, 194077, 194078, 194079, 194080, 194081, 194082, 194083, 194084, 194085, 194086, 194087, 194088, 194089, 194090, 194091, 194092, 194093, 194094, 194095, 194096, 194097, 194098, 194099, 194100, 194101, 194102, 194103, 194104, 194105, 194106, 194107, 194108, 194109, 194110, 194111, 194112, 194113, 194114, 194115, 194116, 194117, 194118, 194119, 194120, 194121, 194122, 194123, 194124, 194125);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (194036, 194037, 194038, 194039, 194040, 194041, 194042, 194043, 194044, 194045, 194046, 194047, 194048, 194049, 194050, 194051, 194052, 194053, 194054, 194055, 194056, 194057, 194058, 194059, 194060, 194061, 194062, 194063, 194064, 194065, 194066, 194067, 194068, 194069, 194070, 194071, 194072, 194073, 194074, 194075, 194076, 194077, 194078, 194079, 194080, 194081, 194082, 194083, 194084, 194085, 194086, 194087, 194088, 194089, 194090, 194091, 194092, 194093, 194094, 194095, 194096, 194097, 194098, 194099, 194100, 194101, 194102, 194103, 194104, 194105, 194106, 194107, 194108, 194109, 194110, 194111, 194112, 194113, 194114, 194115, 194116, 194117, 194118, 194119, 194120, 194121, 194122, 194123, 194124, 194125);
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
