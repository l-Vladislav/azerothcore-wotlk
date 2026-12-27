-- Чертежи портного: учителя портняжного дела, торговцы зон и сундуки (#386)
-- Учителя портняжного дела продолжают обучать и дополнительно продают чертежи.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 128 WHERE `entry` IN (1103, 1300, 1346, 1703, 2399, 2627, 2855, 3004, 3363, 3484, 3523, 3704, 4159, 4193, 4576, 4578, 5153, 5567, 9584, 11048, 11049, 11050, 11051, 11052, 16640, 16729, 17487);
DELETE FROM `gossip_menu_option` WHERE `OptionID` = 1 AND `MenuID` IN (4261, 4262, 4263, 4264, 4265, 4266, 4267, 4268, 4269, 4270, 4344, 4345, 4347, 4348, 4349, 4350, 4351, 4352, 4353, 4354, 4355, 4356, 4843, 4844, 8519, 8658, 8868);
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcFlag`) VALUES
(4261, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4262, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4263, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4264, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4265, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4266, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4267, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4268, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4269, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4270, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4344, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4345, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4347, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4348, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4349, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4350, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4351, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4352, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4353, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4354, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4355, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4356, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4843, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4844, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(8519, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(8658, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(8868, 1, 1, 'I want to browse your goods.', 3370, 3, 128);

-- Чертежи: навык рецепта.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `skill` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190289, 75, 'Recipe: Hemmed Cloth Shoulderpads'),
(190290, 100, 'Recipe: Quilted Cloth Shoulderpads'),
(190291, 100, 'Recipe: Quilted Cloth Hat'),
(190292, 25, 'Recipe: Handwoven Cloth Tunic'),
(190293, 50, 'Recipe: Fulled Cloth Tunic'),
(190294, 75, 'Recipe: Hemmed Cloth Tunic'),
(190295, 100, 'Recipe: Quilted Cloth Tunic'),
(190296, 0, 'Recipe: Plain Cloth Belt'),
(190297, 50, 'Recipe: Fulled Cloth Belt'),
(190298, 75, 'Recipe: Hemmed Cloth Belt'),
(190299, 100, 'Recipe: Quilted Cloth Belt'),
(190300, 25, 'Recipe: Handwoven Cloth Pants'),
(190301, 50, 'Recipe: Fulled Cloth Pants'),
(190302, 75, 'Recipe: Hemmed Cloth Pants'),
(190303, 100, 'Recipe: Quilted Cloth Pants'),
(190304, 0, 'Recipe: Plain Cloth Boots'),
(190305, 50, 'Recipe: Fulled Cloth Boots'),
(190306, 75, 'Recipe: Hemmed Cloth Boots'),
(190307, 100, 'Recipe: Quilted Cloth Boots'),
(190308, 0, 'Recipe: Plain Cloth Bracers'),
(190309, 50, 'Recipe: Fulled Cloth Bracers'),
(190310, 75, 'Recipe: Hemmed Cloth Bracers'),
(190311, 100, 'Recipe: Quilted Cloth Bracers'),
(190312, 0, 'Recipe: Plain Cloth Gloves'),
(190313, 50, 'Recipe: Fulled Cloth Gloves'),
(190314, 75, 'Recipe: Hemmed Cloth Gloves'),
(190315, 100, 'Recipe: Quilted Cloth Gloves'),
(190316, 125, 'Recipe: Two-Ply Cloth Hat'),
(190317, 150, 'Recipe: Layered Cloth Hat'),
(190318, 175, 'Recipe: Fortified Cloth Hat'),
(190319, 125, 'Recipe: Two-Ply Cloth Shoulderpads'),
(190320, 150, 'Recipe: Layered Cloth Shoulderpads'),
(190321, 175, 'Recipe: Fortified Cloth Shoulderpads'),
(190322, 125, 'Recipe: Two-Ply Cloth Belt'),
(190323, 150, 'Recipe: Layered Cloth Belt'),
(190324, 175, 'Recipe: Fortified Cloth Belt'),
(190325, 125, 'Recipe: Two-Ply Cloth Pants'),
(190326, 150, 'Recipe: Layered Cloth Pants'),
(190327, 175, 'Recipe: Fortified Cloth Pants'),
(190328, 125, 'Recipe: Two-Ply Cloth Bracers'),
(190329, 150, 'Recipe: Layered Cloth Bracers'),
(190330, 175, 'Recipe: Fortified Cloth Bracers'),
(190331, 125, 'Recipe: Two-Ply Cloth Tunic'),
(190332, 150, 'Recipe: Layered Cloth Tunic'),
(190333, 175, 'Recipe: Fortified Cloth Tunic'),
(190334, 125, 'Recipe: Two-Ply Cloth Gloves'),
(190335, 150, 'Recipe: Layered Cloth Gloves'),
(190336, 175, 'Recipe: Fortified Cloth Gloves'),
(190337, 125, 'Recipe: Two-Ply Cloth Boots'),
(190338, 150, 'Recipe: Layered Cloth Boots'),
(190339, 175, 'Recipe: Fortified Cloth Boots'),
(190340, 75, 'Recipe: Hemmed Cloth Robe'),
(190341, 100, 'Recipe: Quilted Cloth Robe'),
(190342, 125, 'Recipe: Two-Ply Cloth Robe'),
(190343, 0, 'Recipe: Plain Cloth Cloak'),
(190344, 25, 'Recipe: Handwoven Cloth Cloak'),
(190345, 50, 'Recipe: Fulled Cloth Cloak'),
(190346, 50, 'Recipe: Fulled Cloth Cape'),
(190347, 75, 'Recipe: Hemmed Cloth Cloak'),
(190348, 75, 'Recipe: Hemmed Cloth Cape'),
(190349, 100, 'Recipe: Quilted Cloth Cloak'),
(190350, 100, 'Recipe: Quilted Cloth Cape'),
(190351, 125, 'Recipe: Two-Ply Cloth Cloak'),
(190352, 125, 'Recipe: Two-Ply Cloth Cape'),
(190353, 150, 'Recipe: Layered Cloth Cloak'),
(190354, 175, 'Recipe: Fortified Cloth Cloak'),
(190355, 0, 'Recipe: Linen Bag'),
(190356, 0, 'Recipe: Red Linen Bag'),
(190357, 50, 'Recipe: Green Woolen Bag'),
(190358, 50, 'Recipe: Woolen Bag'),
(190359, 50, 'Recipe: Red Woolen Bag'),
(190360, 75, 'Recipe: Small Silk Pack'),
(190361, 75, 'Recipe: Green Silk Pack'),
(190362, 75, 'Recipe: Black Silk Pack'),
(190363, 100, 'Recipe: Mageweave Bag'),
(190364, 100, 'Recipe: Red Mageweave Bag'),
(190365, 175, 'Recipe: Runecloth Bag'),
(190366, 175, 'Recipe: Mooncloth Bag'),
(190367, 175, 'Recipe: Bottomless Bag'),
(190368, 175, 'Recipe: Soul Pouch'),
(190369, 175, 'Recipe: Felcloth Bag'),
(190373, 150, 'Recipe: Enchanted Mageweave Pouch'),
(190374, 175, 'Recipe: Enchanted Runecloth Bag'),
(190376, 0, 'Recipe: White Linen Shirt'),
(190377, 0, 'Recipe: Brown Linen Shirt'),
(190378, 25, 'Recipe: Red Linen Shirt'),
(190379, 25, 'Recipe: Blue Linen Shirt'),
(190380, 25, 'Recipe: Green Linen Shirt'),
(190381, 50, 'Recipe: Gray Woolen Shirt'),
(190382, 75, 'Recipe: Stylish Red Shirt'),
(190383, 75, 'Recipe: Stylish Blue Shirt'),
(190384, 75, 'Recipe: Stylish Green Shirt'),
(190385, 100, 'Recipe: Bright Yellow Shirt'),
(190386, 100, 'Recipe: Dark Silk Shirt'),
(190387, 100, 'Recipe: White Swashbuckler''s Shirt'),
(190388, 100, 'Recipe: Formal White Shirt'),
(190389, 100, 'Recipe: Red Swashbuckler''s Shirt'),
(190390, 125, 'Recipe: Rich Purple Silk Shirt'),
(190391, 125, 'Recipe: Black Swashbuckler''s Shirt'),
(190392, 125, 'Recipe: Tuxedo Shirt'),
(190393, 125, 'Recipe: Orange Martial Shirt'),
(190395, 125, 'Recipe: Orange Mageweave Shirt'),
(190396, 150, 'Recipe: Lavender Mageweave Shirt'),
(190397, 150, 'Recipe: Pink Mageweave Shirt'),
(190398, 0, 'Recipe: Linen Cloak'),
(190399, 0, 'Recipe: Simple Linen Pants'),
(190400, 0, 'Recipe: Brown Linen Vest'),
(190401, 25, 'Recipe: Linen Belt'),
(190402, 25, 'Recipe: Simple Linen Boots'),
(190403, 25, 'Recipe: Brown Linen Pants'),
(190404, 25, 'Recipe: Heavy Linen Gloves'),
(190405, 25, 'Recipe: Simple Dress'),
(190406, 25, 'Recipe: Reinforced Linen Cape'),
(190407, 25, 'Recipe: Green Linen Bracers'),
(190408, 25, 'Recipe: Linen Boots'),
(190409, 50, 'Recipe: Simple Kilt'),
(190410, 50, 'Recipe: Woolen Cape'),
(190411, 50, 'Recipe: Green Woolen Vest'),
(190412, 75, 'Recipe: White Woolen Dress'),
(190413, 75, 'Recipe: Double-stitched Woolen Shoulders'),
(190414, 75, 'Recipe: Reinforced Woolen Shoulders'),
(190415, 100, 'Recipe: Azure Silk Hood'),
(190416, 100, 'Recipe: Silk Headband'),
(190417, 125, 'Recipe: Crimson Silk Vest'),
(190418, 125, 'Recipe: Crimson Silk Pantaloons'),
(190419, 100, 'Recipe: Tuxedo Jacket'),
(190420, 100, 'Recipe: Tuxedo Pants'),
(190421, 100, 'Recipe: White Wedding Dress'),
(190422, 150, 'Recipe: Simple Black Dress'),
(190423, 125, 'Recipe: Dress Shoes'),
(190426, 175, 'Recipe: Gordok Ogre Suit');

-- Продавцы: навык рецептов от и до.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY, `skill_min` int unsigned, `skill_max` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(1300, 0, 25), -- Города: Лоуренс Шнайдер
(1346, 0, 25), -- Города: Джорджио Болеро
(9584, 0, 25), -- Города: Джелейна Айроль
(5567, 0, 25), -- Города: Селландус
(1703, 0, 25), -- Города: Утрар Трекс
(5153, 0, 25), -- Города: Джормунд Камнелоб
(11050, 0, 25), -- Города: Трианна
(4159, 0, 25), -- Города: Ме'линн
(16729, 0, 25), -- Города: Рефик
(2855, 0, 25), -- Города: Снанг
(3363, 0, 25), -- Города: Магар
(3004, 0, 25), -- Города: Тепа
(11051, 0, 25), -- Города: Вхан
(4576, 0, 25), -- Города: Джозеф Грегориан
(4578, 0, 25), -- Города: Джозефина Листер
(11048, 0, 25), -- Города: Виктор Уорд
(11049, 0, 25), -- Города: Рианнон Дэвис
(16640, 0, 25), -- Города: Килен Пряжеткач
(1103, 0, 25), -- Элвиннский лес: Элдрин
(66, 0, 25), -- Элвиннский лес: Таринн Боуден
(1691, 0, 25), -- Дун Морог: Крег Бильмн
(3614, 0, 25), -- Тельдрассил: Наррет Тенистая Роща
(17487, 0, 25), -- Остров Лазурной Дымки: Эрин Келли
(17490, 0, 25), -- Остров Лазурной Дымки: Эрг из племени Тихвой
(3168, 0, 25), -- Дуротар: Флакк
(3081, 0, 25), -- Мулгор: Вунна Темная Грива
(3523, 0, 25), -- Тирисфальские леса: Боуэн Брисбойс
(2118, 0, 25), -- Тирисфальские леса: Эбигейл Шиль
(16366, 0, 25), -- Леса Вечной Песни: Портниха Янтарина
(16261, 0, 25), -- Леса Вечной Песни: Сатиэль
(843, 50, 75), -- Западный Край: Джина Макгрегор
(1474, 50, 75), -- Лок Модан: Ранн Пламепряд
(4193, 50, 75), -- Темные берега: Грондаль Лунный Бриз
(4189, 50, 75), -- Темные берега: Вальдарон
(18427, 50, 75), -- Остров Кровавой Дымки: Фазу
(3556, 50, 75), -- Серебряный бор: Эндрю Гилберт
(18426, 50, 75), -- Призрачные земли: Тереллия
(3484, 50, 100), -- Степи: Кил'хала
(3704, 50, 100), -- Степи: Махани
(3485, 50, 100), -- Степи: Ракх
(5944, 50, 100), -- Степи: Йонада
(3499, 50, 100), -- Степи: Раник
(3091, 75, 100), -- Красногорье: Франклин Хамар
(3096, 75, 100), -- Красногорье: Пленный слуга Азоры
(12043, 75, 100), -- Когтистые горы: Кульвия
(1672, 100, 100), -- Сумеречный лес: Логан Эва
(2668, 100, 100), -- Сумеречный лес: Даниэлла Рваношов
(3954, 100, 100), -- Ясеневый лес: Дальрия
(1454, 100, 100), -- Болотина: Дженнабик Мелкостежка
(2399, 100, 100), -- Предгорья Хилсбрада: Дэрил Стак
(2394, 100, 100), -- Предгорья Хилсбрада: Маллен Свейн
(2381, 100, 100), -- Предгорья Хилсбрада: Мика Янс
(4877, 100, 125), -- Тысяча Игл: Джандия
(6574, 125, 125), -- Нагорье Арати: Джун'ха
(12028, 125, 125), -- Пустоши: Лах'Махвани
(2627, 125, 150), -- Тернистая долина: Грарник Ладноскрой
(2670, 125, 150), -- Тернистая долина: Зиск Ладноскрой
(2672, 125, 150), -- Тернистая долина: Трусишка Кросби
(1148, 125, 150), -- Тернистая долина: Неррист
(989, 150, 150), -- Болото Печали: Баналаш
(11052, 150, 150), -- Пылевые топи: Тимоти Уортингтон
(4897, 150, 150), -- Пылевые топи: Еления Ольден
(6567, 150, 150), -- Пылевые топи: Гхок'ка
(6568, 150, 175), -- Танарис: Визглик
(12958, 150, 175), -- Внутренние земли: Гиджет Свистопулька
(6576, 150, 175), -- Фералас: Бриенна Мерцание Звезд
(12959, 175, 175), -- Кратер Ун'Горо: Нергал
(2803, 175, 175), -- Оскверненный лес: Малиген
(2806, 175, 175), -- Оскверненный лес: Тюкн
(11189, 175, 175), -- Зимние Ключи: Кийя
(12941, 175, 175), -- Восточные Чумные земли: Джез Фарлен
(7940, 175, 175), -- Лунная поляна: Дарналл
(15179, 175, 175); -- Силитус: Мишта

DELETE v FROM `npc_vendor` v JOIN `ap_tmp_seller` s ON s.`entry` = v.`entry` JOIN `ap_tmp_blueprint` b ON b.`item` = v.`item` AND b.`skill` BETWEEN s.`skill_min` AND s.`skill_max`;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, b.`item`, 0, 0, 0, 0
FROM `ap_tmp_seller` s
JOIN `ap_tmp_blueprint` b ON b.`skill` BETWEEN s.`skill_min` AND s.`skill_max`;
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
JOIN `ap_tmp_blueprint` b ON b.`skill` BETWEEN c.`skill_min` AND c.`skill_max`;
DROP TEMPORARY TABLE `ap_tmp_chest_ref`;
DROP TEMPORARY TABLE `ap_tmp_blueprint`;
