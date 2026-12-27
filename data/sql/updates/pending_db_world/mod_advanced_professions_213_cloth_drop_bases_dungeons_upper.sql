-- Основы добычи Портного: подземелья: шлем, наплечники, нагрудник, плащ
-- Сломанный предмет встает в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value2` = 15 WHERE `entry` = 10574 AND `stat_type2` = 5 AND `stat_value2` = 19;
UPDATE `item_template` SET `stat_value1` = 4 WHERE `entry` = 10574 AND `stat_type1` = 6 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value3` = 8 WHERE `entry` = 7720 AND `stat_type3` = 7 AND `stat_value3` = 9;
UPDATE `item_template` SET `stat_value1` = 12 WHERE `entry` = 9429 AND `stat_type1` = 6 AND `stat_value1` = 10;
UPDATE `item_template` SET `stat_value3` = 3 WHERE `entry` = 9429 AND `stat_type3` = 7 AND `stat_value3` = 7;
UPDATE `item_template` SET `stat_value3` = 3 WHERE `entry` = 6324 AND `stat_type3` = 7 AND `stat_value3` = 5;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 10581 AND `stat_type1` = 5 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 10776 AND `stat_type2` = 6 AND `stat_value2` = 5;
UPDATE `item_template` SET `stat_value1` = 9 WHERE `entry` = 12551 AND `stat_type1` = 7 AND `stat_value1` = 6;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(7691, 136604, 'Broken Embalmed Shroud'),
(9492, 136605, 'Broken Electromagnetic Gigaflux Reactivator'),
(10574, 136606, 'Broken Corpseshroud'),
(9431, 136607, 'Broken Papal Fez'),
(7720, 136608, 'Broken Whitemane''s Chapeau'),
(9429, 136609, 'Broken Miner''s Hat of the Deep'),
(9470, 136610, 'Broken Bad Mojo Mask'),
(10630, 136611, 'Broken Soulcatcher Halo'),
(17715, 136612, 'Broken Eye of Theradras'),
(11839, 136613, 'Broken Chief Architect''s Monocle'),
(11808, 136614, 'Broken Circle of Flame'),
(18727, 136615, 'Broken Crimson Felt Hat'),
(12604, 136616, 'Broken Starfire Tiara'),
(13390, 136617, 'Broken Postmaster''s Band'),
(16686, 136618, 'Broken Magister''s Crown'),
(16693, 136619, 'Broken Devout Crown'),
(16698, 136620, 'Broken Dreadmist Mask'),
(18526, 136621, 'Broken Crown of the Ogre King'),
(22267, 136622, 'Broken Spellweaver''s Turban'),
(22302, 136623, 'Broken Ironweave Cowl'),
(6461, 136624, 'Broken Slime-encrusted Pads'),
(3748, 136625, 'Broken Feline Mantle'),
(6697, 136626, 'Broken Batwing Mantle'),
(11310, 136627, 'Broken Flameseer Mantle'),
(11624, 136628, 'Broken Kentic Amice'),
(17732, 136629, 'Broken Rotgrip Mantle'),
(22234, 136630, 'Broken Mantle of Lost Hope'),
(11782, 136631, 'Broken Boreal Mantle'),
(13374, 136632, 'Broken Soulstealer Mantle'),
(16689, 136633, 'Broken Magister''s Mantle'),
(16695, 136634, 'Broken Devout Mantle'),
(16701, 136635, 'Broken Dreadmist Mantle'),
(13185, 136636, 'Broken Sunderseer Mantle'),
(14633, 136637, 'Broken Necropile Mantle'),
(18681, 136638, 'Broken Burial Shawl'),
(22305, 136639, 'Broken Ironweave Mantle'),
(22405, 136640, 'Broken Mantle of the Scarlet Crusade'),
(14538, 136641, 'Broken Deadwalker Mantle'),
(18757, 136642, 'Broken Diabolic Mantle'),
(18720, 136643, 'Broken Shroud of the Nathrezim'),
(22412, 136644, 'Broken Thuzadin Mantle'),
(5202, 136645, 'Broken Corsair''s Overshirt'),
(2292, 136646, 'Broken Necrology Robes'),
(6324, 136647, 'Broken Robes of Arugal'),
(9508, 136648, 'Broken Mechbuilder''s Overalls'),
(10581, 136649, 'Broken Death''s Head Vestment'),
(10762, 136650, 'Broken Robes of the Lich'),
(9415, 136651, 'Broken Grimlok''s Tribal Vestments'),
(12542, 136652, 'Broken Funeral Pyre Vestment'),
(17741, 136653, 'Broken Nature''s Embrace'),
(10806, 136654, 'Broken Vestments of the Atal''ai Prophet'),
(12462, 136655, 'Broken Embrace of the Wind Serpent'),
(11924, 136656, 'Broken Robes of the Royal Crown'),
(12609, 136657, 'Broken Polychromatic Visionwrap'),
(13388, 136658, 'Broken Postmaster''s Tunic'),
(14626, 136659, 'Broken Necropile Robe'),
(13314, 136660, 'Broken Alanna''s Embrace'),
(14340, 136661, 'Broken Freezing Lich Robes'),
(18385, 136662, 'Broken Robe of Everlasting Night'),
(18532, 136663, 'Broken Mindsurge Robe'),
(13346, 136664, 'Broken Robes of the Exalted'),
(16688, 136665, 'Broken Magister''s Robes'),
(16690, 136666, 'Broken Devout Robe'),
(16700, 136667, 'Broken Dreadmist Robe'),
(22301, 136668, 'Broken Ironweave Robe'),
(6449, 136669, 'Broken Glowing Lizardscale Cloak'),
(5193, 136670, 'Broken Cape of the Brotherhood'),
(6901, 136671, 'Broken Glowing Thresher Cape'),
(9397, 136672, 'Broken Energy Cloak'),
(23178, 136673, 'Broken Mantle of Lady Falther''ess'),
(10776, 136674, 'Broken Silky Spider Cape'),
(9512, 136675, 'Broken Blackmetal Cape'),
(11623, 136676, 'Broken Spritecaster Cape'),
(17739, 136677, 'Broken Grovekeeper''s Drape'),
(11626, 136678, 'Broken Blackveil Cape'),
(12465, 136679, 'Broken Nightfall Drape'),
(10843, 136680, 'Broken Featherskin Cape'),
(11677, 136681, 'Broken Graverot Cape'),
(12552, 136682, 'Broken Blisterbane Wrap'),
(12551, 136683, 'Broken Stoneshield Cloak'),
(11812, 136684, 'Broken Cape of the Fire Salamander'),
(12608, 136685, 'Broken Butcher''s Apron'),
(17061, 136686, 'Broken Juno''s Shadow'),
(13376, 136687, 'Broken Royal Tribunal Cloak'),
(18328, 136688, 'Broken Shadewood Cloak'),
(18743, 136689, 'Broken Gracious Cape'),
(11930, 136690, 'Broken Emperor''s New Cape'),
(13203, 136691, 'Broken Armswake Cloak'),
(18496, 136692, 'Broken Heliotrope Cloak'),
(12905, 136693, 'Broken Wildfire Cape'),
(13397, 136694, 'Broken Stoneskin Gargoyle Cape'),
(22330, 136695, 'Broken Shroud of Arcane Mastery'),
(18389, 136696, 'Broken Cloak of the Cosmos'),
(18689, 136697, 'Broken Phantasmal Cloak'),
(18734, 136698, 'Broken Pale Moon Cloak'),
(12967, 136699, 'Broken Bloodmoon Cloak'),
(12968, 136700, 'Broken Frostweaver Cape'),
(13340, 136701, 'Broken Cape of the Black Baron'),
(18495, 136702, 'Broken Redoubt Cloak'),
(22269, 136703, 'Broken Shadow Prowler''s Cloak'),
(22337, 136704, 'Broken Shroud of Domination'),
(23127, 136705, 'Broken Cloak of Revanchion'),
(22225, 136706, 'Broken Dragonskin Cowl'),
(13386, 136707, 'Broken Archivist Cape'),
(18382, 136708, 'Broken Fluctuating Cloak');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(136604, 199259, 1, 'Recipe: Embalmed Shroud'),
(136605, 199260, 1, 'Recipe: Electromagnetic Gigaflux Reactivator'),
(136606, 199261, 1, 'Recipe: Corpseshroud'),
(136607, 199262, 1, 'Recipe: Papal Fez'),
(136608, 199263, 1, 'Recipe: Whitemane''s Chapeau'),
(136609, 199264, 1, 'Recipe: Miner''s Hat of the Deep'),
(136610, 199265, 1, 'Recipe: Bad Mojo Mask'),
(136611, 199266, 1, 'Recipe: Soulcatcher Halo'),
(136612, 199267, 1, 'Recipe: Eye of Theradras'),
(136613, 199268, 1, 'Recipe: Chief Architect''s Monocle'),
(136614, 199269, 1, 'Recipe: Circle of Flame'),
(136615, 199270, 1, 'Recipe: Crimson Felt Hat'),
(136616, 199271, 1, 'Recipe: Starfire Tiara'),
(136617, 199272, 1, 'Recipe: The Postmaster''s Band'),
(136618, 199273, 1, 'Recipe: Magister''s Crown'),
(136619, 199274, 1, 'Recipe: Devout Crown'),
(136620, 199275, 1, 'Recipe: Dreadmist Mask'),
(136621, 199276, 1, 'Recipe: Crown of the Ogre King'),
(136622, 199277, 1, 'Recipe: Spellweaver''s Turban'),
(136623, 199278, 1, 'Recipe: Ironweave Cowl'),
(136624, 199279, 1, 'Recipe: Slime-encrusted Pads'),
(136625, 199280, 1, 'Recipe: Feline Mantle'),
(136626, 199281, 1, 'Recipe: Batwing Mantle'),
(136627, 199282, 1, 'Recipe: Flameseer Mantle'),
(136628, 199283, 1, 'Recipe: Kentic Amice'),
(136629, 199284, 1, 'Recipe: Rotgrip Mantle'),
(136630, 199285, 1, 'Recipe: Mantle of Lost Hope'),
(136631, 199286, 1, 'Recipe: Boreal Mantle'),
(136632, 199287, 1, 'Recipe: Soulstealer Mantle'),
(136633, 199288, 1, 'Recipe: Magister''s Mantle'),
(136634, 199289, 1, 'Recipe: Devout Mantle'),
(136635, 199290, 1, 'Recipe: Dreadmist Mantle'),
(136636, 199291, 1, 'Recipe: Sunderseer Mantle'),
(136637, 199292, 1, 'Recipe: Necropile Mantle'),
(136638, 199293, 1, 'Recipe: Burial Shawl'),
(136639, 199294, 1, 'Recipe: Ironweave Mantle'),
(136640, 199295, 1, 'Recipe: Mantle of the Scarlet Crusade'),
(136641, 199296, 1, 'Recipe: Deadwalker Mantle'),
(136642, 199297, 1, 'Recipe: Diabolic Mantle'),
(136643, 199298, 1, 'Recipe: Shroud of the Nathrezim'),
(136644, 199299, 1, 'Recipe: Thuzadin Mantle'),
(136645, 199300, 1, 'Recipe: Corsair''s Overshirt'),
(136646, 199301, 1, 'Recipe: Necrology Robes'),
(136647, 199302, 1, 'Recipe: Robes of Arugal'),
(136648, 199303, 1, 'Recipe: Mechbuilder''s Overalls'),
(136649, 199304, 1, 'Recipe: Death''s Head Vestment'),
(136650, 199305, 1, 'Recipe: Robes of the Lich'),
(136651, 199306, 1, 'Recipe: Grimlok''s Tribal Vestments'),
(136652, 199307, 1, 'Recipe: Funeral Pyre Vestment'),
(136653, 199308, 1, 'Recipe: Nature''s Embrace'),
(136654, 199309, 1, 'Recipe: Vestments of the Atal''ai Prophet'),
(136655, 199310, 1, 'Recipe: Embrace of the Wind Serpent'),
(136656, 199311, 1, 'Recipe: Robes of the Royal Crown'),
(136657, 199312, 1, 'Recipe: Polychromatic Visionwrap'),
(136658, 199313, 1, 'Recipe: The Postmaster''s Tunic'),
(136659, 199314, 1, 'Recipe: Necropile Robe'),
(136660, 199315, 1, 'Recipe: Alanna''s Embrace'),
(136661, 199316, 1, 'Recipe: Freezing Lich Robes'),
(136662, 199317, 1, 'Recipe: Robe of Everlasting Night'),
(136663, 199318, 1, 'Recipe: Mindsurge Robe'),
(136664, 199319, 1, 'Recipe: Robes of the Exalted'),
(136665, 199320, 1, 'Recipe: Magister''s Robes'),
(136666, 199321, 1, 'Recipe: Devout Robe'),
(136667, 199322, 1, 'Recipe: Dreadmist Robe'),
(136668, 199323, 1, 'Recipe: Ironweave Robe'),
(136669, 199324, 1, 'Recipe: Glowing Lizardscale Cloak'),
(136670, 199325, 1, 'Recipe: Cape of the Brotherhood'),
(136671, 199326, 1, 'Recipe: Glowing Thresher Cape'),
(136672, 199327, 1, 'Recipe: Energy Cloak'),
(136673, 199328, 1, 'Recipe: Mantle of Lady Falther''ess'),
(136674, 199329, 1, 'Recipe: Silky Spider Cape'),
(136675, 199330, 1, 'Recipe: Blackmetal Cape'),
(136676, 199331, 1, 'Recipe: Spritecaster Cape'),
(136677, 199332, 1, 'Recipe: Grovekeeper''s Drape'),
(136678, 199333, 1, 'Recipe: Blackveil Cape'),
(136679, 199334, 1, 'Recipe: Nightfall Drape'),
(136680, 199335, 1, 'Recipe: Featherskin Cape'),
(136681, 199336, 1, 'Recipe: Graverot Cape'),
(136682, 199337, 1, 'Recipe: Blisterbane Wrap'),
(136683, 199338, 1, 'Recipe: Stoneshield Cloak'),
(136684, 199339, 1, 'Recipe: Cape of the Fire Salamander'),
(136685, 199340, 1, 'Recipe: Butcher''s Apron'),
(136686, 199341, 1, 'Recipe: Juno''s Shadow'),
(136687, 199342, 1, 'Recipe: Royal Tribunal Cloak'),
(136688, 199343, 1, 'Recipe: Shadewood Cloak'),
(136689, 199344, 1, 'Recipe: Gracious Cape'),
(136690, 199345, 1, 'Recipe: The Emperor''s New Cape'),
(136691, 199346, 1, 'Recipe: Armswake Cloak'),
(136692, 199347, 1, 'Recipe: Heliotrope Cloak'),
(136693, 199348, 1, 'Recipe: Wildfire Cape'),
(136694, 199349, 1, 'Recipe: Stoneskin Gargoyle Cape'),
(136695, 199350, 1, 'Recipe: Shroud of Arcane Mastery'),
(136696, 199351, 1, 'Recipe: Cloak of the Cosmos'),
(136697, 199352, 1, 'Recipe: Phantasmal Cloak'),
(136698, 199353, 1, 'Recipe: Pale Moon Cloak'),
(136699, 199354, 1, 'Recipe: Bloodmoon Cloak'),
(136700, 199355, 1, 'Recipe: Frostweaver Cape'),
(136701, 199356, 1, 'Recipe: Cape of the Black Baron'),
(136702, 199357, 1, 'Recipe: Redoubt Cloak'),
(136703, 199358, 1, 'Recipe: Shadow Prowler''s Cloak'),
(136704, 199359, 1, 'Recipe: Shroud of Domination'),
(136705, 199360, 1, 'Recipe: Cloak of Revanchion'),
(136706, 199361, 3, 'Recipe: Dragonskin Cowl of Arcane Resistance'),
(136706, 199362, 3, 'Recipe: Dragonskin Cowl of Frost Resistance'),
(136706, 199363, 3, 'Recipe: Dragonskin Cowl of Shadow Resistance'),
(136707, 199364, 3, 'Recipe: Archivist Cape of the Owl'),
(136707, 199365, 3, 'Recipe: Archivist Cape of the Eagle'),
(136707, 199366, 3, 'Recipe: Archivist Cape of the Whale'),
(136708, 199367, 3, 'Recipe: Fluctuating Cloak of Fire Resistance'),
(136708, 199368, 3, 'Recipe: Fluctuating Cloak of Shadow Resistance'),
(136708, 199369, 3, 'Recipe: Fluctuating Cloak of Nature Resistance');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (199259, 199260, 199261, 199262, 199263, 199264, 199265, 199266, 199267, 199268, 199269, 199270, 199271, 199272, 199273, 199274, 199275, 199276, 199277, 199278, 199279, 199280, 199281, 199282, 199283, 199284, 199285, 199286, 199287, 199288, 199289, 199290, 199291, 199292, 199293, 199294, 199295, 199296, 199297, 199298, 199299, 199300, 199301, 199302, 199303, 199304, 199305, 199306, 199307, 199308, 199309, 199310, 199311, 199312, 199313, 199314, 199315, 199316, 199317, 199318, 199319, 199320, 199321, 199322, 199323, 199324, 199325, 199326, 199327, 199328, 199329, 199330, 199331, 199332, 199333, 199334, 199335, 199336, 199337, 199338, 199339, 199340, 199341, 199342, 199343, 199344, 199345, 199346, 199347, 199348, 199349, 199350, 199351, 199352, 199353, 199354, 199355, 199356, 199357, 199358, 199359, 199360, 199361, 199362, 199363, 199364, 199365, 199366, 199367, 199368, 199369);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199259, 199260, 199261, 199262, 199263, 199264, 199265, 199266, 199267, 199268, 199269, 199270, 199271, 199272, 199273, 199274, 199275, 199276, 199277, 199278, 199279, 199280, 199281, 199282, 199283, 199284, 199285, 199286, 199287, 199288, 199289, 199290, 199291, 199292, 199293, 199294, 199295, 199296, 199297, 199298, 199299, 199300, 199301, 199302, 199303, 199304, 199305, 199306, 199307, 199308, 199309, 199310, 199311, 199312, 199313, 199314, 199315, 199316, 199317, 199318, 199319, 199320, 199321, 199322, 199323, 199324, 199325, 199326, 199327, 199328, 199329, 199330, 199331, 199332, 199333, 199334, 199335, 199336, 199337, 199338, 199339, 199340, 199341, 199342, 199343, 199344, 199345, 199346, 199347, 199348, 199349, 199350, 199351, 199352, 199353, 199354, 199355, 199356, 199357, 199358, 199359, 199360, 199361, 199362, 199363, 199364, 199365, 199366, 199367, 199368, 199369);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199259, 199260, 199261, 199262, 199263, 199264, 199265, 199266, 199267, 199268, 199269, 199270, 199271, 199272, 199273, 199274, 199275, 199276, 199277, 199278, 199279, 199280, 199281, 199282, 199283, 199284, 199285, 199286, 199287, 199288, 199289, 199290, 199291, 199292, 199293, 199294, 199295, 199296, 199297, 199298, 199299, 199300, 199301, 199302, 199303, 199304, 199305, 199306, 199307, 199308, 199309, 199310, 199311, 199312, 199313, 199314, 199315, 199316, 199317, 199318, 199319, 199320, 199321, 199322, 199323, 199324, 199325, 199326, 199327, 199328, 199329, 199330, 199331, 199332, 199333, 199334, 199335, 199336, 199337, 199338, 199339, 199340, 199341, 199342, 199343, 199344, 199345, 199346, 199347, 199348, 199349, 199350, 199351, 199352, 199353, 199354, 199355, 199356, 199357, 199358, 199359, 199360, 199361, 199362, 199363, 199364, 199365, 199366, 199367, 199368, 199369);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199259, 199260, 199261, 199262, 199263, 199264, 199265, 199266, 199267, 199268, 199269, 199270, 199271, 199272, 199273, 199274, 199275, 199276, 199277, 199278, 199279, 199280, 199281, 199282, 199283, 199284, 199285, 199286, 199287, 199288, 199289, 199290, 199291, 199292, 199293, 199294, 199295, 199296, 199297, 199298, 199299, 199300, 199301, 199302, 199303, 199304, 199305, 199306, 199307, 199308, 199309, 199310, 199311, 199312, 199313, 199314, 199315, 199316, 199317, 199318, 199319, 199320, 199321, 199322, 199323, 199324, 199325, 199326, 199327, 199328, 199329, 199330, 199331, 199332, 199333, 199334, 199335, 199336, 199337, 199338, 199339, 199340, 199341, 199342, 199343, 199344, 199345, 199346, 199347, 199348, 199349, 199350, 199351, 199352, 199353, 199354, 199355, 199356, 199357, 199358, 199359, 199360, 199361, 199362, 199363, 199364, 199365, 199366, 199367, 199368, 199369);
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
WHERE `GroupId` = 20 AND `Entry` IN (1853, 9031) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
