-- Чертежи инженера: бывшие учителя инженерного дела, торговцы зон и сундуки (#404)
-- Учителя инженерного дела классических зон становятся торговцами чертежей.
UPDATE `creature_template` SET `npcflag` = (`npcflag` & ~80) | 128, `subname` = 'Blueprints' WHERE `entry` IN (1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 7406, 7944, 8126, 8736, 8738, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 16667, 16726, 17222);
UPDATE `creature_template_locale` SET `Title` = 'Чертежи' WHERE `locale` = 'ruRU' AND `entry` IN (1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 7406, 7944, 8126, 8736, 8738, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 16667, 16726, 17222);
DELETE FROM `creature_default_trainer` WHERE `CreatureId` IN (1676, 1702, 2857, 3290, 3412, 3494, 4586, 5174, 5518, 7406, 7944, 8126, 8736, 8738, 10993, 11017, 11025, 11026, 11028, 11029, 11031, 11037, 16667, 16726, 17222);
DELETE FROM `gossip_menu_option` WHERE `OptionID` = 0 AND `MenuID` IN (1465, 1467, 1468, 1469, 4135, 4136, 4137, 4138, 4139, 4140, 4142, 4143, 4144, 4145, 4146, 4147, 4148, 4149, 4150, 4151, 4152, 7383, 8656, 8867);
DELETE FROM `gossip_menu_option_locale` WHERE `OptionID` = 0 AND `MenuID` IN (1465, 1467, 1468, 1469, 4135, 4136, 4137, 4138, 4139, 4140, 4142, 4143, 4144, 4145, 4146, 4147, 4148, 4149, 4150, 4151, 4152, 7383, 8656, 8867);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceEntry` = 0 AND `ConditionTypeOrReference` = 7 AND `ConditionValue1` = 202
  AND `SourceGroup` IN (1465, 1467, 1468, 1469, 4135, 4136, 4137, 4138, 4139, 4140, 4142, 4143, 4144, 4145, 4146, 4147, 4148, 4149, 4150, 4151, 4152, 7383, 8656, 8867);
DELETE FROM `gossip_menu_option` WHERE `OptionID` = 1 AND `MenuID` IN (1465, 1467, 1468, 1469, 4135, 4136, 4137, 4138, 4139, 4140, 4142, 4143, 4144, 4145, 4146, 4147, 4148, 4149, 4150, 4151, 4152, 8656, 8867);
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcFlag`) VALUES
(1465, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(1467, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(1468, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(1469, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4135, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4136, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4137, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4138, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4139, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4140, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4142, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4143, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4144, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4145, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4146, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4147, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4148, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4149, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4150, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4151, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4152, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(8656, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(8867, 1, 1, 'I want to browse your goods.', 3370, 3, 128);

-- Чертежи: навык рецепта, 1 - продают только бывшие учителя начальных уровней.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `skill` int unsigned, `trainer_only` tinyint unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190453, 0, 1, 'Recipe: Rough Blasting Powder'),
(190454, 50, 0, 'Recipe: Coarse Blasting Powder'),
(190455, 75, 0, 'Recipe: Heavy Blasting Powder'),
(190456, 100, 0, 'Recipe: Solid Blasting Powder'),
(190457, 150, 0, 'Recipe: Dense Blasting Powder'),
(190458, 0, 0, 'Recipe: Handful of Copper Bolts'),
(190459, 25, 0, 'Recipe: Copper Tube'),
(190460, 25, 0, 'Recipe: Copper Modulator'),
(190461, 50, 0, 'Recipe: Silver Contact'),
(190462, 75, 0, 'Recipe: Bronze Tube'),
(190463, 75, 0, 'Recipe: Whirring Bronze Gizmo'),
(190464, 100, 0, 'Recipe: Fused Wiring'),
(190465, 100, 0, 'Recipe: Bronze Framework'),
(190466, 100, 0, 'Recipe: Gold Power Core'),
(190467, 100, 0, 'Recipe: Iron Strut'),
(190468, 100, 0, 'Recipe: Gyrochronatom'),
(190469, 100, 0, 'Recipe: Gyromatic Micro-Adjustor'),
(190470, 125, 0, 'Recipe: Mithril Tube'),
(190471, 125, 0, 'Recipe: Thorium Tube'),
(190472, 125, 0, 'Recipe: Unstable Trigger'),
(190473, 125, 0, 'Recipe: Inlaid Mithril Cylinder'),
(190474, 125, 0, 'Recipe: Goblin Rocket Fuel'),
(190475, 125, 0, 'Recipe: Mithril Casing'),
(190476, 150, 0, 'Recipe: Truesilver Transformer'),
(190477, 175, 0, 'Recipe: Thorium Widget'),
(190478, 175, 0, 'Recipe: Delicate Arcanite Converter'),
(190479, 25, 1, 'Recipe: Crafted Light Shot'),
(190480, 50, 0, 'Recipe: Crafted Heavy Shot'),
(190481, 100, 0, 'Recipe: Crafted Solid Shot'),
(190482, 125, 0, 'Recipe: Hi-Impact Mithril Slugs'),
(190483, 150, 0, 'Recipe: Mithril Gyro-Shot'),
(190484, 175, 0, 'Recipe: Thorium Shells'),
(190485, 25, 1, 'Recipe: Rough Dynamite'),
(190486, 25, 0, 'Recipe: Rough Copper Bomb'),
(190487, 50, 0, 'Recipe: Coarse Dynamite'),
(190488, 50, 0, 'Recipe: Small Seaforium Charge'),
(190489, 75, 0, 'Recipe: Ez-Thro Dynamite'),
(190490, 100, 0, 'Recipe: Large Copper Bomb'),
(190491, 100, 0, 'Recipe: Small Bronze Bomb'),
(190492, 100, 0, 'Recipe: Heavy Dynamite'),
(190493, 100, 0, 'Recipe: Explosive Sheep'),
(190494, 100, 0, 'Recipe: Big Bronze Bomb'),
(190495, 100, 0, 'Recipe: Iron Grenade'),
(190496, 100, 0, 'Recipe: Solid Dynamite'),
(190497, 125, 0, 'Recipe: Flash Bomb'),
(190498, 125, 0, 'Recipe: Goblin Land Mine'),
(190499, 125, 0, 'Recipe: Large Seaforium Charge'),
(190500, 125, 0, 'Recipe: Ez-Thro Dynamite II'),
(190501, 125, 0, 'Recipe: Goblin Sapper Charge'),
(190502, 125, 0, 'Recipe: Big Iron Bomb'),
(190503, 125, 0, 'Recipe: Mithril Frag Bomb'),
(190504, 125, 0, 'Recipe: Goblin "Boom" Box'),
(190505, 150, 0, 'Recipe: The Big One'),
(190506, 150, 0, 'Recipe: Dense Dynamite'),
(190507, 150, 0, 'Recipe: Hi-Explosive Bomb'),
(190508, 175, 0, 'Recipe: Thorium Grenade'),
(190509, 175, 0, 'Recipe: Powerful Seaforium Charge'),
(190511, 175, 0, 'Recipe: Arcane Bomb'),
(190512, 25, 0, 'Recipe: Arclight Spanner'),
(190513, 50, 0, 'Recipe: Target Dummy'),
(190514, 50, 0, 'Recipe: Practice Lock'),
(190516, 100, 0, 'Recipe: Ornate Spyglass'),
(190517, 100, 0, 'Recipe: Aquadynamic Fish Attractor'),
(190518, 100, 0, 'Recipe: Ice Deflector'),
(190520, 100, 0, 'Recipe: Portable Bronze Mortar'),
(190521, 100, 0, 'Recipe: Compact Harvest Reaper Kit'),
(190522, 125, 0, 'Recipe: Advanced Target Dummy'),
(190524, 125, 0, 'Recipe: Mechanical Repair Kit'),
(190525, 125, 0, 'Recipe: Mobile Alarm'),
(190526, 150, 0, 'Recipe: Salt Shaker'),
(190530, 175, 0, 'Recipe: Masterwork Target Dummy'),
(190532, 175, 0, 'Recipe: Field Repair Bot 74A'),
(190533, 50, 0, 'Recipe: Mechanical Squirrel Box'),
(190536, 175, 0, 'Recipe: Lifelike Mechanical Toad'),
(190537, 175, 0, 'Recipe: Tranquil Mechanical Yeti'),
(190541, 50, 0, 'Recipe: Blue Firework'),
(190542, 50, 0, 'Recipe: Green Firework'),
(190543, 50, 0, 'Recipe: Red Firework'),
(190552, 150, 0, 'Recipe: Snake Burst Firework'),
(190556, 25, 0, 'Recipe: Crude Scope'),
(190557, 75, 0, 'Recipe: Standard Scope'),
(190558, 125, 0, 'Recipe: Accurate Scope'),
(190559, 125, 0, 'Recipe: Deadly Scope'),
(190560, 150, 0, 'Recipe: Sniper Scope'),
(190562, 75, 0, 'Recipe: Gnomish Universal Remote'),
(190563, 100, 0, 'Recipe: Minor Recombobulator'),
(190564, 100, 0, 'Recipe: Goblin Jumper Cables'),
(190565, 125, 0, 'Recipe: Mechanical Dragonling'),
(190566, 125, 0, 'Recipe: Gnomish Cloaking Device'),
(190567, 125, 0, 'Recipe: Goblin Mortar'),
(190568, 125, 0, 'Recipe: Gnomish Shrink Ray'),
(190569, 125, 0, 'Recipe: Gnomish Net-o-Matic Projector'),
(190570, 150, 0, 'Recipe: Goblin Radio'),
(190571, 150, 0, 'Recipe: Gnomish Ham Radio'),
(190572, 150, 0, 'Recipe: Goblin Bomb Dispenser'),
(190573, 150, 0, 'Recipe: Gnomish Battle Chicken'),
(190574, 150, 0, 'Recipe: Gnomish Death Ray'),
(190575, 150, 0, 'Recipe: Goblin Dragon Gun'),
(190576, 150, 0, 'Recipe: Mithril Mechanical Dragonling'),
(190577, 175, 0, 'Recipe: Gyrofreeze Ice Reflector'),
(190578, 175, 0, 'Recipe: Ultrasafe Transporter: Gadgetzan'),
(190580, 175, 0, 'Recipe: Dimensional Ripper - Everlook'),
(190586, 0, 0, 'Recipe: Copper Rifle'),
(190587, 25, 0, 'Recipe: Copper Musket'),
(190588, 50, 0, 'Recipe: Bronze Rifle'),
(190589, 75, 0, 'Recipe: Bronze Musket'),
(190590, 100, 0, 'Recipe: Iron Musket'),
(190591, 125, 0, 'Recipe: Mithril Rifle'),
(190592, 150, 0, 'Recipe: Mithril Musket'),
(190593, 175, 0, 'Recipe: Thorium Musket'),
(190594, 0, 0, 'Recipe: Copper-Plated Bow'),
(190595, 25, 0, 'Recipe: Reinforced Copper-Plated Bow'),
(190596, 50, 0, 'Recipe: Bronze-Plated Bow'),
(190597, 75, 0, 'Recipe: Reinforced Bronze-Plated Bow'),
(190598, 100, 0, 'Recipe: Iron-Plated Bow'),
(190599, 125, 0, 'Recipe: Steel-Plated Bow'),
(190600, 150, 0, 'Recipe: Mithril-Plated Bow'),
(190601, 175, 0, 'Recipe: Thorium-Plated Bow'),
(190602, 75, 0, 'Recipe: Bronze Crossbow'),
(190603, 100, 0, 'Recipe: Iron Crossbow'),
(190604, 125, 0, 'Recipe: Steel Crossbow'),
(190605, 150, 0, 'Recipe: Mithril Crossbow'),
(190606, 175, 0, 'Recipe: Thorium Crossbow'),
(190607, 50, 0, 'Recipe: Bronze Goggles'),
(190608, 75, 0, 'Recipe: Clockwork Goggles'),
(190609, 100, 0, 'Recipe: Iron Goggles'),
(190610, 125, 0, 'Recipe: Mithril Goggles'),
(190611, 150, 0, 'Recipe: Reinforced Mithril Goggles'),
(190612, 175, 0, 'Recipe: Thorium Goggles');

-- Продавцы: навык рецептов от и до, 1 - бывший учитель.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY, `skill_min` int unsigned, `skill_max` int unsigned, `trainer` tinyint unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(5518, 0, 25, 1), -- Города: Лилиам Шпиндель
(11026, 0, 25, 1), -- Города: Спрайт Прыгозубчик
(5174, 0, 25, 1), -- Города: Пружиннер Шумотор
(7944, 0, 25, 1), -- Города: Мехмастер Замыкалец
(11028, 0, 25, 1), -- Города: Джема Быстросмен
(11029, 0, 25, 1), -- Города: Трикси Быстросмен
(16726, 0, 25, 1), -- Города: Оккиль
(2857, 0, 25, 1), -- Города: Тунд
(3412, 0, 25, 1), -- Города: Ногг
(11017, 0, 25, 1), -- Города: Роксик
(4586, 0, 25, 1), -- Города: Грэхем ван Тален
(11031, 0, 25, 1), -- Города: Франклин Ллойд
(16667, 0, 25, 1), -- Города: Данве
(1250, 0, 25, 0), -- Элвиннский лес: Дрейк Линдгрен
(1702, 0, 25, 1), -- Дун Морог: Бронк Пропойца
(1694, 0, 25, 0), -- Дун Морог: Лослор Рудж
(3608, 0, 25, 0), -- Тельдрассил: Альдия
(17222, 0, 25, 1), -- Остров Лазурной Дымки: Механолог Даэло
(11025, 0, 25, 1), -- Дуротар: Мукдрак
(10993, 0, 25, 1), -- Мулгор: Твизвик Пружинаждак
(2134, 0, 25, 0), -- Тирисфальские леса: Миссис Винтерс
(16260, 0, 25, 0), -- Леса Вечной Песни: Арайна
(8934, 50, 75, 0), -- Западный Край: Кристофер Хьюэн
(3290, 50, 75, 1), -- Лок Модан: Сыщ Жужело
(11037, 50, 75, 1), -- Темные берега: Дженна Лемкенилли
(18811, 50, 75, 0), -- Остров Кровавой Дымки: Мериаад
(2140, 50, 75, 0), -- Серебряный бор: Эдвин Харли
(16187, 50, 75, 0), -- Призрачные земли: Интендант Лимель
(3494, 50, 100, 1), -- Степи: Оловень
(8738, 50, 100, 1), -- Степи: Вазарио Цепесмаз
(3495, 50, 100, 0), -- Степи: Заглушестер
(791, 75, 100, 0), -- Красногорье: Линдси Ашлок
(4086, 75, 100, 0), -- Когтистые горы: Виеникс
(1676, 100, 100, 1), -- Сумеречный лес: Финбус Шестерлязг
(3133, 100, 100, 0), -- Сумеречный лес: Гербель Бульхольм
(3955, 100, 100, 0), -- Ясеневый лес: Шандрина
(1448, 100, 100, 0), -- Болотина: Нил Аллен
(2682, 100, 100, 0), -- Болотина: Фрадд Бынструмент
(3541, 100, 100, 0), -- Предгорья Хилсбрада: Сара Рэйкрофт
(2401, 100, 100, 0), -- Предгорья Хилсбрада: Кайрен Священный Прах
(6730, 100, 125, 0), -- Тысяча Игл: Джинки Дзыньбламбум
(2684, 125, 125, 0), -- Альтеракские горы: Ризз Болтень
(2808, 125, 125, 0), -- Нагорье Арати: Викки Лонсав
(2820, 125, 125, 0), -- Нагорье Арати: Грауд
(12960, 125, 125, 0), -- Пустоши: Кристи Гальванис
(12027, 125, 125, 0), -- Пустоши: Тукк
(7406, 125, 150, 1), -- Тернистая долина: Карлс Пропеллерз
(2685, 125, 150, 0), -- Тернистая долина: Мазк Карабинс
(2687, 125, 150, 0), -- Тернистая долина: Гназ Огнепых
(2908, 150, 150, 0), -- Бесплодные земли: Граул
(4896, 150, 150, 0), -- Пылевые топи: Милла Сердия
(8126, 150, 175, 1), -- Танарис: Никс Шепружин
(8736, 150, 175, 1), -- Танарис: Жужжер Скрепокрыл
(2688, 150, 175, 0), -- Внутренние земли: Руппо Свистопуль
(14637, 150, 175, 0), -- Фералас: Зорбин Дребезгун
(8678, 175, 175, 0), -- Азшара: Джуби Прибамбас
(12959, 175, 175, 0), -- Кратер Ун'Горо: Нергал
(2803, 175, 175, 0), -- Оскверненный лес: Малиген
(2806, 175, 175, 0), -- Оскверненный лес: Тюкн
(9544, 175, 175, 0), -- Пылающие степи: Юка Крутипроб
(11185, 175, 175, 0), -- Зимние Ключи: Ксиззер Шумоболт
(12941, 175, 175, 0), -- Восточные Чумные земли: Джез Фарлен
(12021, 175, 175, 0), -- Лунная поляна: Даолин Летний Лист
(15179, 175, 175, 0); -- Силитус: Мишта

DELETE v FROM `npc_vendor` v JOIN `ap_tmp_seller` s ON s.`entry` = v.`entry` JOIN `ap_tmp_blueprint` b ON b.`item` = v.`item` AND b.`skill` BETWEEN s.`skill_min` AND s.`skill_max`;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, b.`item`, 0, 0, 0, 0
FROM `ap_tmp_seller` s
JOIN `ap_tmp_blueprint` b ON b.`skill` BETWEEN s.`skill_min` AND s.`skill_max` AND b.`trainer_only` <= s.`trainer`;
DROP TEMPORARY TABLE `ap_tmp_seller`;

-- Сундуки: чертежи входят в группы ступеней с равной долей, шанс группы не меняется.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_chest_ref`;
CREATE TEMPORARY TABLE `ap_tmp_chest_ref` (`ref` int unsigned, `skill_min` int unsigned, `skill_max` int unsigned);
INSERT INTO `ap_tmp_chest_ref` VALUES
(1899001, 0, 25),
(1899002, 50, 50),
(1899003, 50, 75),
(1899004, 75, 100),
(1899005, 100, 100),
(1899006, 125, 125),
(1899007, 125, 150),
(1899008, 150, 150),
(1899009, 150, 175),
(1899010, 175, 175),
(1899011, 175, 225);
DELETE l FROM `reference_loot_template` l JOIN `ap_tmp_blueprint` b ON b.`item` = l.`Item` WHERE l.`Entry` BETWEEN 1899001 AND 1899011;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT c.`ref`, b.`item`, 0, 0, 0, 1, 1, 1, 1, b.`comment`
FROM `ap_tmp_chest_ref` c
JOIN `ap_tmp_blueprint` b ON b.`skill` BETWEEN c.`skill_min` AND c.`skill_max` AND b.`trainer_only` = 0;
DROP TEMPORARY TABLE `ap_tmp_chest_ref`;
DROP TEMPORARY TABLE `ap_tmp_blueprint`;
