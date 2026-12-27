-- Основы добычи Портного: рейды: доспехи
-- Сломанный предмет встает в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value3` = 18 WHERE `entry` = 16914 AND `stat_type3` = 7 AND `stat_value3` = 17;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(16795, 136819, 'Broken Arcanist Crown'),
(16808, 136820, 'Broken Felheart Horns'),
(16813, 136821, 'Broken Circlet of Prophecy'),
(22720, 136822, 'Broken Zulian Headdress'),
(21472, 136823, 'Broken Dustwind Turban'),
(19886, 136824, 'Broken Hexxer''s Cover'),
(16914, 136825, 'Broken Netherwind Crown'),
(16921, 136826, 'Broken Halo of Transcendence'),
(16929, 136827, 'Broken Nemesis Skullcap'),
(21615, 136828, 'Broken Don Rigoberto''s Lost Hat'),
(19375, 136829, 'Broken Mish''undare, Circlet of the Mind Flayer'),
(23032, 136830, 'Broken Glacial Headdress'),
(23035, 136831, 'Broken Preceptor''s Hat'),
(16797, 136832, 'Broken Arcanist Mantle'),
(16807, 136833, 'Broken Felheart Shoulder Pads'),
(16816, 136834, 'Broken Mantle of Prophecy'),
(19370, 136835, 'Broken Mantle of the Blackwing Cabal'),
(21468, 136836, 'Broken Mantle of Maz''Nadir'),
(21694, 136837, 'Broken Ternary Mantle'),
(16917, 136838, 'Broken Netherwind Mantle'),
(16924, 136839, 'Broken Pauldrons of Transcendence'),
(16932, 136840, 'Broken Nemesis Spaulders'),
(21686, 136841, 'Broken Mantle of Phrenic Power'),
(22968, 136842, 'Broken Glacial Mantle'),
(22983, 136843, 'Broken Rime Covered Mantle'),
(20032, 136844, 'Broken Flowing Ritual Robes'),
(16798, 136845, 'Broken Arcanist Robes'),
(16809, 136846, 'Broken Felheart Robes'),
(16815, 136847, 'Broken Robes of Prophecy'),
(19145, 136848, 'Broken Robe of Volatile Power'),
(21499, 136849, 'Broken Vestments of the Shifting Sands'),
(21838, 136850, 'Broken Garb of Royal Ascension'),
(19399, 136851, 'Broken Black Ash Robe'),
(21696, 136852, 'Broken Robes of the Triumvirate'),
(16916, 136853, 'Broken Netherwind Robes'),
(16923, 136854, 'Broken Robes of Transcendence'),
(16931, 136855, 'Broken Nemesis Robes'),
(21671, 136856, 'Broken Robes of the Battleguard'),
(21663, 136857, 'Broken Robes of the Guardian Saint'),
(23069, 136858, 'Broken Necro-Knight''s Garb'),
(23220, 136859, 'Broken Crystal Webbed Robe'),
(16802, 136860, 'Broken Arcanist Belt'),
(16806, 136861, 'Broken Felheart Belt'),
(16817, 136862, 'Broken Girdle of Prophecy'),
(22716, 136863, 'Broken Belt of Untapped Power'),
(18809, 136864, 'Broken Sash of Whispered Secrets'),
(19136, 136865, 'Broken Mana Igniting Cord'),
(21500, 136866, 'Broken Belt of the Inquisition'),
(19400, 136867, 'Broken Firemaw''s Clutch'),
(16818, 136868, 'Broken Netherwind Belt'),
(16925, 136869, 'Broken Belt of Transcendence'),
(16933, 136870, 'Broken Nemesis Belt'),
(19388, 136871, 'Broken Angelista''s Grasp'),
(21582, 136872, 'Broken Grasp of the Old God'),
(22730, 136873, 'Broken Eyestalk Waist Cord'),
(18872, 136874, 'Broken Manastorm Leggings'),
(16796, 136875, 'Broken Arcanist Leggings'),
(16810, 136876, 'Broken Felheart Pants'),
(16814, 136877, 'Broken Pants of Prophecy'),
(19899, 136878, 'Broken Ritualistic Legguards'),
(19895, 136879, 'Broken Bloodtinged Kilt'),
(21461, 136880, 'Broken Leggings of the Black Blizzard'),
(16915, 136881, 'Broken Netherwind Pants'),
(16922, 136882, 'Broken Leggings of Transcendence'),
(16930, 136883, 'Broken Nemesis Leggings'),
(21676, 136884, 'Broken Leggings of the Festering Swarm'),
(19385, 136885, 'Broken Empowered Leggings'),
(23070, 136886, 'Broken Leggings of Polarity'),
(19897, 136887, 'Broken Betrayer''s Boots'),
(16800, 136888, 'Broken Arcanist Boots'),
(16803, 136889, 'Broken Felheart Slippers'),
(16811, 136890, 'Broken Boots of Prophecy'),
(19437, 136891, 'Broken Boots of Pure Thought'),
(19438, 136892, 'Broken Ringo''s Blizzard Boots'),
(21810, 136893, 'Broken Treads of the Wandering Nomad'),
(21489, 136894, 'Broken Quicksand Waders'),
(16912, 136895, 'Broken Netherwind Boots'),
(16919, 136896, 'Broken Boots of Transcendence'),
(16927, 136897, 'Broken Nemesis Boots'),
(21648, 136898, 'Broken Recomposed Boots'),
(19391, 136899, 'Broken Shimmering Geta'),
(21600, 136900, 'Broken Boots of Epiphany'),
(16799, 136901, 'Broken Arcanist Bindings'),
(16804, 136902, 'Broken Felheart Bracers'),
(16819, 136903, 'Broken Vambraces of Prophecy'),
(21496, 136904, 'Broken Bracers of Qiraji Command'),
(21464, 136905, 'Broken Shackles of the Unscarred'),
(19374, 136906, 'Broken Bracers of Arcane Accuracy'),
(16918, 136907, 'Broken Netherwind Bindings'),
(16926, 136908, 'Broken Bindings of Transcendence'),
(16934, 136909, 'Broken Nemesis Bracers'),
(21604, 136910, 'Broken Bracelets of Royal Redemption'),
(21611, 136911, 'Broken Burrower Bracers'),
(23021, 136912, 'Broken Soul Harvester''s Bindings'),
(16801, 136913, 'Broken Arcanist Gloves'),
(16805, 136914, 'Broken Felheart Gloves'),
(16812, 136915, 'Broken Gloves of Prophecy'),
(18808, 136916, 'Broken Gloves of the Hypnotic Flame'),
(19929, 136917, 'Broken Bloodtinged Gloves'),
(21888, 136918, 'Broken Gloves of the Immortal'),
(21462, 136919, 'Broken Gloves of Dark Wisdom'),
(19369, 136920, 'Broken Gloves of Rapid Evolution'),
(19407, 136921, 'Broken Ebony Flame Gloves'),
(16913, 136922, 'Broken Netherwind Gloves'),
(16920, 136923, 'Broken Handguards of Transcendence'),
(16928, 136924, 'Broken Nemesis Gloves'),
(21619, 136925, 'Broken Gloves of the Messiah'),
(21585, 136926, 'Broken Dark Storm Gauntlets');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(136819, 199467, 1, 'Recipe: Arcanist Crown'),
(136820, 199468, 1, 'Recipe: Felheart Horns'),
(136821, 199469, 1, 'Recipe: Circlet of Prophecy'),
(136822, 199470, 1, 'Recipe: Zulian Headdress'),
(136823, 199471, 1, 'Recipe: Dustwind Turban'),
(136824, 199472, 1, 'Recipe: The Hexxer''s Cover'),
(136825, 199473, 1, 'Recipe: Netherwind Crown'),
(136826, 199474, 1, 'Recipe: Halo of Transcendence'),
(136827, 199475, 1, 'Recipe: Nemesis Skullcap'),
(136828, 199476, 1, 'Recipe: Don Rigoberto''s Lost Hat'),
(136829, 199477, 1, 'Recipe: Mish''undare, Circlet of the Mind Flayer'),
(136830, 199478, 1, 'Recipe: Glacial Headdress'),
(136831, 199479, 1, 'Recipe: Preceptor''s Hat'),
(136832, 199480, 1, 'Recipe: Arcanist Mantle'),
(136833, 199481, 1, 'Recipe: Felheart Shoulder Pads'),
(136834, 199482, 1, 'Recipe: Mantle of Prophecy'),
(136835, 199483, 1, 'Recipe: Mantle of the Blackwing Cabal'),
(136836, 199484, 1, 'Recipe: Mantle of Maz''Nadir'),
(136837, 199485, 1, 'Recipe: Ternary Mantle'),
(136838, 199486, 1, 'Recipe: Netherwind Mantle'),
(136839, 199487, 1, 'Recipe: Pauldrons of Transcendence'),
(136840, 199488, 1, 'Recipe: Nemesis Spaulders'),
(136841, 199489, 1, 'Recipe: Mantle of Phrenic Power'),
(136842, 199490, 1, 'Recipe: Glacial Mantle'),
(136843, 199491, 1, 'Recipe: Rime Covered Mantle'),
(136844, 199492, 1, 'Recipe: Flowing Ritual Robes'),
(136845, 199493, 1, 'Recipe: Arcanist Robes'),
(136846, 199494, 1, 'Recipe: Felheart Robes'),
(136847, 199495, 1, 'Recipe: Robes of Prophecy'),
(136848, 199496, 1, 'Recipe: Robe of Volatile Power'),
(136849, 199497, 1, 'Recipe: Vestments of the Shifting Sands'),
(136850, 199498, 1, 'Recipe: Garb of Royal Ascension'),
(136851, 199499, 1, 'Recipe: Black Ash Robe'),
(136852, 199500, 1, 'Recipe: Robes of the Triumvirate'),
(136853, 199501, 1, 'Recipe: Netherwind Robes'),
(136854, 199502, 1, 'Recipe: Robes of Transcendence'),
(136855, 199503, 1, 'Recipe: Nemesis Robes'),
(136856, 199504, 1, 'Recipe: Robes of the Battleguard'),
(136857, 199505, 1, 'Recipe: Robes of the Guardian Saint'),
(136858, 199506, 1, 'Recipe: Necro-Knight''s Garb'),
(136859, 199507, 1, 'Recipe: Crystal Webbed Robe'),
(136860, 199508, 1, 'Recipe: Arcanist Belt'),
(136861, 199509, 1, 'Recipe: Felheart Belt'),
(136862, 199510, 1, 'Recipe: Girdle of Prophecy'),
(136863, 199511, 1, 'Recipe: Belt of Untapped Power'),
(136864, 199512, 1, 'Recipe: Sash of Whispered Secrets'),
(136865, 199513, 1, 'Recipe: Mana Igniting Cord'),
(136866, 199514, 1, 'Recipe: Belt of the Inquisition'),
(136867, 199515, 1, 'Recipe: Firemaw''s Clutch'),
(136868, 199516, 1, 'Recipe: Netherwind Belt'),
(136869, 199517, 1, 'Recipe: Belt of Transcendence'),
(136870, 199518, 1, 'Recipe: Nemesis Belt'),
(136871, 199519, 1, 'Recipe: Angelista''s Grasp'),
(136872, 199520, 1, 'Recipe: Grasp of the Old God'),
(136873, 199521, 1, 'Recipe: Eyestalk Waist Cord'),
(136874, 199522, 1, 'Recipe: Manastorm Leggings'),
(136875, 199523, 1, 'Recipe: Arcanist Leggings'),
(136876, 199524, 1, 'Recipe: Felheart Pants'),
(136877, 199525, 1, 'Recipe: Pants of Prophecy'),
(136878, 199526, 1, 'Recipe: Ritualistic Legguards'),
(136879, 199527, 1, 'Recipe: Bloodtinged Kilt'),
(136880, 199528, 1, 'Recipe: Leggings of the Black Blizzard'),
(136881, 199529, 1, 'Recipe: Netherwind Pants'),
(136882, 199530, 1, 'Recipe: Leggings of Transcendence'),
(136883, 199531, 1, 'Recipe: Nemesis Leggings'),
(136884, 199532, 1, 'Recipe: Leggings of the Festering Swarm'),
(136885, 199533, 1, 'Recipe: Empowered Leggings'),
(136886, 199534, 1, 'Recipe: Leggings of Polarity'),
(136887, 199535, 1, 'Recipe: Betrayer''s Boots'),
(136888, 199536, 1, 'Recipe: Arcanist Boots'),
(136889, 199537, 1, 'Recipe: Felheart Slippers'),
(136890, 199538, 1, 'Recipe: Boots of Prophecy'),
(136891, 199539, 1, 'Recipe: Boots of Pure Thought'),
(136892, 199540, 1, 'Recipe: Ringo''s Blizzard Boots'),
(136893, 199541, 1, 'Recipe: Treads of the Wandering Nomad'),
(136894, 199542, 1, 'Recipe: Quicksand Waders'),
(136895, 199543, 1, 'Recipe: Netherwind Boots'),
(136896, 199544, 1, 'Recipe: Boots of Transcendence'),
(136897, 199545, 1, 'Recipe: Nemesis Boots'),
(136898, 199546, 1, 'Recipe: Recomposed Boots'),
(136899, 199547, 1, 'Recipe: Shimmering Geta'),
(136900, 199548, 1, 'Recipe: Boots of Epiphany'),
(136901, 199549, 1, 'Recipe: Arcanist Bindings'),
(136902, 199550, 1, 'Recipe: Felheart Bracers'),
(136903, 199551, 1, 'Recipe: Vambraces of Prophecy'),
(136904, 199552, 1, 'Recipe: Bracers of Qiraji Command'),
(136905, 199553, 1, 'Recipe: Shackles of the Unscarred'),
(136906, 199554, 1, 'Recipe: Bracers of Arcane Accuracy'),
(136907, 199555, 1, 'Recipe: Netherwind Bindings'),
(136908, 199556, 1, 'Recipe: Bindings of Transcendence'),
(136909, 199557, 1, 'Recipe: Nemesis Bracers'),
(136910, 199558, 1, 'Recipe: Bracelets of Royal Redemption'),
(136911, 199559, 1, 'Recipe: Burrower Bracers'),
(136912, 199560, 1, 'Recipe: The Soul Harvester''s Bindings'),
(136913, 199561, 1, 'Recipe: Arcanist Gloves'),
(136914, 199562, 1, 'Recipe: Felheart Gloves'),
(136915, 199563, 1, 'Recipe: Gloves of Prophecy'),
(136916, 199564, 1, 'Recipe: Gloves of the Hypnotic Flame'),
(136917, 199565, 1, 'Recipe: Bloodtinged Gloves'),
(136918, 199566, 1, 'Recipe: Gloves of the Immortal'),
(136919, 199567, 1, 'Recipe: Gloves of Dark Wisdom'),
(136920, 199568, 1, 'Recipe: Gloves of Rapid Evolution'),
(136921, 199569, 1, 'Recipe: Ebony Flame Gloves'),
(136922, 199570, 1, 'Recipe: Netherwind Gloves'),
(136923, 199571, 1, 'Recipe: Handguards of Transcendence'),
(136924, 199572, 1, 'Recipe: Nemesis Gloves'),
(136925, 199573, 1, 'Recipe: Gloves of the Messiah'),
(136926, 199574, 1, 'Recipe: Dark Storm Gauntlets');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (199467, 199468, 199469, 199470, 199471, 199472, 199473, 199474, 199475, 199476, 199477, 199478, 199479, 199480, 199481, 199482, 199483, 199484, 199485, 199486, 199487, 199488, 199489, 199490, 199491, 199492, 199493, 199494, 199495, 199496, 199497, 199498, 199499, 199500, 199501, 199502, 199503, 199504, 199505, 199506, 199507, 199508, 199509, 199510, 199511, 199512, 199513, 199514, 199515, 199516, 199517, 199518, 199519, 199520, 199521, 199522, 199523, 199524, 199525, 199526, 199527, 199528, 199529, 199530, 199531, 199532, 199533, 199534, 199535, 199536, 199537, 199538, 199539, 199540, 199541, 199542, 199543, 199544, 199545, 199546, 199547, 199548, 199549, 199550, 199551, 199552, 199553, 199554, 199555, 199556, 199557, 199558, 199559, 199560, 199561, 199562, 199563, 199564, 199565, 199566, 199567, 199568, 199569, 199570, 199571, 199572, 199573, 199574);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (199467, 199468, 199469, 199470, 199471, 199472, 199473, 199474, 199475, 199476, 199477, 199478, 199479, 199480, 199481, 199482, 199483, 199484, 199485, 199486, 199487, 199488, 199489, 199490, 199491, 199492, 199493, 199494, 199495, 199496, 199497, 199498, 199499, 199500, 199501, 199502, 199503, 199504, 199505, 199506, 199507, 199508, 199509, 199510, 199511, 199512, 199513, 199514, 199515, 199516, 199517, 199518, 199519, 199520, 199521, 199522, 199523, 199524, 199525, 199526, 199527, 199528, 199529, 199530, 199531, 199532, 199533, 199534, 199535, 199536, 199537, 199538, 199539, 199540, 199541, 199542, 199543, 199544, 199545, 199546, 199547, 199548, 199549, 199550, 199551, 199552, 199553, 199554, 199555, 199556, 199557, 199558, 199559, 199560, 199561, 199562, 199563, 199564, 199565, 199566, 199567, 199568, 199569, 199570, 199571, 199572, 199573, 199574);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199467, 199468, 199469, 199470, 199471, 199472, 199473, 199474, 199475, 199476, 199477, 199478, 199479, 199480, 199481, 199482, 199483, 199484, 199485, 199486, 199487, 199488, 199489, 199490, 199491, 199492, 199493, 199494, 199495, 199496, 199497, 199498, 199499, 199500, 199501, 199502, 199503, 199504, 199505, 199506, 199507, 199508, 199509, 199510, 199511, 199512, 199513, 199514, 199515, 199516, 199517, 199518, 199519, 199520, 199521, 199522, 199523, 199524, 199525, 199526, 199527, 199528, 199529, 199530, 199531, 199532, 199533, 199534, 199535, 199536, 199537, 199538, 199539, 199540, 199541, 199542, 199543, 199544, 199545, 199546, 199547, 199548, 199549, 199550, 199551, 199552, 199553, 199554, 199555, 199556, 199557, 199558, 199559, 199560, 199561, 199562, 199563, 199564, 199565, 199566, 199567, 199568, 199569, 199570, 199571, 199572, 199573, 199574);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199467, 199468, 199469, 199470, 199471, 199472, 199473, 199474, 199475, 199476, 199477, 199478, 199479, 199480, 199481, 199482, 199483, 199484, 199485, 199486, 199487, 199488, 199489, 199490, 199491, 199492, 199493, 199494, 199495, 199496, 199497, 199498, 199499, 199500, 199501, 199502, 199503, 199504, 199505, 199506, 199507, 199508, 199509, 199510, 199511, 199512, 199513, 199514, 199515, 199516, 199517, 199518, 199519, 199520, 199521, 199522, 199523, 199524, 199525, 199526, 199527, 199528, 199529, 199530, 199531, 199532, 199533, 199534, 199535, 199536, 199537, 199538, 199539, 199540, 199541, 199542, 199543, 199544, 199545, 199546, 199547, 199548, 199549, 199550, 199551, 199552, 199553, 199554, 199555, 199556, 199557, 199558, 199559, 199560, 199561, 199562, 199563, 199564, 199565, 199566, 199567, 199568, 199569, 199570, 199571, 199572, 199573, 199574);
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
WHERE `GroupId` = 20 AND `Entry` IN (15510, 15516, 15543, 15727) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

-- Сумма шансов группы больше 100 %: книги Портного падают группой 21.
UPDATE `reference_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (12000) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
