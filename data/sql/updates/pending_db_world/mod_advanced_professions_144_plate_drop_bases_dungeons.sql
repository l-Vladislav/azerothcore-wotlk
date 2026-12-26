-- Основы добычи лат Бронника 36+ (подземелья)
-- Сломанный предмет встаёт в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 9394 AND `stat_type1` = 3 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value3` = 10 WHERE `entry` = 10775 AND `stat_type3` = 3 AND `stat_value3` = 8;
UPDATE `item_template` SET `stat_value4` = 12 WHERE `entry` = 13384 AND `stat_type4` = 5 AND `stat_value4` = 10;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 13502 AND `stat_type1` = 4 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value3` = 12 WHERE `entry` = 18692 AND `stat_type3` = 5 AND `stat_value3` = 11;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 9432 AND `stat_type2` = 4 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value3` = 6 WHERE `entry` = 9432 AND `stat_type3` = 6 AND `stat_value3` = 5;
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(9394, 182633, 'Broken Horned Viking Helmet'),
(10763, 182634, 'Broken Icemetal Barbute'),
(17734, 182635, 'Broken Helm of the Mountain'),
(22223, 182636, 'Broken Foreman''s Head Protector'),
(11746, 182637, 'Broken Golem Skull Helm'),
(18313, 182638, 'Broken Helm of Awareness'),
(16727, 182639, 'Broken Lightforge Helm'),
(16731, 182640, 'Broken Helm of Valor'),
(18718, 182641, 'Broken Grand Crusader''s Helm'),
(22411, 182642, 'Broken Helm of the Executioner'),
(9476, 182643, 'Broken Big Bad Pauldrons'),
(11632, 182644, 'Broken Earthslag Shoulders'),
(13405, 182645, 'Broken Wailing Nightbane Pauldrons'),
(12557, 182646, 'Broken Ebonsteel Spaulders'),
(13166, 182647, 'Broken Slamshot Shoulders'),
(16729, 182648, 'Broken Lightforge Spaulders'),
(16733, 182649, 'Broken Spaulders of Valor'),
(18493, 182650, 'Broken Bulky Iron Spaulders'),
(13955, 182651, 'Broken Stoneform Shoulders'),
(18384, 182652, 'Broken Bile-etched Spaulders'),
(10775, 182653, 'Broken Carapace of Tuten''kash'),
(10845, 182654, 'Broken Warrior''s Embrace'),
(11633, 182655, 'Broken Spiderfang Carapace'),
(11678, 182656, 'Broken Carapace of Anub''shiah'),
(13394, 182657, 'Broken Skul''s Cold Embrace'),
(18312, 182658, 'Broken Energized Chestplate'),
(13168, 182659, 'Broken Plate of the Shaman King'),
(14624, 182660, 'Broken Deathbone Chestplate'),
(18503, 182661, 'Broken Kromcrush''s Chestplate'),
(16726, 182662, 'Broken Lightforge Breastplate'),
(16730, 182663, 'Broken Breastplate of Valor'),
(10798, 182664, 'Broken Atal''alarion''s Tusk Ring'),
(11703, 182665, 'Broken Stonewall Girdle'),
(13384, 182666, 'Broken Rainbow Girdle'),
(16723, 182667, 'Broken Lightforge Belt'),
(16736, 182668, 'Broken Belt of Valor'),
(18702, 182669, 'Broken Belt of the Ordained'),
(14620, 182670, 'Broken Deathbone Girdle'),
(13142, 182671, 'Broken Brigam Girdle'),
(13502, 182672, 'Broken Handcrafted Mastersmith Girdle'),
(10633, 182673, 'Broken Silvershell Leggings'),
(17711, 182674, 'Broken Elemental Rockridge Leggings'),
(11927, 182675, 'Broken Legplates of the Eternal Guardian'),
(11802, 182676, 'Broken Lavacrest Leggings'),
(13498, 182677, 'Broken Handcrafted Mastersmith Leggings'),
(14623, 182678, 'Broken Deathbone Legguards'),
(16728, 182679, 'Broken Lightforge Legplates'),
(16732, 182680, 'Broken Legplates of Valor'),
(18739, 182681, 'Broken Chitinous Plate Legguards'),
(18380, 182682, 'Broken Eldritch Reinforced Legplates'),
(18690, 182683, 'Broken Wraithplate Leggings'),
(12935, 182684, 'Broken Warmaster Legguards'),
(22328, 182685, 'Broken Legplates of Vigilance'),
(12555, 182686, 'Broken Battlechaser''s Greaves'),
(22270, 182687, 'Broken Entrenching Boots'),
(11787, 182688, 'Broken Shalehusk Boots'),
(16725, 182689, 'Broken Lightforge Boots'),
(16734, 182690, 'Broken Boots of Valor'),
(18692, 182691, 'Broken Death Knight Sabatons'),
(13259, 182692, 'Broken Ribsteel Footguards'),
(13381, 182693, 'Broken Master Cannoneer Boots'),
(14621, 182694, 'Broken Deathbone Sabatons'),
(14537, 182695, 'Broken Corpselight Greaves'),
(18521, 182696, 'Broken Grimy Metal Boots'),
(9432, 182697, 'Broken Skullplate Bracers'),
(17746, 182698, 'Broken Noxxion''s Shackles'),
(12550, 182699, 'Broken Runed Golem Shackles'),
(16722, 182700, 'Broken Lightforge Bracers'),
(16735, 182701, 'Broken Bracers of Valor'),
(22205, 182702, 'Broken Black Steel Bindings'),
(13400, 182703, 'Broken Vambraces of the Sadist'),
(18741, 182704, 'Broken Morlune''s Bracer'),
(13951, 182705, 'Broken Vigorsteel Vambraces'),
(18754, 182706, 'Broken Fel Hardened Bracers'),
(12936, 182707, 'Broken Battleborn Armbraces'),
(18533, 182708, 'Broken Gordok Bracers of Power'),
(11745, 182709, 'Broken Fists of Phalanx'),
(16724, 182710, 'Broken Lightforge Gauntlets'),
(16737, 182711, 'Broken Gauntlets of Valor'),
(18326, 182712, 'Broken Razor Gauntlets'),
(12637, 182713, 'Broken Backusarian Gauntlets'),
(13162, 182714, 'Broken Reiver Claws'),
(14622, 182715, 'Broken Deathbone Gauntlets'),
(18383, 182716, 'Broken Force Imbued Gauntlets'),
(14525, 182717, 'Broken Boneclenched Gauntlets'),
(18722, 182718, 'Broken Death Grips'),
(9410, 182719, 'Broken Cragfists'),
(9640, 182720, 'Broken Vice Grips'),
(11767, 182721, 'Broken Emberplate Armguards'),
(12952, 182722, 'Broken Gyth''s Skull'),
(18529, 182723, 'Broken Elemental Plate Girdle');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(182633, 193935, 1, 'Recipe: Horned Viking Helmet'),
(182634, 193936, 1, 'Recipe: Icemetal Barbute'),
(182635, 193937, 1, 'Recipe: Helm of the Mountain'),
(182636, 193938, 1, 'Recipe: Foreman''s Head Protector'),
(182637, 193939, 1, 'Recipe: Golem Skull Helm'),
(182638, 193940, 1, 'Recipe: Helm of Awareness'),
(182639, 193941, 1, 'Recipe: Lightforge Helm'),
(182640, 193942, 1, 'Recipe: Helm of Valor'),
(182641, 193943, 1, 'Recipe: Grand Crusader''s Helm'),
(182642, 193944, 1, 'Recipe: Helm of the Executioner'),
(182643, 193945, 1, 'Recipe: Big Bad Pauldrons'),
(182644, 193946, 1, 'Recipe: Earthslag Shoulders'),
(182645, 193947, 1, 'Recipe: Wailing Nightbane Pauldrons'),
(182646, 193948, 1, 'Recipe: Ebonsteel Spaulders'),
(182647, 193949, 1, 'Recipe: Slamshot Shoulders'),
(182648, 193950, 1, 'Recipe: Lightforge Spaulders'),
(182649, 193951, 1, 'Recipe: Spaulders of Valor'),
(182650, 193952, 1, 'Recipe: Bulky Iron Spaulders'),
(182651, 193953, 1, 'Recipe: Stoneform Shoulders'),
(182652, 193954, 1, 'Recipe: Bile-etched Spaulders'),
(182653, 193955, 1, 'Recipe: Carapace of Tuten''kash'),
(182654, 193956, 1, 'Recipe: Warrior''s Embrace'),
(182655, 193957, 1, 'Recipe: Spiderfang Carapace'),
(182656, 193958, 1, 'Recipe: Carapace of Anub''shiah'),
(182657, 193959, 1, 'Recipe: Skul''s Cold Embrace'),
(182658, 193960, 1, 'Recipe: Energized Chestplate'),
(182659, 193961, 1, 'Recipe: Plate of the Shaman King'),
(182660, 193962, 1, 'Recipe: Deathbone Chestplate'),
(182661, 193963, 1, 'Recipe: Kromcrush''s Chestplate'),
(182662, 193964, 1, 'Recipe: Lightforge Breastplate'),
(182663, 193965, 1, 'Recipe: Breastplate of Valor'),
(182664, 193966, 1, 'Recipe: Atal''alarion''s Tusk Ring'),
(182665, 193967, 1, 'Recipe: Stonewall Girdle'),
(182666, 193968, 1, 'Recipe: Rainbow Girdle'),
(182667, 193969, 1, 'Recipe: Lightforge Belt'),
(182668, 193970, 1, 'Recipe: Belt of Valor'),
(182669, 193971, 1, 'Recipe: Belt of the Ordained'),
(182670, 193972, 1, 'Recipe: Deathbone Girdle'),
(182671, 193973, 1, 'Recipe: Brigam Girdle'),
(182672, 193974, 1, 'Recipe: Handcrafted Mastersmith Girdle'),
(182673, 193975, 1, 'Recipe: Silvershell Leggings'),
(182674, 193976, 1, 'Recipe: Elemental Rockridge Leggings'),
(182675, 193977, 1, 'Recipe: Legplates of the Eternal Guardian'),
(182676, 193978, 1, 'Recipe: Lavacrest Leggings'),
(182677, 193979, 1, 'Recipe: Handcrafted Mastersmith Leggings'),
(182678, 193980, 1, 'Recipe: Deathbone Legguards'),
(182679, 193981, 1, 'Recipe: Lightforge Legplates'),
(182680, 193982, 1, 'Recipe: Legplates of Valor'),
(182681, 193983, 1, 'Recipe: Chitinous Plate Legguards'),
(182682, 193984, 1, 'Recipe: Eldritch Reinforced Legplates'),
(182683, 193985, 1, 'Recipe: Wraithplate Leggings'),
(182684, 193986, 1, 'Recipe: Warmaster Legguards'),
(182685, 193987, 1, 'Recipe: Legplates of Vigilance'),
(182686, 193988, 1, 'Recipe: Battlechaser''s Greaves'),
(182687, 193989, 1, 'Recipe: Entrenching Boots'),
(182688, 193990, 1, 'Recipe: Shalehusk Boots'),
(182689, 193991, 1, 'Recipe: Lightforge Boots'),
(182690, 193992, 1, 'Recipe: Boots of Valor'),
(182691, 193993, 1, 'Recipe: Death Knight Sabatons'),
(182692, 193994, 1, 'Recipe: Ribsteel Footguards'),
(182693, 193995, 1, 'Recipe: Master Cannoneer Boots'),
(182694, 193996, 1, 'Recipe: Deathbone Sabatons'),
(182695, 193997, 1, 'Recipe: Corpselight Greaves'),
(182696, 193998, 1, 'Recipe: Grimy Metal Boots'),
(182697, 193999, 1, 'Recipe: Skullplate Bracers'),
(182698, 194000, 1, 'Recipe: Noxxion''s Shackles'),
(182699, 194001, 1, 'Recipe: Runed Golem Shackles'),
(182700, 194002, 1, 'Recipe: Lightforge Bracers'),
(182701, 194003, 1, 'Recipe: Bracers of Valor'),
(182702, 194004, 1, 'Recipe: Black Steel Bindings'),
(182703, 194005, 1, 'Recipe: Vambraces of the Sadist'),
(182704, 194006, 1, 'Recipe: Morlune''s Bracer'),
(182705, 194007, 1, 'Recipe: Vigorsteel Vambraces'),
(182706, 194008, 1, 'Recipe: Fel Hardened Bracers'),
(182707, 194009, 1, 'Recipe: Battleborn Armbraces'),
(182708, 194010, 1, 'Recipe: Gordok Bracers of Power'),
(182709, 194011, 1, 'Recipe: Fists of Phalanx'),
(182710, 194012, 1, 'Recipe: Lightforge Gauntlets'),
(182711, 194013, 1, 'Recipe: Gauntlets of Valor'),
(182712, 194014, 1, 'Recipe: Razor Gauntlets'),
(182713, 194015, 1, 'Recipe: Backusarian Gauntlets'),
(182714, 194016, 1, 'Recipe: Reiver Claws'),
(182715, 194017, 1, 'Recipe: Deathbone Gauntlets'),
(182716, 194018, 1, 'Recipe: Force Imbued Gauntlets'),
(182717, 194019, 1, 'Recipe: Boneclenched Gauntlets'),
(182718, 194020, 1, 'Recipe: Death Grips'),
(182719, 194021, 3, 'Recipe: Cragfists of the Gorilla'),
(182719, 194022, 3, 'Recipe: Cragfists of the Monkey'),
(182719, 194023, 3, 'Recipe: Cragfists of Strength'),
(182720, 194024, 3, 'Recipe: Vice Grips of Strength'),
(182720, 194025, 3, 'Recipe: Vice Grips of the Gorilla'),
(182720, 194026, 3, 'Recipe: Vice Grips of the Tiger'),
(182721, 194027, 3, 'Recipe: Emberplate Armguards of the Bear'),
(182721, 194028, 3, 'Recipe: Emberplate Armguards of the Monkey'),
(182721, 194029, 3, 'Recipe: Emberplate Armguards of the Eagle'),
(182722, 194030, 3, 'Recipe: Gyth''s Skull of Fire Resistance'),
(182722, 194031, 3, 'Recipe: Gyth''s Skull of Frost Resistance'),
(182722, 194032, 3, 'Recipe: Gyth''s Skull of Shadow Resistance'),
(182723, 194033, 3, 'Recipe: Elemental Plate Girdle of Fire Resistance'),
(182723, 194034, 3, 'Recipe: Elemental Plate Girdle of Frost Resistance'),
(182723, 194035, 3, 'Recipe: Elemental Plate Girdle of Shadow Resistance');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` = 20 AND `Item` IN (193935, 193936, 193937, 193938, 193939, 193940, 193941, 193942, 193943, 193944, 193945, 193946, 193947, 193948, 193949, 193950, 193951, 193952, 193953, 193954, 193955, 193956, 193957, 193958, 193959, 193960, 193961, 193962, 193963, 193964, 193965, 193966, 193967, 193968, 193969, 193970, 193971, 193972, 193973, 193974, 193975, 193976, 193977, 193978, 193979, 193980, 193981, 193982, 193983, 193984, 193985, 193986, 193987, 193988, 193989, 193990, 193991, 193992, 193993, 193994, 193995, 193996, 193997, 193998, 193999, 194000, 194001, 194002, 194003, 194004, 194005, 194006, 194007, 194008, 194009, 194010, 194011, 194012, 194013, 194014, 194015, 194016, 194017, 194018, 194019, 194020, 194021, 194022, 194023, 194024, 194025, 194026, 194027, 194028, 194029, 194030, 194031, 194032, 194033, 194034, 194035);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (193935, 193936, 193937, 193938, 193939, 193940, 193941, 193942, 193943, 193944, 193945, 193946, 193947, 193948, 193949, 193950, 193951, 193952, 193953, 193954, 193955, 193956, 193957, 193958, 193959, 193960, 193961, 193962, 193963, 193964, 193965, 193966, 193967, 193968, 193969, 193970, 193971, 193972, 193973, 193974, 193975, 193976, 193977, 193978, 193979, 193980, 193981, 193982, 193983, 193984, 193985, 193986, 193987, 193988, 193989, 193990, 193991, 193992, 193993, 193994, 193995, 193996, 193997, 193998, 193999, 194000, 194001, 194002, 194003, 194004, 194005, 194006, 194007, 194008, 194009, 194010, 194011, 194012, 194013, 194014, 194015, 194016, 194017, 194018, 194019, 194020, 194021, 194022, 194023, 194024, 194025, 194026, 194027, 194028, 194029, 194030, 194031, 194032, 194033, 194034, 194035);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (193935, 193936, 193937, 193938, 193939, 193940, 193941, 193942, 193943, 193944, 193945, 193946, 193947, 193948, 193949, 193950, 193951, 193952, 193953, 193954, 193955, 193956, 193957, 193958, 193959, 193960, 193961, 193962, 193963, 193964, 193965, 193966, 193967, 193968, 193969, 193970, 193971, 193972, 193973, 193974, 193975, 193976, 193977, 193978, 193979, 193980, 193981, 193982, 193983, 193984, 193985, 193986, 193987, 193988, 193989, 193990, 193991, 193992, 193993, 193994, 193995, 193996, 193997, 193998, 193999, 194000, 194001, 194002, 194003, 194004, 194005, 194006, 194007, 194008, 194009, 194010, 194011, 194012, 194013, 194014, 194015, 194016, 194017, 194018, 194019, 194020, 194021, 194022, 194023, 194024, 194025, 194026, 194027, 194028, 194029, 194030, 194031, 194032, 194033, 194034, 194035);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (193935, 193936, 193937, 193938, 193939, 193940, 193941, 193942, 193943, 193944, 193945, 193946, 193947, 193948, 193949, 193950, 193951, 193952, 193953, 193954, 193955, 193956, 193957, 193958, 193959, 193960, 193961, 193962, 193963, 193964, 193965, 193966, 193967, 193968, 193969, 193970, 193971, 193972, 193973, 193974, 193975, 193976, 193977, 193978, 193979, 193980, 193981, 193982, 193983, 193984, 193985, 193986, 193987, 193988, 193989, 193990, 193991, 193992, 193993, 193994, 193995, 193996, 193997, 193998, 193999, 194000, 194001, 194002, 194003, 194004, 194005, 194006, 194007, 194008, 194009, 194010, 194011, 194012, 194013, 194014, 194015, 194016, 194017, 194018, 194019, 194020, 194021, 194022, 194023, 194024, 194025, 194026, 194027, 194028, 194029, 194030, 194031, 194032, 194033, 194034, 194035);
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
