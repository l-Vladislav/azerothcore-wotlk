-- Основы добычи Наложения чар: посохи, жезлы, сферы
-- Сломанный предмет встает в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 9 WHERE `entry` = 1155 AND `stat_type2` = 6 AND `stat_value2` = 10;
UPDATE `item_template` SET `stat_value2` = 12 WHERE `entry` = 6689 AND `stat_type2` = 6 AND `stat_value2` = 15;
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 7713 AND `stat_type1` = 5 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value3` = 6 WHERE `entry` = 7713 AND `stat_type3` = 7 AND `stat_value3` = 7;
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 12471 AND `stat_type1` = 6 AND `stat_value1` = 13;
UPDATE `item_template` SET `stat_value3` = 3 WHERE `entry` = 12471 AND `stat_type3` = 7 AND `stat_value3` = 5;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 19927 AND `stat_type1` = 5 AND `stat_value1` = 11;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(5201, 150059, 'Broken Emberstone Staff'),
(6631, 150060, 'Broken Living Root'),
(6318, 150061, 'Broken Odo''s Ley Staff'),
(2549, 150062, 'Broken Staff of the Shade'),
(1155, 150063, 'Broken Rod of the Sleepwalker'),
(6689, 150064, 'Broken Wind Spirit Staff'),
(9452, 150065, 'Broken Hydrocane'),
(7710, 150066, 'Broken Loksey''s Training Stick'),
(7757, 150067, 'Broken Windweaver Staff'),
(7713, 150068, 'Broken Illusionary Rod'),
(9408, 150069, 'Broken Ironshod Bludgeon'),
(9482, 150070, 'Broken Witch Doctor''s Cane'),
(18082, 150071, 'Broken Zum''rah''s Vexing Cane'),
(9477, 150072, 'Broken Chief''s Enforcer'),
(11750, 150073, 'Broken Kindling Stave'),
(10844, 150074, 'Broken Spire of Hakkar'),
(18311, 150075, 'Broken Quel''dorei Channeling Rod'),
(11932, 150076, 'Broken Guiding Stave of Wisdom'),
(13372, 150077, 'Broken Slavedriver''s Cane'),
(23124, 150078, 'Broken Staff of Balzaphon'),
(13161, 150079, 'Broken Trindlehaven Staff'),
(22406, 150080, 'Broken Redemption'),
(13937, 150081, 'Broken Headmaster''s Charge'),
(22394, 150082, 'Broken Staff of Metanoia'),
(18534, 150083, 'Broken Rod of the Ogre Magi'),
(22335, 150084, 'Broken Lord Valthalak''s Staff of Command'),
(5243, 150085, 'Broken Firebelcher'),
(5198, 150086, 'Broken Cookie''s Stirring Rod'),
(7708, 150087, 'Broken Necrotic Wand'),
(10572, 150088, 'Broken Freezing Shard'),
(10766, 150089, 'Broken Plaguerot Sprig'),
(23177, 150090, 'Broken Lady Falther''ess'' Finger'),
(9483, 150091, 'Broken Flaming Incinerator'),
(17745, 150092, 'Broken Noxious Shooter'),
(11748, 150093, 'Broken Pyric Caduceus'),
(10836, 150094, 'Broken Rod of Corrosion'),
(12605, 150095, 'Broken Serpentine Skuller'),
(13396, 150096, 'Broken Skul''s Ghastly Touch'),
(22254, 150097, 'Broken Wand of Eternal Light'),
(18338, 150098, 'Broken Wand of Arcane Potency'),
(13534, 150099, 'Broken Banshee Finger'),
(18483, 150100, 'Broken Mana Channeling Wand'),
(13938, 150101, 'Broken Bonecreeper Stylus'),
(18761, 150102, 'Broken Oblivion''s Touch'),
(22408, 150103, 'Broken Ritssyn''s Wand of Bad Mojo'),
(1992, 150104, 'Broken Swampchill Fetish'),
(7685, 150105, 'Broken Orb of the Forgotten Seer'),
(10770, 150106, 'Broken Mordresh''s Lifeless Skull'),
(12471, 150107, 'Broken Desertwalker Cane'),
(11625, 150108, 'Broken Enthralled Sphere'),
(17737, 150109, 'Broken Cloud Stone'),
(11935, 150110, 'Broken Magmus Stone'),
(13261, 150111, 'Broken Globe of D''sak'),
(11928, 150112, 'Broken Thaurissan''s Royal Scepter'),
(13385, 150113, 'Broken Tome of Knowledge'),
(22319, 150114, 'Broken Tome of Divine Right'),
(13524, 150115, 'Broken Skull of Burning Shadows'),
(18695, 150116, 'Broken Spellbound Tome'),
(23156, 150117, 'Broken Blackwood''s Thigh'),
(13353, 150118, 'Broken Book of the Dead'),
(18523, 150119, 'Broken Brightly Glowing Stone'),
(22253, 150120, 'Broken Tome of the Lost'),
(22329, 150121, 'Broken Scepter of Interminable Focus'),
(19909, 150122, 'Broken Will of Arlokk'),
(19944, 150123, 'Broken Nat Pagle''s Fish Terminator'),
(20258, 150124, 'Broken Zulian Ceremonial Staff'),
(19884, 150125, 'Broken Jin''do''s Judgement'),
(18842, 150126, 'Broken Staff of Dominance'),
(21452, 150127, 'Broken Staff of the Ruins'),
(19355, 150128, 'Broken Shadow Wing Focus Staff'),
(21128, 150129, 'Broken Staff of the Qiraji Prophets'),
(19356, 150130, 'Broken Staff of the Shadow Flame'),
(22800, 150131, 'Broken Brimstone Staff'),
(22801, 150132, 'Broken Spire of Twilight'),
(22799, 150133, 'Broken Soulseeker'),
(17077, 150134, 'Broken Crimson Shocker'),
(19927, 150135, 'Broken Mar''li''s Touch'),
(19861, 150136, 'Broken Touch of Chaos'),
(19967, 150137, 'Broken Thoughtblighter'),
(21801, 150138, 'Broken Antenna of Invigoration'),
(19435, 150139, 'Broken Essence Gatherer'),
(19367, 150140, 'Broken Dragon''s Touch'),
(21603, 150141, 'Broken Wand of Qiraji Nobility'),
(22820, 150142, 'Broken Wand of Fates'),
(23009, 150143, 'Broken Wand of the Whispering Dead'),
(22821, 150144, 'Broken Doomfinger'),
(19891, 150145, 'Broken Jin''do''s Bag of Whammies'),
(19922, 150146, 'Broken Arlokk''s Hoodoo Stick'),
(21471, 150147, 'Broken Talon of Furious Concentration'),
(19142, 150148, 'Broken Fire Runed Grimoire'),
(17067, 150149, 'Broken Ancient Cornerstone Grimoire'),
(21666, 150150, 'Broken Sartura''s Might'),
(21597, 150151, 'Broken Royal Scepter of Vek''lor'),
(22937, 150152, 'Broken Gem of Nerubis'),
(22994, 150153, 'Broken Digested Hand of Power'),
(23029, 150154, 'Broken Noth''s Frigid Heart'),
(23048, 150155, 'Broken Sapphiron''s Right Eye'),
(23049, 150156, 'Broken Sapphiron''s Left Eye');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(150059, 210297, 1, 'Recipe: Emberstone Staff'),
(150060, 210298, 1, 'Recipe: Living Root'),
(150061, 210299, 1, 'Recipe: Odo''s Ley Staff'),
(150062, 210300, 1, 'Recipe: Staff of the Shade'),
(150063, 210301, 1, 'Recipe: Rod of the Sleepwalker'),
(150064, 210302, 1, 'Recipe: Wind Spirit Staff'),
(150065, 210303, 1, 'Recipe: Hydrocane'),
(150066, 210304, 1, 'Recipe: Loksey''s Training Stick'),
(150067, 210305, 1, 'Recipe: Windweaver Staff'),
(150068, 210306, 1, 'Recipe: Illusionary Rod'),
(150069, 210307, 1, 'Recipe: Ironshod Bludgeon'),
(150070, 210308, 1, 'Recipe: Witch Doctor''s Cane'),
(150071, 210309, 1, 'Recipe: Zum''rah''s Vexing Cane'),
(150072, 210310, 1, 'Recipe: The Chief''s Enforcer'),
(150073, 210311, 1, 'Recipe: Kindling Stave'),
(150074, 210312, 1, 'Recipe: Spire of Hakkar'),
(150075, 210313, 1, 'Recipe: Quel''dorei Channeling Rod'),
(150076, 210314, 1, 'Recipe: Guiding Stave of Wisdom'),
(150077, 210315, 1, 'Recipe: Slavedriver''s Cane'),
(150078, 210316, 1, 'Recipe: Staff of Balzaphon'),
(150079, 210317, 1, 'Recipe: Trindlehaven Staff'),
(150080, 210318, 1, 'Recipe: Redemption'),
(150081, 210319, 1, 'Recipe: Headmaster''s Charge'),
(150082, 210320, 1, 'Recipe: Staff of Metanoia'),
(150083, 210321, 1, 'Recipe: Rod of the Ogre Magi'),
(150084, 210322, 1, 'Recipe: Lord Valthalak''s Staff of Command'),
(150085, 210323, 1, 'Recipe: Firebelcher'),
(150086, 210324, 1, 'Recipe: Cookie''s Stirring Rod'),
(150087, 210325, 1, 'Recipe: Necrotic Wand'),
(150088, 210326, 1, 'Recipe: Freezing Shard'),
(150089, 210327, 1, 'Recipe: Plaguerot Sprig'),
(150090, 210328, 1, 'Recipe: Lady Falther''ess'' Finger'),
(150091, 210329, 1, 'Recipe: Flaming Incinerator'),
(150092, 210330, 1, 'Recipe: Noxious Shooter'),
(150093, 210331, 1, 'Recipe: Pyric Caduceus'),
(150094, 210332, 1, 'Recipe: Rod of Corrosion'),
(150095, 210333, 1, 'Recipe: Serpentine Skuller'),
(150096, 210334, 1, 'Recipe: Skul''s Ghastly Touch'),
(150097, 210335, 1, 'Recipe: Wand of Eternal Light'),
(150098, 210336, 1, 'Recipe: Wand of Arcane Potency'),
(150099, 210337, 1, 'Recipe: Banshee Finger'),
(150100, 210338, 1, 'Recipe: Mana Channeling Wand'),
(150101, 210339, 1, 'Recipe: Bonecreeper Stylus'),
(150102, 210340, 1, 'Recipe: Oblivion''s Touch'),
(150103, 210341, 1, 'Recipe: Ritssyn''s Wand of Bad Mojo'),
(150104, 210342, 1, 'Recipe: Swampchill Fetish'),
(150105, 210343, 1, 'Recipe: Orb of the Forgotten Seer'),
(150106, 210344, 1, 'Recipe: Mordresh''s Lifeless Skull'),
(150107, 210345, 1, 'Recipe: Desertwalker Cane'),
(150108, 210346, 1, 'Recipe: Enthralled Sphere'),
(150109, 210347, 1, 'Recipe: Cloud Stone'),
(150110, 210348, 1, 'Recipe: Magmus Stone'),
(150111, 210349, 1, 'Recipe: Globe of D''sak'),
(150112, 210350, 1, 'Recipe: Thaurissan''s Royal Scepter'),
(150113, 210351, 1, 'Recipe: Tome of Knowledge'),
(150114, 210352, 1, 'Recipe: Tome of Divine Right'),
(150115, 210353, 1, 'Recipe: Skull of Burning Shadows'),
(150116, 210354, 1, 'Recipe: Spellbound Tome'),
(150117, 210355, 1, 'Recipe: Blackwood''s Thigh'),
(150118, 210356, 1, 'Recipe: Book of the Dead'),
(150119, 210357, 1, 'Recipe: Brightly Glowing Stone'),
(150120, 210358, 1, 'Recipe: Tome of the Lost'),
(150121, 210359, 1, 'Recipe: Scepter of Interminable Focus'),
(150122, 210360, 1, 'Recipe: Will of Arlokk'),
(150123, 210361, 1, 'Recipe: Nat Pagle''s Fish Terminator'),
(150124, 210362, 1, 'Recipe: Zulian Ceremonial Staff'),
(150125, 210363, 1, 'Recipe: Jin''do''s Judgement'),
(150126, 210364, 1, 'Recipe: Staff of Dominance'),
(150127, 210365, 1, 'Recipe: Staff of the Ruins'),
(150128, 210366, 1, 'Recipe: Shadow Wing Focus Staff'),
(150129, 210367, 1, 'Recipe: Staff of the Qiraji Prophets'),
(150130, 210368, 1, 'Recipe: Staff of the Shadow Flame'),
(150131, 210369, 1, 'Recipe: Brimstone Staff'),
(150132, 210370, 1, 'Recipe: Spire of Twilight'),
(150133, 210371, 1, 'Recipe: Soulseeker'),
(150134, 210372, 1, 'Recipe: Crimson Shocker'),
(150135, 210373, 1, 'Recipe: Mar''li''s Touch'),
(150136, 210374, 1, 'Recipe: Touch of Chaos'),
(150137, 210375, 1, 'Recipe: Thoughtblighter'),
(150138, 210376, 1, 'Recipe: Antenna of Invigoration'),
(150139, 210377, 1, 'Recipe: Essence Gatherer'),
(150140, 210378, 1, 'Recipe: Dragon''s Touch'),
(150141, 210379, 1, 'Recipe: Wand of Qiraji Nobility'),
(150142, 210380, 1, 'Recipe: Wand of Fates'),
(150143, 210381, 1, 'Recipe: Wand of the Whispering Dead'),
(150144, 210382, 1, 'Recipe: Doomfinger'),
(150145, 210383, 1, 'Recipe: Jin''do''s Bag of Whammies'),
(150146, 210384, 1, 'Recipe: Arlokk''s Hoodoo Stick'),
(150147, 210385, 1, 'Recipe: Talon of Furious Concentration'),
(150148, 210386, 1, 'Recipe: Fire Runed Grimoire'),
(150149, 210387, 1, 'Recipe: Ancient Cornerstone Grimoire'),
(150150, 210388, 1, 'Recipe: Sartura''s Might'),
(150151, 210389, 1, 'Recipe: Royal Scepter of Vek''lor'),
(150152, 210390, 1, 'Recipe: Gem of Nerubis'),
(150153, 210391, 1, 'Recipe: Digested Hand of Power'),
(150154, 210392, 1, 'Recipe: Noth''s Frigid Heart'),
(150155, 210393, 1, 'Recipe: Sapphiron''s Right Eye'),
(150156, 210394, 1, 'Recipe: Sapphiron''s Left Eye');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (210297, 210298, 210299, 210300, 210301, 210302, 210303, 210304, 210305, 210306, 210307, 210308, 210309, 210310, 210311, 210312, 210313, 210314, 210315, 210316, 210317, 210318, 210319, 210320, 210321, 210322, 210323, 210324, 210325, 210326, 210327, 210328, 210329, 210330, 210331, 210332, 210333, 210334, 210335, 210336, 210337, 210338, 210339, 210340, 210341, 210342, 210343, 210344, 210345, 210346, 210347, 210348, 210349, 210350, 210351, 210352, 210353, 210354, 210355, 210356, 210357, 210358, 210359, 210360, 210361, 210362, 210363, 210364, 210365, 210366, 210367, 210368, 210369, 210370, 210371, 210372, 210373, 210374, 210375, 210376, 210377, 210378, 210379, 210380, 210381, 210382, 210383, 210384, 210385, 210386, 210387, 210388, 210389, 210390, 210391, 210392, 210393, 210394);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (210297, 210298, 210299, 210300, 210301, 210302, 210303, 210304, 210305, 210306, 210307, 210308, 210309, 210310, 210311, 210312, 210313, 210314, 210315, 210316, 210317, 210318, 210319, 210320, 210321, 210322, 210323, 210324, 210325, 210326, 210327, 210328, 210329, 210330, 210331, 210332, 210333, 210334, 210335, 210336, 210337, 210338, 210339, 210340, 210341, 210342, 210343, 210344, 210345, 210346, 210347, 210348, 210349, 210350, 210351, 210352, 210353, 210354, 210355, 210356, 210357, 210358, 210359, 210360, 210361, 210362, 210363, 210364, 210365, 210366, 210367, 210368, 210369, 210370, 210371, 210372, 210373, 210374, 210375, 210376, 210377, 210378, 210379, 210380, 210381, 210382, 210383, 210384, 210385, 210386, 210387, 210388, 210389, 210390, 210391, 210392, 210393, 210394);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (210297, 210298, 210299, 210300, 210301, 210302, 210303, 210304, 210305, 210306, 210307, 210308, 210309, 210310, 210311, 210312, 210313, 210314, 210315, 210316, 210317, 210318, 210319, 210320, 210321, 210322, 210323, 210324, 210325, 210326, 210327, 210328, 210329, 210330, 210331, 210332, 210333, 210334, 210335, 210336, 210337, 210338, 210339, 210340, 210341, 210342, 210343, 210344, 210345, 210346, 210347, 210348, 210349, 210350, 210351, 210352, 210353, 210354, 210355, 210356, 210357, 210358, 210359, 210360, 210361, 210362, 210363, 210364, 210365, 210366, 210367, 210368, 210369, 210370, 210371, 210372, 210373, 210374, 210375, 210376, 210377, 210378, 210379, 210380, 210381, 210382, 210383, 210384, 210385, 210386, 210387, 210388, 210389, 210390, 210391, 210392, 210393, 210394);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (210297, 210298, 210299, 210300, 210301, 210302, 210303, 210304, 210305, 210306, 210307, 210308, 210309, 210310, 210311, 210312, 210313, 210314, 210315, 210316, 210317, 210318, 210319, 210320, 210321, 210322, 210323, 210324, 210325, 210326, 210327, 210328, 210329, 210330, 210331, 210332, 210333, 210334, 210335, 210336, 210337, 210338, 210339, 210340, 210341, 210342, 210343, 210344, 210345, 210346, 210347, 210348, 210349, 210350, 210351, 210352, 210353, 210354, 210355, 210356, 210357, 210358, 210359, 210360, 210361, 210362, 210363, 210364, 210365, 210366, 210367, 210368, 210369, 210370, 210371, 210372, 210373, 210374, 210375, 210376, 210377, 210378, 210379, 210380, 210381, 210382, 210383, 210384, 210385, 210386, 210387, 210388, 210389, 210390, 210391, 210392, 210393, 210394);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `item_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

-- Сумма шансов группы больше 100 %: книги Наложения чар падают группой 21.
UPDATE `creature_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (1853, 7267, 10438, 10503, 15511) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
