-- Игровые выкройки кожевника и чертежи кольчуги 36+ заменяются книгами эскизов и чертежами верстака (#346)
-- Выкройка или чертёж игры, книга, профессия торговцев зон (164 - кузнецы, 165 - кожевники), требуемый уровень у торговцев зон (0 - зонам не передаётся).
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_plan`;
CREATE TEMPORARY TABLE `ap_tmp_plan` (`plan` int unsigned PRIMARY KEY, `book` int unsigned, `skill` int unsigned, `level` int unsigned, `comment` varchar(255), KEY (`book`));
INSERT INTO `ap_tmp_plan` VALUES
(7288, 194938, 165, 6, 'Recipe: Rugged Leather Pants'),
(2408, 195188, 165, 10, 'Recipe: Fine Leather Gloves'),
(5786, 194850, 165, 13, 'Recipe: Murloc Scale Belt'),
(6474, 197260, 165, 13, 'Recipe: Deviate Scale Cloak'),
(6710, 194666, 165, 13, 'Recipe: Moonglow Vest'),
(5787, 194667, 165, 14, 'Recipe: Murloc Scale Breastplate'),
(2409, 194668, 165, 15, 'Recipe: Dark Leather Tunic'),
(4293, 194669, 165, 15, 'Recipe: Hillman''s Leather Vest'),
(7289, 197261, 165, 15, 'Recipe: Black Whelp Cloak'),
(20576, 194670, 165, 15, 'Recipe: Black Whelp Tunic'),
(5972, 194949, 165, 16, 'Recipe: Fine Leather Pants'),
(6475, 195199, 165, 16, 'Recipe: Deviate Scale Gloves'),
(6476, 194857, 165, 18, 'Recipe: Deviate Scale Belt'),
(7290, 195200, 165, 19, 'Recipe: Red Whelp Gloves'),
(4294, 194861, 165, 20, 'Recipe: Hillman''s Belt'),
(7360, 195205, 165, 21, 'Recipe: Dark Leather Gloves'),
(7361, 195207, 165, 22, 'Recipe: Herbalist''s Gloves'),
(7362, 194794, 165, 22, 'Recipe: Earthen Leather Shoulders'),
(4296, 194796, 165, 23, 'Recipe: Dark Leather Shoulders'),
(7363, 195209, 165, 23, 'Recipe: Pilferer''s Gloves'),
(7364, 195212, 165, 24, 'Recipe: Heavy Earthen Gloves'),
(4297, 195213, 165, 25, 'Recipe: Barbaric Gloves'),
(7613, 194678, 165, 26, 'Recipe: Green Leather Armor'),
(18949, 195118, 165, 27, 'Recipe: Barbaric Bracers'),
(7449, 194960, 165, 28, 'Recipe: Dusky Leather Leggings'),
(13287, 194680, 165, 28, 'Recipe: Raptor Hide Harness'),
(13288, 194867, 165, 28, 'Recipe: Raptor Hide Belt'),
(4298, 194868, 165, 29, 'Recipe: Guardian Belt'),
(5788, 194682, 165, 29, 'Recipe: Thick Murloc Armor'),
(5973, 194961, 165, 29, 'Recipe: Barbaric Leggings'),
(4299, 194683, 165, 30, 'Recipe: Guardian Armor'),
(7450, 194685, 165, 30, 'Recipe: Green Whelp Armor'),
(5974, 197263, 165, 32, 'Recipe: Guardian Cloak'),
(14635, 194871, 165, 32, 'Recipe: Gem-studded Leather Belt'),
(5789, 195124, 165, 33, 'Recipe: Murloc Scale Bracers'),
(7451, 195125, 165, 33, 'Recipe: Green Whelp Bracers'),
(17722, 195219, 165, 33, 'Recipe: Gloves of the Greatfather'),
(4300, 195126, 165, 34, 'Recipe: Guardian Leather Bracers'),
(4301, 195568, 165, 35, 'Recipe: Barbaric Belt'),
(7452, 195756, 165, 35, 'Recipe: Dusky Boots'),
(7453, 195757, 165, 35, 'Recipe: Swift Boots'),
(8384, 195281, 165, 35, 'Recipe: Comfortable Leather Hat'),
(18239, 195926, 165, 35, 'Recipe: Shadowskin Gloves'),
(8385, 196743, 165, 36, 'Recipe: Turtle Scale Gloves'),
(8409, 195376, 165, 37, 'Recipe: Nightscape Shoulders'),
(8386, 195470, 165, 38, 'Recipe: Big Voodoo Robe'),
(8387, 195285, 165, 39, 'Recipe: Big Voodoo Mask'),
(8389, 195659, 165, 42, 'Recipe: Big Voodoo Pants'),
(8390, 197264, 165, 43, 'Recipe: Big Voodoo Cloak'),
(8400, 196123, 165, 43, 'Recipe: Tough Scorpid Shoulders'),
(8402, 196024, 165, 45, 'Recipe: Tough Scorpid Helm'),
(15724, 196651, 165, 46, 'Recipe: Heavy Scorpid Bracers'),
(15725, 195937, 165, 47, 'Recipe: Wicked Leather Gauntlets'),
(15726, 196235, 165, 47, 'Recipe: Green Dragonscale Breastplate'),
(15729, 195938, 165, 48, 'Recipe: Chimeric Gloves'),
(15731, 195939, 165, 49, 'Recipe: Runic Leather Gauntlets'),
(15734, 195383, 165, 49, 'Recipe: Living Shoulders'),
(15735, 195384, 165, 49, 'Recipe: Ironfeather Shoulders'),
(15737, 195768, 165, 50, 'Recipe: Chimeric Boots'),
(15740, 195767, 165, 50, 'Recipe: Frostsaber Boots'),
(15741, 195666, 165, 50, 'Recipe: Stormshroud Pants'),
(15742, 195479, 165, 50, 'Recipe: Warbear Harness'),
(15743, 196349, 165, 51, 'Recipe: Heavy Scorpid Belt'),
(15745, 195579, 165, 51, 'Recipe: Runic Leather Belt'),
(15746, 195667, 165, 51, 'Recipe: Chimeric Leggings'),
(15751, 196242, 165, 52, 'Recipe: Blue Dragonscale Breastplate'),
(15754, 195669, 165, 52, 'Recipe: Warbear Woolies'),
(15755, 195484, 165, 53, 'Recipe: Chimeric Vest'),
(15756, 195296, 165, 53, 'Recipe: Runic Leather Headband'),
(15757, 195672, 165, 53, 'Recipe: Wicked Leather Pants'),
(15758, 195942, 165, 53, 'Recipe: Devilsaur Gauntlets'),
(15759, 196243, 165, 53, 'Recipe: Black Dragonscale Breastplate'),
(15762, 196030, 165, 54, 'Recipe: Heavy Scorpid Helm'),
(15765, 195676, 165, 55, 'Recipe: Runic Leather Pants'),
(15772, 195675, 165, 55, 'Recipe: Devilsaur Leggings'),
(5083, 190264, 165, 0, 'Recipe: Kodo Hide Bag'),
(8395, 196228, 165, 0, 'Recipe: Tough Scorpid Breastplate'),
(8397, 196646, 165, 0, 'Recipe: Tough Scorpid Bracers'),
(8398, 196747, 165, 0, 'Recipe: Tough Scorpid Gloves'),
(8399, 196545, 165, 0, 'Recipe: Tough Scorpid Boots'),
(8401, 196439, 165, 0, 'Recipe: Tough Scorpid Leggings'),
(15727, 196236, 165, 0, 'Recipe: Heavy Scorpid Vest'),
(15728, 195856, 165, 0, 'Recipe: Wicked Leather Bracers'),
(15730, 196245, 165, 0, 'Recipe: Red Dragonscale Breastplate'),
(15732, 195665, 165, 0, 'Recipe: Volcanic Leggings'),
(15733, 196442, 165, 0, 'Recipe: Green Dragonscale Leggings'),
(15738, 196757, 165, 0, 'Recipe: Heavy Scorpid Gauntlets'),
(15739, 195858, 165, 0, 'Recipe: Runic Leather Bracers'),
(15744, 195294, 165, 0, 'Recipe: Wicked Leather Headband'),
(15747, 195670, 165, 0, 'Recipe: Frostsaber Leggings'),
(15748, 196446, 165, 0, 'Recipe: Heavy Scorpid Leggings'),
(15749, 195481, 165, 0, 'Recipe: Volcanic Breastplate'),
(15752, 195668, 165, 0, 'Recipe: Living Leggings'),
(15753, 195482, 165, 0, 'Recipe: Stormshroud Armor'),
(15760, 195483, 165, 0, 'Recipe: Ironfeather Breastplate'),
(15761, 195943, 165, 0, 'Recipe: Frostsaber Gloves'),
(15763, 196128, 165, 0, 'Recipe: Blue Dragonscale Shoulders'),
(15764, 195387, 165, 0, 'Recipe: Stormshroud Shoulders'),
(15768, 195583, 165, 0, 'Recipe: Wicked Leather Belt'),
(15770, 196131, 165, 0, 'Recipe: Black Dragonscale Shoulders'),
(15771, 195486, 165, 0, 'Recipe: Living Breastplate'),
(15773, 195489, 165, 0, 'Recipe: Wicked Leather Armor'),
(15774, 196133, 165, 0, 'Recipe: Heavy Scorpid Shoulders'),
(15775, 195390, 165, 0, 'Recipe: Volcanic Shoulders'),
(15776, 195491, 165, 0, 'Recipe: Runic Leather Armor'),
(15777, 195391, 165, 0, 'Recipe: Runic Leather Shoulders'),
(15779, 195490, 165, 0, 'Recipe: Frostsaber Tunic'),
(15780, 196248, 165, 0, 'Recipe: Onyxia Scale Breastplate'),
(15781, 196451, 165, 0, 'Recipe: Black Dragonscale Leggings'),
(17022, 195772, 165, 0, 'Recipe: Corehound Boots'),
(17023, 195299, 165, 0, 'Recipe: Molten Helm'),
(17025, 196553, 165, 0, 'Recipe: Black Dragonscale Boots'),
(18252, 190257, 165, 0, 'Recipe: Core Armor Kit'),
(18514, 195587, 165, 0, 'Recipe: Girdle of Insight'),
(18515, 195775, 165, 0, 'Recipe: Mongoose Boots'),
(18516, 196659, 165, 0, 'Recipe: Swift Flight Bracers'),
(18517, 197266, 165, 0, 'Recipe: Chromatic Cloak'),
(18518, 197267, 165, 0, 'Recipe: Hide of the Wild'),
(18519, 197268, 165, 0, 'Recipe: Shifting Cloak'),
(18731, 190265, 165, 0, 'Recipe: Heavy Leather Ball'),
(19326, 195581, 165, 0, 'Recipe: Might of the Timbermaw'),
(19327, 195946, 165, 0, 'Recipe: Timbermaw Brawlers'),
(19328, 195771, 165, 0, 'Recipe: Dawn Treaders'),
(19329, 195392, 165, 0, 'Recipe: Golden Mantle of the Dawn'),
(19330, 195588, 165, 0, 'Recipe: Lava Belt'),
(19331, 196768, 165, 0, 'Recipe: Chromatic Gauntlets'),
(19332, 195590, 165, 0, 'Recipe: Corehound Belt'),
(19333, 195591, 165, 0, 'Recipe: Molten Belt'),
(19769, 195494, 165, 0, 'Recipe: Primal Batskin Jerkin'),
(19770, 195947, 165, 0, 'Recipe: Primal Batskin Gloves'),
(19771, 195864, 165, 0, 'Recipe: Primal Batskin Bracers'),
(19772, 195495, 165, 0, 'Recipe: Blood Tiger Breastplate'),
(19773, 195393, 165, 0, 'Recipe: Blood Tiger Shoulders'),
(20253, 195479, 165, 0, 'Recipe: Warbear Harness'),
(20254, 195669, 165, 0, 'Recipe: Warbear Woolies'),
(20382, 196255, 165, 0, 'Recipe: Dreamscale Breastplate'),
(20506, 196661, 165, 0, 'Recipe: Spitfire Bracers'),
(20507, 196766, 165, 0, 'Recipe: Spitfire Gauntlets'),
(20508, 196250, 165, 0, 'Recipe: Spitfire Breastplate'),
(20509, 196660, 165, 0, 'Recipe: Sandstalker Bracers'),
(20510, 196765, 165, 0, 'Recipe: Sandstalker Gauntlets'),
(20511, 196249, 165, 0, 'Recipe: Sandstalker Breastplate'),
(21548, 195945, 165, 0, 'Recipe: Stormshroud Gloves'),
(22769, 195592, 165, 0, 'Recipe: Bramblewood Belt'),
(22770, 195776, 165, 0, 'Recipe: Bramblewood Boots'),
(22771, 195303, 165, 0, 'Recipe: Bramblewood Helm'),
(7981, 196535, 164, 31, 'Recipe: Barbaric Iron Boots'),
(3874, 196537, 164, 32, 'Recipe: Polished Steel Boots'),
(7982, 196739, 164, 32, 'Recipe: Barbaric Iron Gloves'),
(6047, 196012, 164, 33, 'Recipe: Golden Scale Coif'),
(3873, 196222, 164, 35, 'Recipe: Golden Scale Cuirass'),
(3875, 196540, 164, 35, 'Recipe: Golden Scale Boots'),
(9367, 196744, 164, 36, 'Recipe: Golden Scale Gauntlets'),
(7995, 196645, 164, 38, 'Recipe: Mithril Scale Bracers'),
(7991, 196121, 164, 42, 'Recipe: Mithril Scale Shoulders'),
(12685, 196346, 164, 47, 'Recipe: Radiant Belt'),
(12689, 196237, 164, 49, 'Recipe: Radiant Breastplate'),
(12691, 196238, 164, 49, 'Recipe: Wildthorn Mail'),
(12695, 196759, 164, 52, 'Recipe: Radiant Gloves'),
(12697, 196550, 164, 53, 'Recipe: Radiant Boots'),
(12702, 196029, 164, 54, 'Recipe: Radiant Circlet'),
(12703, 196761, 164, 54, 'Recipe: Storm Gauntlets'),
(12713, 196449, 164, 56, 'Recipe: Radiant Leggings'),
(11614, 196241, 164, 0, 'Recipe: Dark Iron Mail'),
(12716, 196033, 164, 0, 'Recipe: Helm of the Great Chief'),
(12728, 196251, 164, 0, 'Recipe: Invulnerable Mail'),
(17049, 196353, 164, 0, 'Recipe: Fiery Chain Girdle'),
(17053, 196135, 164, 0, 'Recipe: Fiery Chain Shoulders'),
(19202, 196350, 164, 0, 'Recipe: Heavy Timbermaw Belt'),
(19204, 196555, 164, 0, 'Recipe: Heavy Timbermaw Boots'),
(19776, 196254, 164, 0, 'Recipe: Bloodsoul Breastplate'),
(19777, 196137, 164, 0, 'Recipe: Bloodsoul Shoulders'),
(19778, 196767, 164, 0, 'Recipe: Bloodsoul Gauntlets'),
(22214, 196355, 164, 0, 'Recipe: Light Obsidian Belt'),
(22220, 196769, 164, 0, 'Recipe: Black Grasp of the Destroyer'),
(22221, 196256, 164, 0, 'Recipe: Obsidian Mail Tunic');

-- Добыча: книга занимает строку выкройки с тем же шансом.
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, o.`Chance`, o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `creature_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
DELETE o FROM `creature_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, o.`Chance`, o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `reference_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
DELETE o FROM `reference_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, o.`Chance`, o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `gameobject_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
DELETE o FROM `gameobject_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, o.`Chance`, o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `item_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
DELETE o FROM `item_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, o.`Chance`, o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `pickpocketing_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
DELETE o FROM `pickpocketing_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;

-- «Белый кожаный жакет» (2311) и «Тонкие кожаные сапоги» (2307) обычного качества: эскизов нет.
DELETE FROM `creature_loot_template` WHERE `Reference` = 0 AND `Item` IN (2406, 2407);
DELETE FROM `reference_loot_template` WHERE `Reference` = 0 AND `Item` IN (2406, 2407);
DELETE FROM `gameobject_loot_template` WHERE `Reference` = 0 AND `Item` IN (2406, 2407);
DELETE FROM `item_loot_template` WHERE `Reference` = 0 AND `Item` IN (2406, 2407);
DELETE FROM `pickpocketing_loot_template` WHERE `Reference` = 0 AND `Item` IN (2406, 2407);

-- Условие игрового навыка к книгам не относится.
DELETE c FROM `conditions` c JOIN `ap_tmp_plan` p ON p.`plan` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` IN (1, 4, 5, 10) AND c.`ConditionTypeOrReference` = 7 AND c.`ConditionValue1` IN (164, 165);

-- Торговцы: книга вместо выкройки, запас и требование к репутации сохраняются.
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT v.`entry`, v.`slot`, p.`book`, v.`maxcount`, v.`incrtime`, v.`ExtendedCost`, 0 FROM `npc_vendor` v JOIN `ap_tmp_plan` p ON p.`plan` = v.`item`;
DELETE v FROM `npc_vendor` v JOIN `ap_tmp_plan` p ON p.`plan` = v.`item`;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT c.`SourceTypeOrReferenceId`, c.`SourceGroup`, p.`book`, c.`SourceId`, c.`ElseGroup`, c.`ConditionTypeOrReference`, c.`ConditionTarget`, c.`ConditionValue1`, c.`ConditionValue2`, c.`ConditionValue3`, c.`NegativeCondition`, c.`ErrorType`, c.`ErrorTextId`, c.`ScriptName`, c.`Comment`
FROM `conditions` c JOIN `ap_tmp_plan` p ON p.`plan` = c.`SourceEntry` WHERE c.`SourceTypeOrReferenceId` = 23;
DELETE c FROM `conditions` c JOIN `ap_tmp_plan` p ON p.`plan` = c.`SourceEntry` WHERE c.`SourceTypeOrReferenceId` = 23;
UPDATE `item_template` b
JOIN `ap_tmp_plan` p ON p.`book` = b.`entry`
JOIN `item_template` i ON i.`entry` = p.`plan`
SET b.`RequiredReputationFaction` = i.`RequiredReputationFaction`, b.`RequiredReputationRank` = i.`RequiredReputationRank`
WHERE i.`RequiredReputationFaction` > 0 AND p.`plan` NOT IN (20253, 20254);
-- Книги 195479 и 195669 есть и в свободном источнике: репутацию требует только торговец Древобрюхов.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 23 AND `SourceGroup` = 11557 AND `SourceEntry` IN (195479, 195669);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(23, 11557, 195479, 0, 0, 5, 0, 576, 240, 0, 0, 0, 0, '', 'Meilosh - Show item only if player is Friendly with Timbermaw Hold'),
(23, 11557, 195669, 0, 0, 5, 0, 576, 240, 0, 0, 0, 0, '', 'Meilosh - Show item only if player is Friendly with Timbermaw Hold');

-- Награды заданий.
UPDATE `quest_template` t JOIN `ap_tmp_plan` p ON p.`plan` = t.`RewardItem1` SET t.`RewardItem1` = p.`book`;
UPDATE `quest_template` t JOIN `ap_tmp_plan` p ON p.`plan` = t.`RewardChoiceItemID1` SET t.`RewardChoiceItemID1` = p.`book`;

-- Торговцы зон: диапазон уровней зоны.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY, `skill` int unsigned, `level_min` int unsigned, `level_max` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(1632, 165, 1, 10), -- Элвиннский лес: Адель Филдер
(74, 165, 1, 10), -- Элвиннский лес: Курран Сталль
(1238, 165, 1, 10), -- Дун Морог: Гамли Ледошкур
(3605, 165, 1, 10), -- Тельдрассил: Надайя Гривопряд
(3591, 165, 1, 10), -- Тельдрассил: Фрейя Крыло Ночи
(17442, 165, 1, 10), -- Остров Лазурной Дымки: Мурдо
(17929, 165, 1, 10), -- Остров Лазурной Дымки: Киони
(3166, 165, 1, 10), -- Дуротар: Кутак
(3069, 165, 1, 10), -- Мулгор: Чоу Толстая Шкура
(3079, 165, 1, 10), -- Мулгор: Варг Шепот Ветра
(3549, 165, 1, 10), -- Тирисфальские леса: Шелена Робарт
(2137, 165, 1, 10), -- Тирисфальские леса: Элиза Каллен
(16278, 165, 1, 10), -- Леса Вечной Песни: Сатейн
(16186, 165, 1, 10), -- Леса Вечной Песни: Вара
(954, 165, 10, 20), -- Лок Модан: Кэт Сэмпсон
(4186, 165, 10, 20), -- Темные берега: Мавралинн
(3552, 165, 10, 20), -- Серебряный бор: Александра Лефевр
(18277, 165, 10, 20), -- Призрачные земли: Кинамиса
(3703, 165, 10, 25), -- Степи: Крульмоо Полная Луна
(5784, 165, 10, 25), -- Степи: Валдор
(3483, 165, 10, 25), -- Степи: Джахан Соколиное Крыло
(3492, 165, 10, 25), -- Степи: Веретеныш
(2697, 165, 15, 25), -- Красногорье: Клайд Рантал
(3967, 165, 18, 30), -- Ясеневый лес: Айндия Душистый Ветер
(3958, 165, 18, 30), -- Ясеневый лес: Лардан
(2698, 165, 20, 30), -- Предгорья Хилсбрада: Джорлж Кандарте
(7869, 165, 30, 40), -- Нагорье Арати: Брумн Заиндевевшее Копыто
(2816, 165, 30, 40), -- Нагорье Арати: Андрод Фадран
(2819, 165, 30, 40), -- Нагорье Арати: Тункк
(8153, 165, 30, 40), -- Пустоши: Нарв Кожемяка
(1385, 165, 30, 45), -- Тернистая долина: Браун
(7871, 165, 30, 45), -- Тернистая долина: Сех'Джиб
(2699, 165, 30, 45), -- Тернистая долина: Риккиз
(7867, 165, 35, 45), -- Бесплодные земли: Торкаф Око Дракона
(984, 165, 35, 45), -- Болото Печали: Тралош
(11874, 165, 35, 45), -- Болото Печали: Масат Т'андр
(11097, 165, 40, 50), -- Внутренние земли: Дракк Крепкорук
(8160, 165, 40, 50), -- Внутренние земли: Ниома
(11098, 165, 40, 50), -- Фералас: Нарана Железная Шкура
(7870, 165, 40, 50), -- Фералас: Кариссия Лунная Охотница
(7852, 165, 40, 50), -- Фералас: Пратт Макгруббен
(7854, 165, 40, 50), -- Фералас: Джангор Быстрый Странник
(7868, 165, 43, 50), -- Тлеющее ущелье: Сара Дубильщица
(7866, 165, 45, 55), -- Азшара: Питер Гален
(12942, 165, 50, 58), -- Западные Чумные земли: Леонард Портер
(12943, 165, 50, 58), -- Западные Чумные земли: Верг Крепкий Клинок
(12956, 165, 55, 60), -- Силитус: Заннок Проткни-Шкуру
(514, 164, 1, 10), -- Элвиннский лес: Кузнец Аргус
(1241, 164, 1, 10), -- Дун Морог: Тогнус Огниво
(17245, 164, 1, 10), -- Остров Лазурной Дымки: Кузнец Калипсо
(3609, 164, 1, 10), -- Тельдрассил: Шаломон
(3174, 164, 1, 10), -- Дуротар: Двукк
(15400, 164, 1, 10), -- Леса Вечной Песни: Аратель Кузня Солнца
(2136, 164, 1, 10), -- Тирисфальские леса: Оливье Дворр
(3077, 164, 1, 10), -- Мулгор: Махнотт Рваная Рана
(491, 164, 10, 20), -- Западный Край: Интендант Льюис
(167, 164, 10, 20), -- Лок Модан: Моран Медношпунт
(6299, 164, 10, 20), -- Темные берега: Дельфрум Кремнебород
(18427, 164, 10, 20), -- Остров Кровавой Дымки: Фазу
(3557, 164, 10, 20), -- Серебряный бор: Гийом Сорю
(17655, 164, 10, 20), -- Призрачные земли: Кузнец Франсиса
(3478, 164, 10, 25), -- Степи: Трауг
(790, 164, 15, 25), -- Красногорье: Карен Тейлор
(4085, 164, 15, 27), -- Когтистые горы: Низзик
(3136, 164, 18, 30), -- Сумеречный лес: Клариса Гнутодрев
(11137, 164, 18, 30), -- Ясеневый лес: За'андер
(6028, 164, 18, 30), -- Ясеневый лес: Буркрум
(1441, 164, 20, 30), -- Болотина: Брак Дарнад
(3543, 164, 20, 30), -- Предгорья Хилсбрада: Роберт Эбишер
(3539, 164, 20, 30), -- Предгорья Хилсбрада: Отт
(9551, 164, 25, 35), -- Тысяча Игл: Старн
(1471, 164, 30, 40), -- Нагорье Арати: Джаннос Неуступ
(2821, 164, 30, 40), -- Нагорье Арати: Кеена
(1322, 164, 30, 40), -- Пустоши: Макстон Штранг
(8878, 164, 30, 40), -- Пустоши: Мууран
(2836, 164, 30, 45), -- Тернистая долина: Брикк Мастерец
(8176, 164, 35, 45), -- Болото Печали: Гхарраш
(9179, 164, 35, 45), -- Бесплодные земли: Джаззрик
(4888, 164, 35, 45), -- Пылевые топи: Мария Хольдстон
(4884, 164, 35, 45), -- Пылевые топи: Злург
(5411, 164, 40, 50), -- Танарис: Кринкель Сталлер
(8161, 164, 40, 50), -- Внутренние земли: Харгган
(14737, 164, 40, 50), -- Внутренние земли: Кузнец Углежог
(7947, 164, 40, 50), -- Фералас: Вивианна
(8145, 164, 40, 50), -- Фералас: Шиендра Высокая Трава
(14624, 164, 43, 50), -- Тлеющее ущелье: Мастер-кузнец Закалон
(10361, 164, 45, 55), -- Азшара: Груул Черный Клинок
(5508, 164, 45, 55), -- Выжженные земли: Штрумнер Кремнепят
(3000, 164, 48, 55), -- Кратер Ун'Горо: Таратор
(15315, 164, 48, 55), -- Оскверненный лес: Майлина Холодная Луна
(10379, 164, 48, 55), -- Оскверненный лес: Альтсоба Тотем Ярости
(1296, 164, 50, 58), -- Пылающие степи: Фелдер Стовер
(11184, 164, 53, 60), -- Зимние Ключи: Виззрак
(16376, 164, 53, 60), -- Восточные Чумные земли: Ремесленник Вильгельм
(15176, 164, 55, 60); -- Силитус: Варгус
DELETE v FROM `npc_vendor` v JOIN `ap_tmp_seller` s ON s.`entry` = v.`entry` JOIN `ap_tmp_plan` p ON p.`book` = v.`item` AND p.`skill` = s.`skill` AND p.`level` BETWEEN s.`level_min` AND s.`level_max`;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, p.`book`, 0, 0, 0, 0 FROM `ap_tmp_seller` s JOIN `ap_tmp_plan` p ON p.`skill` = s.`skill` AND p.`level` BETWEEN s.`level_min` AND s.`level_max`;
DROP TEMPORARY TABLE `ap_tmp_seller`;
DROP TEMPORARY TABLE `ap_tmp_plan`;
