-- Основы добычи Кожевника: кожа, подземелья
-- Сломанный предмет встаёт в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 9420 AND `stat_type2` = 3 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 7755 AND `stat_type1` = 4 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value2` = 16 WHERE `entry` = 10774 AND `stat_type2` = 7 AND `stat_value2` = 15;
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 10774 AND `stat_type3` = 3 AND `stat_value3` = 6;
UPDATE `item_template` SET `stat_value4` = 12 WHERE `entry` = 14503 AND `stat_type4` = 7 AND `stat_value4` = 10;
UPDATE `item_template` SET `stat_value1` = 11 WHERE `entry` = 9406 AND `stat_type1` = 5 AND `stat_value1` = 12;
UPDATE `item_template` SET `stat_value2` = 3 WHERE `entry` = 9406 AND `stat_type2` = 4 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 20 WHERE `entry` = 10583 AND `stat_type1` = 3 AND `stat_value1` = 19;
UPDATE `item_template` SET `stat_value5` = 15 WHERE `entry` = 13378 AND `stat_type5` = 7 AND `stat_value5` = 13;
UPDATE `item_template` SET `stat_value2` = 20 WHERE `entry` = 7760 AND `stat_type2` = 6 AND `stat_value2` = 19;
UPDATE `item_template` SET `stat_value1` = 5 WHERE `entry` = 7760 AND `stat_type1` = 5 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value3` = 15 WHERE `entry` = 16719 AND `stat_type3` = 7 AND `stat_value3` = 14;
UPDATE `item_template` SET `stat_value2` = 15 WHERE `entry` = 16719 AND `stat_type2` = 6 AND `stat_value2` = 14;
UPDATE `item_template` SET `stat_value1` = 15 WHERE `entry` = 16719 AND `stat_type1` = 5 AND `stat_value1` = 14;
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 12470 AND `stat_type3` = 4 AND `stat_value3` = 6;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(9420, 131808, 'Broken Adventurer''s Pith Helmet'),
(9479, 131809, 'Broken Embrace of the Lycan'),
(17740, 131810, 'Broken Soothsayer''s Headdress'),
(18698, 131811, 'Broken Tattered Leather Hood'),
(11735, 131812, 'Broken Ragefury Eyepatch'),
(11925, 131813, 'Broken Ghostshroud'),
(13404, 131814, 'Broken Mask of the Unforgiven'),
(18325, 131815, 'Broken Felhide Cap'),
(18490, 131816, 'Broken Insightful Hood'),
(22407, 131817, 'Broken Helm of the New Moon'),
(14539, 131818, 'Broken Bone Ring Helm'),
(16707, 131819, 'Broken Shadowcraft Cap'),
(16720, 131820, 'Broken Wildheart Cowl'),
(12587, 131821, 'Broken Eye of Rend'),
(2264, 131822, 'Broken Mantle of Thieves'),
(7755, 131823, 'Broken Flintrock Shoulders'),
(10774, 131824, 'Broken Fleshhide Shoulders'),
(17749, 131825, 'Broken Phytoskin Spaulders'),
(11685, 131826, 'Broken Splinthide Shoulders'),
(18699, 131827, 'Broken Icy Tomb Spaulders'),
(22241, 131828, 'Broken Dark Warder''s Pauldrons'),
(13257, 131829, 'Broken Demonic Runed Spaulders'),
(16708, 131830, 'Broken Shadowcraft Spaulders'),
(16718, 131831, 'Broken Wildheart Spaulders'),
(12927, 131832, 'Broken Truestrike Shoulders'),
(18528, 131833, 'Broken Cyclone Spaulders'),
(14503, 131834, 'Broken Death''s Clutch'),
(18374, 131835, 'Broken Flamescarred Shoulders'),
(13358, 131836, 'Broken Wyrmtongue Shoulders'),
(10399, 131837, 'Broken Blackened Defias Armor'),
(1489, 131838, 'Broken Gloomshroud Armor'),
(9406, 131839, 'Broken Spirewind Fetter'),
(10583, 131840, 'Broken Quillward Harness'),
(9473, 131841, 'Broken Jinxed Hoodoo Skin'),
(17742, 131842, 'Broken Fungus Shroud Armor'),
(11747, 131843, 'Broken Flamestrider Robes'),
(12793, 131844, 'Broken Mixologist''s Tunic'),
(13378, 131845, 'Broken Songbird Blouse'),
(12603, 131846, 'Broken Nightbrace Tunic'),
(14637, 131847, 'Broken Cadaverous Armor'),
(13944, 131848, 'Broken Tombstone Breastplate'),
(18373, 131849, 'Broken Chestplate of Tranquility'),
(16706, 131850, 'Broken Wildheart Vest'),
(16721, 131851, 'Broken Shadowcraft Tunic'),
(22409, 131852, 'Broken Tunic of the Crescent Moon'),
(6911, 131853, 'Broken Moss Cinch'),
(11686, 131854, 'Broken Girdle of Beastial Fury'),
(16713, 131855, 'Broken Shadowcraft Belt'),
(16716, 131856, 'Broken Wildheart Belt'),
(13252, 131857, 'Broken Cloudrunner Girdle'),
(12606, 131858, 'Broken Crystallized Girdle'),
(14636, 131859, 'Broken Cadaverous Belt'),
(22325, 131860, 'Broken Belt of the Trickster'),
(14502, 131861, 'Broken Frostbite Girdle'),
(18391, 131862, 'Broken Eyestalk Cord'),
(18505, 131863, 'Broken Mugger''s Belt'),
(10410, 131864, 'Broken Leggings of the Fang'),
(9509, 131865, 'Broken Petrolspill Leggings'),
(7760, 131866, 'Broken Warchief Kilt'),
(9474, 131867, 'Broken Jinxed Hoodoo Kilt'),
(10842, 131868, 'Broken Windscale Sarong'),
(18298, 131869, 'Broken Unbridled Leggings'),
(22271, 131870, 'Broken Leggings of Frenzied Magic'),
(11821, 131871, 'Broken Warstrife Leggings'),
(11823, 131872, 'Broken Luminary Kilt'),
(13169, 131873, 'Broken Tressermane Leggings'),
(14638, 131874, 'Broken Cadaverous Leggings'),
(16709, 131875, 'Broken Shadowcraft Pants'),
(16719, 131876, 'Broken Wildheart Kilt'),
(18390, 131877, 'Broken Tanglemoss Leggings'),
(18682, 131878, 'Broken Ghoul Skin Leggings'),
(14545, 131879, 'Broken Ghostloom Leggings'),
(18736, 131880, 'Broken Plaguehound Leggings'),
(12963, 131881, 'Broken Blademaster Leggings'),
(10582, 131882, 'Broken Briar Tredders'),
(12470, 131883, 'Broken Sandstalker Ankleguards'),
(10801, 131884, 'Broken Slitherscale Boots'),
(17728, 131885, 'Broken Albino Crocscale Boots'),
(11675, 131886, 'Broken Shadefiend Boots'),
(18043, 131887, 'Broken Coal Miner Boots'),
(22275, 131888, 'Broken Firemoss Boots'),
(18322, 131889, 'Broken Waterspout Boots'),
(12553, 131890, 'Broken Swiftwalker Boots'),
(16711, 131891, 'Broken Shadowcraft Boots'),
(16715, 131892, 'Broken Wildheart Boots'),
(13210, 131893, 'Broken Pads of the Dread Wolf'),
(13954, 131894, 'Broken Verdant Footpads'),
(14641, 131895, 'Broken Cadaverous Walkers'),
(18716, 131896, 'Broken Ash Covered Boots'),
(22472, 131897, 'Broken Boots of Ferocity'),
(13398, 131898, 'Broken Boots of the Shrieker'),
(16710, 131899, 'Broken Shadowcraft Bracers'),
(16714, 131900, 'Broken Wildheart Bracers'),
(18700, 131901, 'Broken Malefic Bracers'),
(18726, 131902, 'Broken Magistrate''s Cuffs'),
(22204, 131903, 'Broken Wristguards of Renown'),
(13208, 131904, 'Broken Bleak Howler Armguards'),
(18375, 131905, 'Broken Bracers of the Eclipse'),
(12966, 131906, 'Broken Blackmist Armguards'),
(18525, 131907, 'Broken Bracers of Prosperity'),
(888, 131908, 'Broken Naga Battle Gloves'),
(1978, 131909, 'Broken Wolfclaw Gloves'),
(7690, 131910, 'Broken Ebon Vise'),
(12464, 131911, 'Broken Bloodfire Talons'),
(11665, 131912, 'Broken Ogreseer Fists'),
(12547, 131913, 'Broken Mar Alom''s Grip'),
(18744, 131914, 'Broken Plaguebat Fur Gloves'),
(13395, 131915, 'Broken Skul''s Fingerbone Claws'),
(16712, 131916, 'Broken Shadowcraft Gloves'),
(16717, 131917, 'Broken Wildheart Gloves'),
(18309, 131918, 'Broken Gloves of Restoration'),
(18344, 131919, 'Broken Stonebark Gauntlets'),
(13184, 131920, 'Broken Fallbrush Handgrips'),
(13957, 131921, 'Broken Gargoyle Slashers'),
(14640, 131922, 'Broken Cadaverous Gloves'),
(18377, 131923, 'Broken Quickdraw Gloves'),
(12960, 131924, 'Broken Tribal War Feathers'),
(10783, 131925, 'Broken Atal''ai Spaulders'),
(9455, 131926, 'Broken Emissary Cuffs'),
(9428, 131927, 'Broken Unearthed Bands'),
(10800, 131928, 'Broken Darkwater Bracers'),
(11764, 131929, 'Broken Cinderhide Armsplints'),
(10777, 131930, 'Broken Arachnid Gloves'),
(13258, 131931, 'Broken Slaghide Gauntlets');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(131808, 196845, 1, 'Recipe: Adventurer''s Pith Helmet'),
(131809, 196846, 1, 'Recipe: Embrace of the Lycan'),
(131810, 196847, 1, 'Recipe: Soothsayer''s Headdress'),
(131811, 196848, 1, 'Recipe: Tattered Leather Hood'),
(131812, 196849, 1, 'Recipe: Ragefury Eyepatch'),
(131813, 196850, 1, 'Recipe: Ghostshroud'),
(131814, 196851, 1, 'Recipe: Mask of the Unforgiven'),
(131815, 196852, 1, 'Recipe: Felhide Cap'),
(131816, 196853, 1, 'Recipe: Insightful Hood'),
(131817, 196854, 1, 'Recipe: Helm of the New Moon'),
(131818, 196855, 1, 'Recipe: Bone Ring Helm'),
(131819, 196856, 1, 'Recipe: Shadowcraft Cap'),
(131820, 196857, 1, 'Recipe: Wildheart Cowl'),
(131821, 196858, 1, 'Recipe: Eye of Rend'),
(131822, 196859, 1, 'Recipe: Mantle of Thieves'),
(131823, 196860, 1, 'Recipe: Flintrock Shoulders'),
(131824, 196861, 1, 'Recipe: Fleshhide Shoulders'),
(131825, 196862, 1, 'Recipe: Phytoskin Spaulders'),
(131826, 196863, 1, 'Recipe: Splinthide Shoulders'),
(131827, 196864, 1, 'Recipe: Icy Tomb Spaulders'),
(131828, 196865, 1, 'Recipe: Dark Warder''s Pauldrons'),
(131829, 196866, 1, 'Recipe: Demonic Runed Spaulders'),
(131830, 196867, 1, 'Recipe: Shadowcraft Spaulders'),
(131831, 196868, 1, 'Recipe: Wildheart Spaulders'),
(131832, 196869, 1, 'Recipe: Truestrike Shoulders'),
(131833, 196870, 1, 'Recipe: Cyclone Spaulders'),
(131834, 196871, 1, 'Recipe: Death''s Clutch'),
(131835, 196872, 1, 'Recipe: Flamescarred Shoulders'),
(131836, 196873, 1, 'Recipe: Wyrmtongue Shoulders'),
(131837, 196874, 1, 'Recipe: Blackened Defias Armor'),
(131838, 196875, 1, 'Recipe: Gloomshroud Armor'),
(131839, 196876, 1, 'Recipe: Spirewind Fetter'),
(131840, 196877, 1, 'Recipe: Quillward Harness'),
(131841, 196878, 1, 'Recipe: Jinxed Hoodoo Skin'),
(131842, 196879, 1, 'Recipe: Fungus Shroud Armor'),
(131843, 196880, 1, 'Recipe: Flamestrider Robes'),
(131844, 196881, 1, 'Recipe: Mixologist''s Tunic'),
(131845, 196882, 1, 'Recipe: Songbird Blouse'),
(131846, 196883, 1, 'Recipe: Nightbrace Tunic'),
(131847, 196884, 1, 'Recipe: Cadaverous Armor'),
(131848, 196885, 1, 'Recipe: Tombstone Breastplate'),
(131849, 196886, 1, 'Recipe: Chestplate of Tranquility'),
(131850, 196887, 1, 'Recipe: Wildheart Vest'),
(131851, 196888, 1, 'Recipe: Shadowcraft Tunic'),
(131852, 196889, 1, 'Recipe: Tunic of the Crescent Moon'),
(131853, 196890, 1, 'Recipe: Moss Cinch'),
(131854, 196891, 1, 'Recipe: Girdle of Beastial Fury'),
(131855, 196892, 1, 'Recipe: Shadowcraft Belt'),
(131856, 196893, 1, 'Recipe: Wildheart Belt'),
(131857, 196894, 1, 'Recipe: Cloudrunner Girdle'),
(131858, 196895, 1, 'Recipe: Crystallized Girdle'),
(131859, 196896, 1, 'Recipe: Cadaverous Belt'),
(131860, 196897, 1, 'Recipe: Belt of the Trickster'),
(131861, 196898, 1, 'Recipe: Frostbite Girdle'),
(131862, 196899, 1, 'Recipe: Eyestalk Cord'),
(131863, 196900, 1, 'Recipe: Mugger''s Belt'),
(131864, 196901, 1, 'Recipe: Leggings of the Fang'),
(131865, 196902, 1, 'Recipe: Petrolspill Leggings'),
(131866, 196903, 1, 'Recipe: Warchief Kilt'),
(131867, 196904, 1, 'Recipe: Jinxed Hoodoo Kilt'),
(131868, 196905, 1, 'Recipe: Windscale Sarong'),
(131869, 196906, 1, 'Recipe: Unbridled Leggings'),
(131870, 196907, 1, 'Recipe: Leggings of Frenzied Magic'),
(131871, 196908, 1, 'Recipe: Warstrife Leggings'),
(131872, 196909, 1, 'Recipe: Luminary Kilt'),
(131873, 196910, 1, 'Recipe: Tressermane Leggings'),
(131874, 196911, 1, 'Recipe: Cadaverous Leggings'),
(131875, 196912, 1, 'Recipe: Shadowcraft Pants'),
(131876, 196913, 1, 'Recipe: Wildheart Kilt'),
(131877, 196914, 1, 'Recipe: Tanglemoss Leggings'),
(131878, 196915, 1, 'Recipe: Ghoul Skin Leggings'),
(131879, 196916, 1, 'Recipe: Ghostloom Leggings'),
(131880, 196917, 1, 'Recipe: Plaguehound Leggings'),
(131881, 196918, 1, 'Recipe: Blademaster Leggings'),
(131882, 196919, 1, 'Recipe: Briar Tredders'),
(131883, 196920, 1, 'Recipe: Sandstalker Ankleguards'),
(131884, 196921, 1, 'Recipe: Slitherscale Boots'),
(131885, 196922, 1, 'Recipe: Albino Crocscale Boots'),
(131886, 196923, 1, 'Recipe: Shadefiend Boots'),
(131887, 196924, 1, 'Recipe: Coal Miner Boots'),
(131888, 196925, 1, 'Recipe: Firemoss Boots'),
(131889, 196926, 1, 'Recipe: Waterspout Boots'),
(131890, 196927, 1, 'Recipe: Swiftwalker Boots'),
(131891, 196928, 1, 'Recipe: Shadowcraft Boots'),
(131892, 196929, 1, 'Recipe: Wildheart Boots'),
(131893, 196930, 1, 'Recipe: Pads of the Dread Wolf'),
(131894, 196931, 1, 'Recipe: Verdant Footpads'),
(131895, 196932, 1, 'Recipe: Cadaverous Walkers'),
(131896, 196933, 1, 'Recipe: Ash Covered Boots'),
(131897, 196934, 1, 'Recipe: Boots of Ferocity'),
(131898, 196935, 1, 'Recipe: Boots of the Shrieker'),
(131899, 196936, 1, 'Recipe: Shadowcraft Bracers'),
(131900, 196937, 1, 'Recipe: Wildheart Bracers'),
(131901, 196938, 1, 'Recipe: Malefic Bracers'),
(131902, 196939, 1, 'Recipe: Magistrate''s Cuffs'),
(131903, 196940, 1, 'Recipe: Wristguards of Renown'),
(131904, 196941, 1, 'Recipe: Bleak Howler Armguards'),
(131905, 196942, 1, 'Recipe: Bracers of the Eclipse'),
(131906, 196943, 1, 'Recipe: Blackmist Armguards'),
(131907, 196944, 1, 'Recipe: Bracers of Prosperity'),
(131908, 196945, 1, 'Recipe: Naga Battle Gloves'),
(131909, 196946, 1, 'Recipe: Wolfclaw Gloves'),
(131910, 196947, 1, 'Recipe: Ebon Vise'),
(131911, 196948, 1, 'Recipe: Bloodfire Talons'),
(131912, 196949, 1, 'Recipe: Ogreseer Fists'),
(131913, 196950, 1, 'Recipe: Mar Alom''s Grip'),
(131914, 196951, 1, 'Recipe: Plaguebat Fur Gloves'),
(131915, 196952, 1, 'Recipe: Skul''s Fingerbone Claws'),
(131916, 196953, 1, 'Recipe: Shadowcraft Gloves'),
(131917, 196954, 1, 'Recipe: Wildheart Gloves'),
(131918, 196955, 1, 'Recipe: Gloves of Restoration'),
(131919, 196956, 1, 'Recipe: Stonebark Gauntlets'),
(131920, 196957, 1, 'Recipe: Fallbrush Handgrips'),
(131921, 196958, 1, 'Recipe: Gargoyle Slashers'),
(131922, 196959, 1, 'Recipe: Cadaverous Gloves'),
(131923, 196960, 1, 'Recipe: Quickdraw Gloves'),
(131924, 196961, 3, 'Recipe: Tribal War Feathers of Frost Resistance'),
(131924, 196962, 3, 'Recipe: Tribal War Feathers of Fire Resistance'),
(131924, 196963, 3, 'Recipe: Tribal War Feathers of Shadow Resistance'),
(131925, 196964, 3, 'Recipe: Atal''ai Spaulders of the Wolf'),
(131925, 196965, 3, 'Recipe: Atal''ai Spaulders of the Tiger'),
(131925, 196966, 3, 'Recipe: Atal''ai Spaulders of the Owl'),
(131926, 196967, 3, 'Recipe: Emissary Cuffs of the Falcon'),
(131926, 196968, 3, 'Recipe: Emissary Cuffs of the Wolf'),
(131926, 196969, 3, 'Recipe: Emissary Cuffs of the Owl'),
(131927, 196970, 3, 'Recipe: Unearthed Bands of the Monkey'),
(131927, 196971, 3, 'Recipe: Unearthed Bands of the Owl'),
(131927, 196972, 3, 'Recipe: Unearthed Bands of the Eagle'),
(131928, 196973, 3, 'Recipe: Darkwater Bracers of the Tiger'),
(131928, 196974, 3, 'Recipe: Darkwater Bracers of the Eagle'),
(131928, 196975, 3, 'Recipe: Darkwater Bracers of the Gorilla'),
(131929, 196976, 3, 'Recipe: Cinderhide Armsplints of the Owl'),
(131929, 196977, 3, 'Recipe: Cinderhide Armsplints of the Boar'),
(131929, 196978, 3, 'Recipe: Cinderhide Armsplints of the Bear'),
(131930, 196979, 3, 'Recipe: Arachnid Gloves of the Falcon'),
(131930, 196980, 3, 'Recipe: Arachnid Gloves of the Wolf'),
(131930, 196981, 3, 'Recipe: Arachnid Gloves of the Bear'),
(131931, 196982, 3, 'Recipe: Slaghide Gauntlets of the Eagle'),
(131931, 196983, 3, 'Recipe: Slaghide Gauntlets of the Whale'),
(131931, 196984, 3, 'Recipe: Slaghide Gauntlets of the Bear');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (196845, 196846, 196847, 196848, 196849, 196850, 196851, 196852, 196853, 196854, 196855, 196856, 196857, 196858, 196859, 196860, 196861, 196862, 196863, 196864, 196865, 196866, 196867, 196868, 196869, 196870, 196871, 196872, 196873, 196874, 196875, 196876, 196877, 196878, 196879, 196880, 196881, 196882, 196883, 196884, 196885, 196886, 196887, 196888, 196889, 196890, 196891, 196892, 196893, 196894, 196895, 196896, 196897, 196898, 196899, 196900, 196901, 196902, 196903, 196904, 196905, 196906, 196907, 196908, 196909, 196910, 196911, 196912, 196913, 196914, 196915, 196916, 196917, 196918, 196919, 196920, 196921, 196922, 196923, 196924, 196925, 196926, 196927, 196928, 196929, 196930, 196931, 196932, 196933, 196934, 196935, 196936, 196937, 196938, 196939, 196940, 196941, 196942, 196943, 196944, 196945, 196946, 196947, 196948, 196949, 196950, 196951, 196952, 196953, 196954, 196955, 196956, 196957, 196958, 196959, 196960, 196961, 196962, 196963, 196964, 196965, 196966, 196967, 196968, 196969, 196970, 196971, 196972, 196973, 196974, 196975, 196976, 196977, 196978, 196979, 196980, 196981, 196982, 196983, 196984);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (196845, 196846, 196847, 196848, 196849, 196850, 196851, 196852, 196853, 196854, 196855, 196856, 196857, 196858, 196859, 196860, 196861, 196862, 196863, 196864, 196865, 196866, 196867, 196868, 196869, 196870, 196871, 196872, 196873, 196874, 196875, 196876, 196877, 196878, 196879, 196880, 196881, 196882, 196883, 196884, 196885, 196886, 196887, 196888, 196889, 196890, 196891, 196892, 196893, 196894, 196895, 196896, 196897, 196898, 196899, 196900, 196901, 196902, 196903, 196904, 196905, 196906, 196907, 196908, 196909, 196910, 196911, 196912, 196913, 196914, 196915, 196916, 196917, 196918, 196919, 196920, 196921, 196922, 196923, 196924, 196925, 196926, 196927, 196928, 196929, 196930, 196931, 196932, 196933, 196934, 196935, 196936, 196937, 196938, 196939, 196940, 196941, 196942, 196943, 196944, 196945, 196946, 196947, 196948, 196949, 196950, 196951, 196952, 196953, 196954, 196955, 196956, 196957, 196958, 196959, 196960, 196961, 196962, 196963, 196964, 196965, 196966, 196967, 196968, 196969, 196970, 196971, 196972, 196973, 196974, 196975, 196976, 196977, 196978, 196979, 196980, 196981, 196982, 196983, 196984);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (196845, 196846, 196847, 196848, 196849, 196850, 196851, 196852, 196853, 196854, 196855, 196856, 196857, 196858, 196859, 196860, 196861, 196862, 196863, 196864, 196865, 196866, 196867, 196868, 196869, 196870, 196871, 196872, 196873, 196874, 196875, 196876, 196877, 196878, 196879, 196880, 196881, 196882, 196883, 196884, 196885, 196886, 196887, 196888, 196889, 196890, 196891, 196892, 196893, 196894, 196895, 196896, 196897, 196898, 196899, 196900, 196901, 196902, 196903, 196904, 196905, 196906, 196907, 196908, 196909, 196910, 196911, 196912, 196913, 196914, 196915, 196916, 196917, 196918, 196919, 196920, 196921, 196922, 196923, 196924, 196925, 196926, 196927, 196928, 196929, 196930, 196931, 196932, 196933, 196934, 196935, 196936, 196937, 196938, 196939, 196940, 196941, 196942, 196943, 196944, 196945, 196946, 196947, 196948, 196949, 196950, 196951, 196952, 196953, 196954, 196955, 196956, 196957, 196958, 196959, 196960, 196961, 196962, 196963, 196964, 196965, 196966, 196967, 196968, 196969, 196970, 196971, 196972, 196973, 196974, 196975, 196976, 196977, 196978, 196979, 196980, 196981, 196982, 196983, 196984);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (196845, 196846, 196847, 196848, 196849, 196850, 196851, 196852, 196853, 196854, 196855, 196856, 196857, 196858, 196859, 196860, 196861, 196862, 196863, 196864, 196865, 196866, 196867, 196868, 196869, 196870, 196871, 196872, 196873, 196874, 196875, 196876, 196877, 196878, 196879, 196880, 196881, 196882, 196883, 196884, 196885, 196886, 196887, 196888, 196889, 196890, 196891, 196892, 196893, 196894, 196895, 196896, 196897, 196898, 196899, 196900, 196901, 196902, 196903, 196904, 196905, 196906, 196907, 196908, 196909, 196910, 196911, 196912, 196913, 196914, 196915, 196916, 196917, 196918, 196919, 196920, 196921, 196922, 196923, 196924, 196925, 196926, 196927, 196928, 196929, 196930, 196931, 196932, 196933, 196934, 196935, 196936, 196937, 196938, 196939, 196940, 196941, 196942, 196943, 196944, 196945, 196946, 196947, 196948, 196949, 196950, 196951, 196952, 196953, 196954, 196955, 196956, 196957, 196958, 196959, 196960, 196961, 196962, 196963, 196964, 196965, 196966, 196967, 196968, 196969, 196970, 196971, 196972, 196973, 196974, 196975, 196976, 196977, 196978, 196979, 196980, 196981, 196982, 196983, 196984);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `item_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

-- Условие добычи оригинала переходит на сломанный предмет и его книги.
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
  `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT c.`SourceTypeOrReferenceId`, c.`SourceGroup`, d.`broken`, c.`SourceId`, c.`ElseGroup`, c.`ConditionTypeOrReference`,
  c.`ConditionTarget`, c.`ConditionValue1`, c.`ConditionValue2`, c.`ConditionValue3`, c.`NegativeCondition`, c.`ErrorType`, c.`ErrorTextId`, c.`ScriptName`, d.`broken_comment`
