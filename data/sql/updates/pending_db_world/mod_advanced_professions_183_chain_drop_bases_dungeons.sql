-- Основы добычи Кожевника: кольчуга 36+, подземелья
-- Сломанный предмет встаёт в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 16 WHERE `entry` = 7718 AND `stat_type2` = 7 AND `stat_value2` = 15;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 7759 AND `stat_type2` = 6 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value1` = 20 WHERE `entry` = 10328 AND `stat_type1` = 7 AND `stat_value1` = 19;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 10764 AND `stat_type2` = 5 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 10768 AND `stat_type1` = 4 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 16680 AND `stat_type1` = 6 AND `stat_value1` = 11;
UPDATE `item_template` SET `stat_value4` = 3 WHERE `entry` = 9396 AND `stat_type4` = 6 AND `stat_value4` = 5;
UPDATE `item_template` SET `stat_value1` = 1 WHERE `entry` = 9396 AND `stat_type1` = 3 AND `stat_value1` = 5;
UPDATE `item_template` SET `stat_value3` = 6 WHERE `entry` = 10632 AND `stat_type3` = 7 AND `stat_value3` = 4;
UPDATE `item_template` SET `stat_value2` = 8 WHERE `entry` = 10584 AND `stat_type2` = 6 AND `stat_value2` = 7;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 10631 AND `stat_type1` = 4 AND `stat_value1` = 13;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(7719, 132040, 'Broken Raging Berserker''s Helm'),
(17767, 132041, 'Broken Bloomsprout Headpiece'),
(12549, 132042, 'Broken Braincage'),
(10833, 132043, 'Broken Horns of Eranikus'),
(11729, 132044, 'Broken Savage Gladiator Helm'),
(16667, 132045, 'Broken Coif of Elements'),
(16677, 132046, 'Broken Beaststalker''s Cap'),
(13359, 132047, 'Broken Crown of Tyranny'),
(7718, 132048, 'Broken Herod''s Shoulder'),
(9430, 132049, 'Broken Spaulders of a Lost Age'),
(11722, 132050, 'Broken Dregmetal Spaulders'),
(11842, 132051, 'Broken Lead Surveyor''s Mantle'),
(22212, 132052, 'Broken Golem Fitted Pauldrons'),
(16669, 132053, 'Broken Pauldrons of Elements'),
(16679, 132054, 'Broken Beaststalker''s Mantle'),
(18494, 132055, 'Broken Denwatcher''s Shoulders'),
(18742, 132056, 'Broken Stratholme Militia Shoulderguard'),
(14548, 132057, 'Broken Royal Cap Spaulders'),
(18686, 132058, 'Broken Bone Golem Shoulders'),
(12588, 132059, 'Broken Bonespike Shoulder'),
(7759, 132060, 'Broken Archon Chestpiece'),
(10328, 132061, 'Broken Scarlet Chestpiece'),
(10764, 132062, 'Broken Deathchill Armor'),
(9469, 132063, 'Broken Gahz''rilla Scale Armor'),
(11726, 132064, 'Broken Savage Gladiator Chain'),
(11926, 132065, 'Broken Deathdealer Breastplate'),
(11820, 132066, 'Broken Royal Decorated Armor'),
(14536, 132067, 'Broken Bonebrace Hauberk'),
(14611, 132068, 'Broken Bloodmail Hauberk'),
(18530, 132069, 'Broken Ogre Forged Hauberk'),
(16666, 132070, 'Broken Vest of Elements'),
(16674, 132071, 'Broken Beaststalker''s Tunic'),
(10768, 132072, 'Broken Boar Champion''s Belt'),
(22242, 132073, 'Broken Verek''s Leash'),
(11783, 132074, 'Broken Chillsteel Girdle'),
(16673, 132075, 'Broken Cord of Elements'),
(16680, 132076, 'Broken Beaststalker''s Belt'),
(12634, 132077, 'Broken Chiselbrand Girdle'),
(22207, 132078, 'Broken Sash of the Grand Hunt'),
(14614, 132079, 'Broken Bloodmail Belt'),
(18393, 132080, 'Broken Warpwood Binding'),
(18721, 132081, 'Broken Barrage Girdle'),
(22232, 132082, 'Broken Marksman''s Girdle'),
(13950, 132083, 'Broken Detention Strap'),
(18104, 132084, 'Broken Feralsurge Girdle'),
(9396, 132085, 'Broken Legguards of the Vault'),
(10330, 132086, 'Broken Scarlet Leggings'),
(17754, 132087, 'Broken Infernal Trickster Leggings'),
(11749, 132088, 'Broken Searingscale Leggings'),
(11728, 132089, 'Broken Savage Gladiator Leggings'),
(13383, 132090, 'Broken Woollies of the Prancing Minstrel'),
(14612, 132091, 'Broken Bloodmail Legguards'),
(16668, 132092, 'Broken Kilt of Elements'),
(16678, 132093, 'Broken Beaststalker''s Pants'),
(14522, 132094, 'Broken Maelstrom Leggings'),
(18378, 132095, 'Broken Silvermoon Leggings'),
(12964, 132096, 'Broken Tristam Legguards'),
(18524, 132097, 'Broken Leggings of Destruction'),
(11627, 132098, 'Broken Fleetfoot Greaves'),
(22240, 132099, 'Broken Greaves of Withering Despair'),
(10846, 132100, 'Broken Bloodshot Greaves'),
(11731, 132101, 'Broken Savage Gladiator Greaves'),
(13284, 132102, 'Broken Swiftdart Battleboots'),
(13402, 132103, 'Broken Timmy''s Galoshes'),
(16670, 132104, 'Broken Boots of Elements'),
(16675, 132105, 'Broken Beaststalker''s Boots'),
(18318, 132106, 'Broken Merciful Greaves'),
(13260, 132107, 'Broken Wind Dancer Boots'),
(13967, 132108, 'Broken Windreaver Greaves'),
(14616, 132109, 'Broken Bloodmail Boots'),
(18047, 132110, 'Broken Flame Walkers'),
(18379, 132111, 'Broken Odious Greaves'),
(18694, 132112, 'Broken Shadowy Mail Greaves'),
(10632, 132113, 'Broken Slimescale Bracers'),
(17714, 132114, 'Broken Bracers of the Stone Princess'),
(11679, 132115, 'Broken Rubicund Armguards'),
(18296, 132116, 'Broken Marksman Bands'),
(16671, 132117, 'Broken Bindings of Elements'),
(16681, 132118, 'Broken Beaststalker''s Bindings'),
(13179, 132119, 'Broken Brazecore Armguards'),
(13211, 132120, 'Broken Slashclaw Bracers'),
(13969, 132121, 'Broken Loomguard Armbraces'),
(18394, 132122, 'Broken Demon Howl Wristguards'),
(10584, 132123, 'Broken Stormgale Fists'),
(7724, 132124, 'Broken Gauntlets of Divinity'),
(10631, 132125, 'Broken Murkwater Gauntlets'),
(17736, 132126, 'Broken Rockgrip Gauntlets'),
(11730, 132127, 'Broken Savage Gladiator Grips'),
(11814, 132128, 'Broken Molten Fists'),
(13255, 132129, 'Broken Trueaim Gauntlets'),
(16672, 132130, 'Broken Gauntlets of Elements'),
(16676, 132131, 'Broken Beaststalker''s Gloves'),
(13244, 132132, 'Broken Gilded Gauntlets'),
(14615, 132133, 'Broken Bloodmail Gauntlets'),
(13344, 132134, 'Broken Dracorian Gauntlets'),
(18527, 132135, 'Broken Harmonious Gauntlets'),
(22343, 132136, 'Broken Handguards of Savagery'),
(22410, 132137, 'Broken Gauntlets of Deftness'),
(18319, 132138, 'Broken Fervent Helm'),
(12953, 132139, 'Broken Dragoneye Coif'),
(10784, 132140, 'Broken Atal''ai Breastplate'),
(13387, 132141, 'Broken Foresight Girdle'),
(9409, 132142, 'Broken Ironaya''s Bracers'),
(11765, 132143, 'Broken Pyremail Wristguards');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(132040, 197069, 1, 'Recipe: Raging Berserker''s Helm'),
(132041, 197070, 1, 'Recipe: Bloomsprout Headpiece'),
(132042, 197071, 1, 'Recipe: Braincage'),
(132043, 197072, 1, 'Recipe: Horns of Eranikus'),
(132044, 197073, 1, 'Recipe: Savage Gladiator Helm'),
(132045, 197074, 1, 'Recipe: Coif of Elements'),
(132046, 197075, 1, 'Recipe: Beaststalker''s Cap'),
(132047, 197076, 1, 'Recipe: Crown of Tyranny'),
(132048, 197077, 1, 'Recipe: Herod''s Shoulder'),
(132049, 197078, 1, 'Recipe: Spaulders of a Lost Age'),
(132050, 197079, 1, 'Recipe: Dregmetal Spaulders'),
(132051, 197080, 1, 'Recipe: Lead Surveyor''s Mantle'),
(132052, 197081, 1, 'Recipe: Golem Fitted Pauldrons'),
(132053, 197082, 1, 'Recipe: Pauldrons of Elements'),
(132054, 197083, 1, 'Recipe: Beaststalker''s Mantle'),
(132055, 197084, 1, 'Recipe: Denwatcher''s Shoulders'),
(132056, 197085, 1, 'Recipe: Stratholme Militia Shoulderguard'),
(132057, 197086, 1, 'Recipe: Royal Cap Spaulders'),
(132058, 197087, 1, 'Recipe: Bone Golem Shoulders'),
(132059, 197088, 1, 'Recipe: Bonespike Shoulder'),
(132060, 197089, 1, 'Recipe: Archon Chestpiece'),
(132061, 197090, 1, 'Recipe: Scarlet Chestpiece'),
(132062, 197091, 1, 'Recipe: Deathchill Armor'),
(132063, 197092, 1, 'Recipe: Gahz''rilla Scale Armor'),
(132064, 197093, 1, 'Recipe: Savage Gladiator Chain'),
(132065, 197094, 1, 'Recipe: Deathdealer Breastplate'),
(132066, 197095, 1, 'Recipe: Royal Decorated Armor'),
(132067, 197096, 1, 'Recipe: Bonebrace Hauberk'),
(132068, 197097, 1, 'Recipe: Bloodmail Hauberk'),
(132069, 197098, 1, 'Recipe: Ogre Forged Hauberk'),
(132070, 197099, 1, 'Recipe: Vest of Elements'),
(132071, 197100, 1, 'Recipe: Beaststalker''s Tunic'),
(132072, 197101, 1, 'Recipe: Boar Champion''s Belt'),
(132073, 197102, 1, 'Recipe: Verek''s Leash'),
(132074, 197103, 1, 'Recipe: Chillsteel Girdle'),
(132075, 197104, 1, 'Recipe: Cord of Elements'),
(132076, 197105, 1, 'Recipe: Beaststalker''s Belt'),
(132077, 197106, 1, 'Recipe: Chiselbrand Girdle'),
(132078, 197107, 1, 'Recipe: Sash of the Grand Hunt'),
(132079, 197108, 1, 'Recipe: Bloodmail Belt'),
(132080, 197109, 1, 'Recipe: Warpwood Binding'),
(132081, 197110, 1, 'Recipe: Barrage Girdle'),
(132082, 197111, 1, 'Recipe: Marksman''s Girdle'),
(132083, 197112, 1, 'Recipe: Detention Strap'),
(132084, 197113, 1, 'Recipe: Feralsurge Girdle'),
(132085, 197114, 1, 'Recipe: Legguards of the Vault'),
(132086, 197115, 1, 'Recipe: Scarlet Leggings'),
(132087, 197116, 1, 'Recipe: Infernal Trickster Leggings'),
(132088, 197117, 1, 'Recipe: Searingscale Leggings'),
(132089, 197118, 1, 'Recipe: Savage Gladiator Leggings'),
(132090, 197119, 1, 'Recipe: Woollies of the Prancing Minstrel'),
(132091, 197120, 1, 'Recipe: Bloodmail Legguards'),
(132092, 197121, 1, 'Recipe: Kilt of Elements'),
(132093, 197122, 1, 'Recipe: Beaststalker''s Pants'),
(132094, 197123, 1, 'Recipe: Maelstrom Leggings'),
(132095, 197124, 1, 'Recipe: Silvermoon Leggings'),
(132096, 197125, 1, 'Recipe: Tristam Legguards'),
(132097, 197126, 1, 'Recipe: Leggings of Destruction'),
(132098, 197127, 1, 'Recipe: Fleetfoot Greaves'),
(132099, 197128, 1, 'Recipe: Greaves of Withering Despair'),
(132100, 197129, 1, 'Recipe: Bloodshot Greaves'),
(132101, 197130, 1, 'Recipe: Savage Gladiator Greaves'),
(132102, 197131, 1, 'Recipe: Swiftdart Battleboots'),
(132103, 197132, 1, 'Recipe: Timmy''s Galoshes'),
(132104, 197133, 1, 'Recipe: Boots of Elements'),
(132105, 197134, 1, 'Recipe: Beaststalker''s Boots'),
(132106, 197135, 1, 'Recipe: Merciful Greaves'),
(132107, 197136, 1, 'Recipe: Wind Dancer Boots'),
(132108, 197137, 1, 'Recipe: Windreaver Greaves'),
(132109, 197138, 1, 'Recipe: Bloodmail Boots'),
(132110, 197139, 1, 'Recipe: Flame Walkers'),
(132111, 197140, 1, 'Recipe: Odious Greaves'),
(132112, 197141, 1, 'Recipe: Shadowy Mail Greaves'),
(132113, 197142, 1, 'Recipe: Slimescale Bracers'),
(132114, 197143, 1, 'Recipe: Bracers of the Stone Princess'),
(132115, 197144, 1, 'Recipe: Rubicund Armguards'),
(132116, 197145, 1, 'Recipe: Marksman Bands'),
(132117, 197146, 1, 'Recipe: Bindings of Elements'),
(132118, 197147, 1, 'Recipe: Beaststalker''s Bindings'),
(132119, 197148, 1, 'Recipe: Brazecore Armguards'),
(132120, 197149, 1, 'Recipe: Slashclaw Bracers'),
(132121, 197150, 1, 'Recipe: Loomguard Armbraces'),
(132122, 197151, 1, 'Recipe: Demon Howl Wristguards'),
(132123, 197152, 1, 'Recipe: Stormgale Fists'),
(132124, 197153, 1, 'Recipe: Gauntlets of Divinity'),
(132125, 197154, 1, 'Recipe: Murkwater Gauntlets'),
(132126, 197155, 1, 'Recipe: Rockgrip Gauntlets'),
(132127, 197156, 1, 'Recipe: Savage Gladiator Grips'),
(132128, 197157, 1, 'Recipe: Molten Fists'),
(132129, 197158, 1, 'Recipe: Trueaim Gauntlets'),
(132130, 197159, 1, 'Recipe: Gauntlets of Elements'),
(132131, 197160, 1, 'Recipe: Beaststalker''s Gloves'),
(132132, 197161, 1, 'Recipe: Gilded Gauntlets'),
(132133, 197162, 1, 'Recipe: Bloodmail Gauntlets'),
(132134, 197163, 1, 'Recipe: Dracorian Gauntlets'),
(132135, 197164, 1, 'Recipe: Harmonious Gauntlets'),
(132136, 197165, 1, 'Recipe: Handguards of Savagery'),
(132137, 197166, 1, 'Recipe: Gauntlets of Deftness'),
(132138, 197167, 3, 'Recipe: Fervent Helm of Frost Resistance'),
(132138, 197168, 3, 'Recipe: Fervent Helm of Fire Resistance'),
(132138, 197169, 3, 'Recipe: Fervent Helm of Shadow Resistance'),
(132139, 197170, 3, 'Recipe: Dragoneye Coif of Frost Resistance'),
(132139, 197171, 3, 'Recipe: Dragoneye Coif of Fire Resistance'),
(132139, 197172, 3, 'Recipe: Dragoneye Coif of Shadow Resistance'),
(132140, 197173, 3, 'Recipe: Atal''ai Breastplate of the Falcon'),
(132140, 197174, 3, 'Recipe: Atal''ai Breastplate of the Gorilla'),
(132140, 197175, 3, 'Recipe: Atal''ai Breastplate of the Whale'),
(132141, 197176, 3, 'Recipe: Foresight Girdle of the Monkey'),
(132141, 197177, 3, 'Recipe: Foresight Girdle of the Tiger'),
(132141, 197178, 3, 'Recipe: Foresight Girdle of the Bear'),
(132142, 197179, 3, 'Recipe: Ironaya''s Bracers of the Owl'),
(132142, 197180, 3, 'Recipe: Ironaya''s Bracers of the Eagle'),
(132142, 197181, 3, 'Recipe: Ironaya''s Bracers of the Whale'),
(132143, 197182, 3, 'Recipe: Pyremail Wristguards of the Falcon'),
(132143, 197183, 3, 'Recipe: Pyremail Wristguards of the Wolf'),
(132143, 197184, 3, 'Recipe: Pyremail Wristguards of the Owl');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (197069, 197070, 197071, 197072, 197073, 197074, 197075, 197076, 197077, 197078, 197079, 197080, 197081, 197082, 197083, 197084, 197085, 197086, 197087, 197088, 197089, 197090, 197091, 197092, 197093, 197094, 197095, 197096, 197097, 197098, 197099, 197100, 197101, 197102, 197103, 197104, 197105, 197106, 197107, 197108, 197109, 197110, 197111, 197112, 197113, 197114, 197115, 197116, 197117, 197118, 197119, 197120, 197121, 197122, 197123, 197124, 197125, 197126, 197127, 197128, 197129, 197130, 197131, 197132, 197133, 197134, 197135, 197136, 197137, 197138, 197139, 197140, 197141, 197142, 197143, 197144, 197145, 197146, 197147, 197148, 197149, 197150, 197151, 197152, 197153, 197154, 197155, 197156, 197157, 197158, 197159, 197160, 197161, 197162, 197163, 197164, 197165, 197166, 197167, 197168, 197169, 197170, 197171, 197172, 197173, 197174, 197175, 197176, 197177, 197178, 197179, 197180, 197181, 197182, 197183, 197184);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (197069, 197070, 197071, 197072, 197073, 197074, 197075, 197076, 197077, 197078, 197079, 197080, 197081, 197082, 197083, 197084, 197085, 197086, 197087, 197088, 197089, 197090, 197091, 197092, 197093, 197094, 197095, 197096, 197097, 197098, 197099, 197100, 197101, 197102, 197103, 197104, 197105, 197106, 197107, 197108, 197109, 197110, 197111, 197112, 197113, 197114, 197115, 197116, 197117, 197118, 197119, 197120, 197121, 197122, 197123, 197124, 197125, 197126, 197127, 197128, 197129, 197130, 197131, 197132, 197133, 197134, 197135, 197136, 197137, 197138, 197139, 197140, 197141, 197142, 197143, 197144, 197145, 197146, 197147, 197148, 197149, 197150, 197151, 197152, 197153, 197154, 197155, 197156, 197157, 197158, 197159, 197160, 197161, 197162, 197163, 197164, 197165, 197166, 197167, 197168, 197169, 197170, 197171, 197172, 197173, 197174, 197175, 197176, 197177, 197178, 197179, 197180, 197181, 197182, 197183, 197184);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (197069, 197070, 197071, 197072, 197073, 197074, 197075, 197076, 197077, 197078, 197079, 197080, 197081, 197082, 197083, 197084, 197085, 197086, 197087, 197088, 197089, 197090, 197091, 197092, 197093, 197094, 197095, 197096, 197097, 197098, 197099, 197100, 197101, 197102, 197103, 197104, 197105, 197106, 197107, 197108, 197109, 197110, 197111, 197112, 197113, 197114, 197115, 197116, 197117, 197118, 197119, 197120, 197121, 197122, 197123, 197124, 197125, 197126, 197127, 197128, 197129, 197130, 197131, 197132, 197133, 197134, 197135, 197136, 197137, 197138, 197139, 197140, 197141, 197142, 197143, 197144, 197145, 197146, 197147, 197148, 197149, 197150, 197151, 197152, 197153, 197154, 197155, 197156, 197157, 197158, 197159, 197160, 197161, 197162, 197163, 197164, 197165, 197166, 197167, 197168, 197169, 197170, 197171, 197172, 197173, 197174, 197175, 197176, 197177, 197178, 197179, 197180, 197181, 197182, 197183, 197184);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (197069, 197070, 197071, 197072, 197073, 197074, 197075, 197076, 197077, 197078, 197079, 197080, 197081, 197082, 197083, 197084, 197085, 197086, 197087, 197088, 197089, 197090, 197091, 197092, 197093, 197094, 197095, 197096, 197097, 197098, 197099, 197100, 197101, 197102, 197103, 197104, 197105, 197106, 197107, 197108, 197109, 197110, 197111, 197112, 197113, 197114, 197115, 197116, 197117, 197118, 197119, 197120, 197121, 197122, 197123, 197124, 197125, 197126, 197127, 197128, 197129, 197130, 197131, 197132, 197133, 197134, 197135, 197136, 197137, 197138, 197139, 197140, 197141, 197142, 197143, 197144, 197145, 197146, 197147, 197148, 197149, 197150, 197151, 197152, 197153, 197154, 197155, 197156, 197157, 197158, 197159, 197160, 197161, 197162, 197163, 197164, 197165, 197166, 197167, 197168, 197169, 197170, 197171, 197172, 197173, 197174, 197175, 197176, 197177, 197178, 197179, 197180, 197181, 197182, 197183, 197184);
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
WHERE `GroupId` = 20 AND `Entry` IN (10506, 9596) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
