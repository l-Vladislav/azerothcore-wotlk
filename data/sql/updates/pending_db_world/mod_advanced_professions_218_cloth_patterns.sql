-- Игровые выкройки портного заменяются книгами эскизов и чертежами верстака, книги без источника - у торговцев зон (#386)
-- Выкройка игры, книга или чертёж, требуемый уровень у торговцев зон (0 - зонам не передаётся).
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_plan`;
CREATE TEMPORARY TABLE `ap_tmp_plan` (`plan` int unsigned PRIMARY KEY, `book` int unsigned, `level` int unsigned, `comment` varchar(255), KEY (`book`));
INSERT INTO `ap_tmp_plan` VALUES
(2598, 197368, 5, 'Recipe: Red Linen Robe'),
(6270, 197375, 7, 'Recipe: Blue Linen Vest'),
(6271, 197374, 7, 'Recipe: Red Linen Vest'),
(6272, 197379, 9, 'Recipe: Blue Linen Robe'),
(4345, 197663, 15, 'Recipe: Red Woolen Boots'),
(6274, 197387, 15, 'Recipe: Blue Overalls'),
(2601, 197388, 16, 'Recipe: Gray Woolen Robe'),
(4346, 198815, 16, 'Recipe: Heavy Woolen Cloak'),
(10316, 197578, 17, 'Recipe: Colorful Kilt'),
(6275, 198718, 18, 'Recipe: Greater Adept''s Robe'),
(4348, 197822, 20, 'Recipe: Phoenix Gloves'),
(4349, 197579, 20, 'Recipe: Phoenix Pants'),
(4350, 197672, 23, 'Recipe: Spider Silk Slippers'),
(7092, 197827, 24, 'Recipe: Hands of Darkness'),
(7114, 197826, 24, 'Recipe: Azure Silk Gloves'),
(5773, 198728, 25, 'Recipe: Robes of Arcana'),
(7091, 197828, 25, 'Recipe: Truefaith Gloves'),
(7090, 197398, 28, 'Recipe: Green Silk Armor'),
(14630, 197328, 28, 'Recipe: Enchanter''s Cowl'),
(4351, 197330, 29, 'Recipe: Shadow Hood'),
(4352, 197677, 30, 'Recipe: Boots of the Enchanter'),
(7089, 198957, 30, 'Recipe: Azure Silk Cloak'),
(4353, 197500, 31, 'Recipe: Spider Belt'),
(7087, 198959, 31, 'Recipe: Crimson Silk Cloak'),
(7084, 197282, 33, 'Recipe: Crimson Silk Shoulders'),
(7085, 197283, 33, 'Recipe: Azure Shoulders'),
(7086, 197503, 34, 'Recipe: Earthen Silk Belt'),
(4355, 199043, 35, 'Recipe: Icy Cloak'),
(4356, 198096, 35, 'Recipe: Star Belt'),
(7088, 198742, 36, 'Recipe: Crimson Silk Robe'),
(10300, 198354, 38, 'Recipe: Red Mageweave Vest'),
(10301, 197899, 38, 'Recipe: White Bandit Mask'),
(10302, 198180, 38, 'Recipe: Red Mageweave Pants'),
(10312, 198535, 40, 'Recipe: Red Mageweave Gloves'),
(10315, 198013, 42, 'Recipe: Red Mageweave Shoulders'),
(10318, 197911, 43, 'Recipe: Admiral''s Hat'),
(10320, 197913, 43, 'Recipe: Red Mageweave Headband'),
(10463, 197914, 44, 'Recipe: Shadoweave Mask'),
(14466, 198366, 46, 'Recipe: Frostweave Tunic'),
(14467, 198365, 46, 'Recipe: Frostweave Robe'),
(14469, 198368, 47, 'Recipe: Runecloth Robe'),
(14470, 198367, 47, 'Recipe: Runecloth Tunic'),
(14474, 198541, 47, 'Recipe: Frostweave Gloves'),
(14472, 199159, 48, 'Recipe: Runecloth Cloak'),
(14478, 198371, 49, 'Recipe: Brightcloth Robe'),
(14479, 198544, 49, 'Recipe: Brightcloth Gloves'),
(14481, 198546, 50, 'Recipe: Runecloth Gloves'),
(14483, 198188, 50, 'Recipe: Felcloth Pants'),
(14484, 199164, 50, 'Recipe: Brightcloth Cloak'),
(14488, 198638, 51, 'Recipe: Runecloth Boots'),
(14489, 198190, 51, 'Recipe: Frostweave Pants'),
(14491, 198193, 52, 'Recipe: Runecloth Pants'),
(14492, 198641, 52, 'Recipe: Felcloth Boots'),
(14494, 198194, 53, 'Recipe: Brightcloth Pants'),
(14496, 197923, 53, 'Recipe: Felcloth Hood'),
(14497, 198195, 53, 'Recipe: Mooncloth Leggings'),
(14498, 197925, 54, 'Recipe: Runecloth Headband'),
(14501, 198382, 55, 'Recipe: Mooncloth Vest'),
(14504, 198022, 56, 'Recipe: Runecloth Shoulders'),
(14506, 198387, 56, 'Recipe: Felcloth Robe'),
(14507, 198023, 56, 'Recipe: Mooncloth Shoulders'),
(18487, 198388, 56, 'Recipe: Mooncloth Robe'),
(14508, 198025, 57, 'Recipe: Felcloth Shoulders'),
(14509, 197928, 57, 'Recipe: Mooncloth Circlet'),
(4292, 190357, 0, 'Recipe: Green Woolen Bag'),
(4347, 190414, 0, 'Recipe: Reinforced Woolen Shoulders'),
(4354, 190390, 0, 'Recipe: Rich Purple Silk Shirt'),
(5771, 190356, 0, 'Recipe: Red Linen Bag'),
(5772, 190359, 0, 'Recipe: Red Woolen Bag'),
(5774, 190361, 0, 'Recipe: Green Silk Pack'),
(5775, 190362, 0, 'Recipe: Black Silk Pack'),
(6390, 190383, 0, 'Recipe: Stylish Blue Shirt'),
(6391, 190384, 0, 'Recipe: Stylish Green Shirt'),
(6401, 190386, 0, 'Recipe: Dark Silk Shirt'),
(10311, 190393, 0, 'Recipe: Orange Martial Shirt'),
(10314, 190396, 0, 'Recipe: Lavender Mageweave Shirt'),
(10317, 190397, 0, 'Recipe: Pink Mageweave Shirt'),
(10321, 190392, 0, 'Recipe: Tuxedo Shirt'),
(10323, 190420, 0, 'Recipe: Tuxedo Pants'),
(10325, 190421, 0, 'Recipe: White Wedding Dress'),
(10326, 190419, 0, 'Recipe: Tuxedo Jacket'),
(10728, 190391, 0, 'Recipe: Black Swashbuckler''s Shirt'),
(14468, 190365, 0, 'Recipe: Runecloth Bag'),
(14471, 198369, 0, 'Recipe: Cindercloth Vest'),
(14473, 198105, 0, 'Recipe: Ghostweave Belt'),
(14476, 198543, 0, 'Recipe: Cindercloth Gloves'),
(14477, 198545, 0, 'Recipe: Ghostweave Gloves'),
(14480, 198374, 0, 'Recipe: Ghostweave Vest'),
(14482, 199163, 0, 'Recipe: Cindercloth Cloak'),
(14485, 198189, 0, 'Recipe: Wizardweave Leggings'),
(14486, 199165, 0, 'Recipe: Cloak of Fire'),
(14490, 198191, 0, 'Recipe: Cindercloth Pants'),
(14493, 198377, 0, 'Recipe: Robe of Winter Night'),
(14495, 198196, 0, 'Recipe: Ghostweave Pants'),
(14499, 190366, 0, 'Recipe: Mooncloth Bag'),
(14500, 198381, 0, 'Recipe: Wizardweave Robe'),
(14505, 197927, 0, 'Recipe: Wizardweave Turban'),
(14510, 190367, 0, 'Recipe: Bottomless Bag'),
(14511, 198550, 0, 'Recipe: Gloves of Spell Mastery'),
(14512, 198391, 0, 'Recipe: Truefaith Vestments'),
(14513, 198389, 0, 'Recipe: Robe of the Archmage'),
(14514, 198390, 0, 'Recipe: Robe of the Void'),
(14627, 190385, 0, 'Recipe: Bright Yellow Shirt'),
(17017, 198024, 0, 'Recipe: Flarecore Mantle'),
(17018, 198552, 0, 'Recipe: Flarecore Gloves'),
(17724, 190394, 0, 'Recipe: Green Holiday Shirt'),
(18265, 198286, 0, 'Recipe: Flarecore Wraps'),
(18414, 198111, 0, 'Recipe: Belt of the Archmage'),
(18415, 198553, 0, 'Recipe: Felcloth Gloves'),
(18416, 198554, 0, 'Recipe: Inferno Gloves'),
(18417, 198555, 0, 'Recipe: Mooncloth Gloves'),
(18418, 199175, 0, 'Recipe: Cloak of Warding'),
(19215, 198108, 0, 'Recipe: Wisdom of the Timbermaw'),
(19216, 198643, 0, 'Recipe: Argent Boots'),
(19217, 198028, 0, 'Recipe: Argent Shoulders'),
(19218, 198027, 0, 'Recipe: Mantle of the Timbermaw'),
(19219, 198396, 0, 'Recipe: Flarecore Robe'),
(19220, 198203, 0, 'Recipe: Flarecore Leggings'),
(19764, 198395, 0, 'Recipe: Bloodvine Vest'),
(19765, 198201, 0, 'Recipe: Bloodvine Leggings'),
(19766, 198648, 0, 'Recipe: Bloodvine Boots'),
(20546, 198200, 0, 'Recipe: Runed Stygian Leggings'),
(20547, 198647, 0, 'Recipe: Runed Stygian Boots'),
(20548, 198112, 0, 'Recipe: Runed Stygian Belt'),
(21358, 190368, 0, 'Recipe: Soul Pouch'),
(21371, 190370, 0, 'Recipe: Core Felcloth Bag'),
(21722, 190424, 0, 'Recipe: Festival Dress'),
(21723, 190425, 0, 'Recipe: Festival Suit'),
(22307, 190373, 0, 'Recipe: Enchanted Mageweave Pouch'),
(22308, 190374, 0, 'Recipe: Enchanted Runecloth Bag'),
(22309, 190375, 0, 'Recipe: Big Bag of Enchantment'),
(22310, 190371, 0, 'Recipe: Cenarion Herb Bag'),
(22312, 190372, 0, 'Recipe: Satchel of Cenarius'),
(22683, 199182, 0, 'Recipe: Gaea''s Embrace'),
(22772, 198029, 0, 'Recipe: Sylvan Shoulders'),
(22773, 197933, 0, 'Recipe: Sylvan Crown'),
(22774, 198397, 0, 'Recipe: Sylvan Vest'),
(37915, 190423, 0, 'Recipe: Dress Shoes'),
(44916, 190424, 0, 'Recipe: Festival Dress'),
(44917, 190425, 0, 'Recipe: Festival Suit');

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

-- Условие игрового навыка к книгам не относится.
DELETE c FROM `conditions` c JOIN `ap_tmp_plan` p ON p.`plan` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` IN (1, 4, 5, 10) AND c.`ConditionTypeOrReference` = 7 AND c.`ConditionValue1` = 197;

-- Торговцы: книга вместо выкройки, запас и требование к репутации сохраняются.
DELETE v FROM `npc_vendor` v JOIN `ap_tmp_plan` p ON p.`plan` = v.`item`
JOIN `npc_vendor` w ON w.`entry` = v.`entry` AND w.`item` = p.`book` AND w.`ExtendedCost` = v.`ExtendedCost`;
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
WHERE i.`RequiredReputationFaction` > 0;

-- Награды заданий.
UPDATE `quest_template` t JOIN `ap_tmp_plan` p ON p.`plan` = t.`RewardItem1` SET t.`RewardItem1` = p.`book`;
UPDATE `quest_template` t JOIN `ap_tmp_plan` p ON p.`plan` = t.`RewardChoiceItemID1` SET t.`RewardChoiceItemID1` = p.`book`;
UPDATE `quest_template` t JOIN `ap_tmp_plan` p ON p.`plan` = t.`RewardChoiceItemID2` SET t.`RewardChoiceItemID2` = p.`book`;

-- Книги торговцев зон: книги выкроек и книги без источника, требуемый уровень изделия.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book`;
CREATE TEMPORARY TABLE `ap_tmp_book` (`book` int unsigned PRIMARY KEY, `level` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_book` SELECT `book`, `level`, `comment` FROM `ap_tmp_plan` WHERE `level` > 0;
INSERT INTO `ap_tmp_book` VALUES
(197369, 5, 'Recipe: Brown Linen Robe'),
(197370, 5, 'Recipe: White Linen Robe'),
(197378, 9, 'Recipe: Barbaric Linen Vest'),
(197568, 9, 'Recipe: Handstitched Linen Britches'),
(197658, 11, 'Recipe: Soft-soled Linen Boots'),
(197812, 12, 'Recipe: Heavy Woolen Gloves'),
(197384, 13, 'Recipe: Green Woolen Robe'),
(197662, 14, 'Recipe: Woolen Boots'),
(198812, 14, 'Recipe: Pearl-clasped Cloak'),
(197576, 17, 'Recipe: Heavy Woolen Pants'),
(197670, 20, 'Recipe: Spidersilk Boots'),
(197823, 21, 'Recipe: Gloves of Meditation'),
(198726, 22, 'Recipe: Lesser Wizard''s Robe'),
(197583, 23, 'Recipe: Azure Silk Pants'),
(197673, 23, 'Recipe: Boots of Darkness'),
(197326, 25, 'Recipe: Green Tinted Goggles'),
(197396, 25, 'Recipe: Azure Silk Vest'),
(197400, 29, 'Recipe: Earthen Vest'),
(197332, 30, 'Recipe: Bright-Eye Goggles'),
(197498, 30, 'Recipe: Azure Silk Belt'),
(197499, 30, 'Recipe: Crimson Silk Belt'),
(197280, 31, 'Recipe: Green Silken Shoulders'),
(197336, 32, 'Recipe: Craftsman''s Monocle'),
(198947, 32, 'Recipe: Long Silken Cloak'),
(198737, 33, 'Recipe: Robe of Power'),
(197894, 36, 'Recipe: Fire Goggles'),
(197895, 36, 'Recipe: Goblin Construction Helmet'),
(198177, 36, 'Recipe: Black Mageweave Leggings'),
(198353, 36, 'Recipe: Black Mageweave Vest'),
(197897, 37, 'Recipe: Gnomish Goggles'),
(198178, 37, 'Recipe: Shadoweave Pants'),
(198530, 37, 'Recipe: Crimson Silk Gloves'),
(198743, 37, 'Recipe: Black Mageweave Robe'),
(197900, 38, 'Recipe: Spellpower Goggles Xtreme'),
(198532, 38, 'Recipe: Black Mageweave Gloves'),
(198744, 38, 'Recipe: Shadoweave Robe'),
(197902, 39, 'Recipe: Catseye Ultra Goggles'),
(198181, 39, 'Recipe: Stormcloth Pants'),
(198533, 39, 'Recipe: Stormcloth Gloves'),
(198356, 40, 'Recipe: Stormcloth Vest'),
(198357, 40, 'Recipe: Dreamweave Vest'),
(198536, 40, 'Recipe: Dreamweave Gloves'),
(198537, 40, 'Recipe: Shadoweave Gloves'),
(198628, 40, 'Recipe: Goblin Rocket Boots'),
(198629, 40, 'Recipe: Gnomish Rocket Boots'),
(198746, 40, 'Recipe: Cindercloth Robe'),
(199051, 40, 'Recipe: Parachute Cloak'),
(197903, 41, 'Recipe: Black Mageweave Headband'),
(197904, 41, 'Recipe: Rose Colored Goggles'),
(197905, 41, 'Recipe: Deepdive Helmet'),
(198011, 41, 'Recipe: Black Mageweave Shoulders'),
(197907, 42, 'Recipe: Goblin Rocket Helmet'),
(197908, 42, 'Recipe: Gnomish Mind Control Cap'),
(198012, 42, 'Recipe: Shadoweave Shoulders'),
(197912, 43, 'Recipe: Stormcloth Headband'),
(198632, 43, 'Recipe: Shadoweave Boots'),
(197962, 44, 'Recipe: Green Lens of the Whale'),
(197963, 44, 'Recipe: Green Lens of the Eagle'),
(197964, 44, 'Recipe: Green Lens of the Owl'),
(198015, 44, 'Recipe: Stormcloth Shoulders'),
(198634, 44, 'Recipe: Cindercloth Boots'),
(197915, 45, 'Recipe: Dreamweave Circlet'),
(198635, 45, 'Recipe: Stormcloth Boots'),
(198102, 46, 'Recipe: Runecloth Belt'),
(197918, 49, 'Recipe: Spellpower Goggles Xtreme Plus'),
(198639, 51, 'Recipe: Mooncloth Boots'),
(197924, 53, 'Recipe: Master Engineer''s Goggles'),
(197931, 60, 'Recipe: Bloodvine Goggles'),
(197934, 60, 'Recipe: Power Amplification Goggles');

-- Торговцы зон: диапазон уровней зоны.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY, `level_min` int unsigned, `level_max` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(1103, 1, 10), -- Элвиннский лес: Элдрин
(66, 1, 10), -- Элвиннский лес: Таринн Боуден
(1691, 1, 10), -- Дун Морог: Крег Бильмн
(3614, 1, 10), -- Тельдрассил: Наррет Тенистая Роща
(17487, 1, 10), -- Остров Лазурной Дымки: Эрин Келли
(17490, 1, 10), -- Остров Лазурной Дымки: Эрг из племени Тихвой
(3168, 1, 10), -- Дуротар: Флакк
(3081, 1, 10), -- Мулгор: Вунна Темная Грива
(3523, 1, 10), -- Тирисфальские леса: Боуэн Брисбойс
(2118, 1, 10), -- Тирисфальские леса: Эбигейл Шиль
(16366, 1, 10), -- Леса Вечной Песни: Портниха Янтарина
(16261, 1, 10), -- Леса Вечной Песни: Сатиэль
(843, 10, 20), -- Западный Край: Джина Макгрегор
(1474, 10, 20), -- Лок Модан: Ранн Пламепряд
(4193, 10, 20), -- Темные берега: Грондаль Лунный Бриз
(4189, 10, 20), -- Темные берега: Вальдарон
(18427, 10, 20), -- Остров Кровавой Дымки: Фазу
(3556, 10, 20), -- Серебряный бор: Эндрю Гилберт
(18426, 10, 20), -- Призрачные земли: Тереллия
(3484, 10, 25), -- Степи: Кил'хала
(3704, 10, 25), -- Степи: Махани
(3485, 10, 25), -- Степи: Ракх
(5944, 10, 25), -- Степи: Йонада
(3499, 10, 25), -- Степи: Раник
(3091, 15, 25), -- Красногорье: Франклин Хамар
(3096, 15, 25), -- Красногорье: Пленный слуга Азоры
(12043, 15, 27), -- Когтистые горы: Кульвия
(1672, 18, 30), -- Сумеречный лес: Логан Эва
(2668, 18, 30), -- Сумеречный лес: Даниэлла Рваношов
(3954, 18, 30), -- Ясеневый лес: Дальрия
(1454, 20, 30), -- Болотина: Дженнабик Мелкостежка
(2399, 20, 30), -- Предгорья Хилсбрада: Дэрил Стак
(2394, 20, 30), -- Предгорья Хилсбрада: Маллен Свейн
(2381, 20, 30), -- Предгорья Хилсбрада: Мика Янс
(4877, 25, 35), -- Тысяча Игл: Джандия
(6574, 30, 40), -- Нагорье Арати: Джун'ха
(12028, 30, 40), -- Пустоши: Лах'Махвани
(2627, 30, 45), -- Тернистая долина: Грарник Ладноскрой
(2670, 30, 45), -- Тернистая долина: Зиск Ладноскрой
(2672, 30, 45), -- Тернистая долина: Трусишка Кросби
(1148, 30, 45), -- Тернистая долина: Неррист
(989, 35, 45), -- Болото Печали: Баналаш
(11052, 35, 45), -- Пылевые топи: Тимоти Уортингтон
(4897, 35, 45), -- Пылевые топи: Еления Ольден
(6567, 35, 45), -- Пылевые топи: Гхок'ка
(6568, 40, 50), -- Танарис: Визглик
(12958, 40, 50), -- Внутренние земли: Гиджет Свистопулька
(6576, 40, 50), -- Фералас: Бриенна Мерцание Звезд
(12959, 48, 55), -- Кратер Ун'Горо: Нергал
(2803, 48, 55), -- Оскверненный лес: Малиген
(2806, 48, 55), -- Оскверненный лес: Тюкн
(11189, 53, 60), -- Зимние Ключи: Кийя
(12941, 53, 60), -- Восточные Чумные земли: Джез Фарлен
(7940, 55, 60), -- Лунная поляна: Дарналл
(15179, 55, 60); -- Силитус: Мишта
DELETE v FROM `npc_vendor` v JOIN `ap_tmp_seller` s ON s.`entry` = v.`entry` JOIN `ap_tmp_book` b ON b.`book` = v.`item` AND b.`level` BETWEEN s.`level_min` AND s.`level_max`;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, b.`book`, 0, 0, 0, 0 FROM `ap_tmp_seller` s JOIN `ap_tmp_book` b ON b.`level` BETWEEN s.`level_min` AND s.`level_max`;
DROP TEMPORARY TABLE `ap_tmp_seller`;
DROP TEMPORARY TABLE `ap_tmp_book`;
DROP TEMPORARY TABLE `ap_tmp_plan`;