FROM `conditions` c
JOIN `ap_tmp_drop_base` d ON d.`original` = c.`SourceEntry`
JOIN `creature_loot_template` l ON l.`Entry` = c.`SourceGroup` AND l.`Item` = d.`broken`
WHERE c.`SourceTypeOrReferenceId` = 1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
  `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT c.`SourceTypeOrReferenceId`, c.`SourceGroup`, b.`book`, c.`SourceId`, c.`ElseGroup`, c.`ConditionTypeOrReference`,
  c.`ConditionTarget`, c.`ConditionValue1`, c.`ConditionValue2`, c.`ConditionValue3`, c.`NegativeCondition`, c.`ErrorType`, c.`ErrorTextId`, c.`ScriptName`, b.`book_comment`
FROM `conditions` c
JOIN `ap_tmp_drop_base` d ON d.`original` = c.`SourceEntry`
JOIN `ap_tmp_drop_book` b ON b.`broken` = d.`broken`
JOIN `creature_loot_template` l ON l.`Entry` = c.`SourceGroup` AND l.`Item` = b.`book`
WHERE c.`SourceTypeOrReferenceId` = 1;
DELETE c FROM `conditions` c
JOIN `ap_tmp_drop_base` d ON d.`original` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` = 1;

-- Сумма шансов группы 20 больше 100 %: книги Кожевника падают группой 21.
UPDATE `creature_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (1853) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
