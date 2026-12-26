-- Чертежи основ: бывшие учителя кузнечного дела, торговцы зон и сундуки (#302)
-- Бывшие учителя кузнечного дела становятся торговцами.
UPDATE `creature_template` SET `npcflag` = (`npcflag` & ~80) | 128, `subname` = 'Blueprints' WHERE `entry` IN (514, 957, 1241, 1383, 2836, 2998, 3136, 3174, 3355, 3478, 3557, 4258, 4596, 4605, 5164, 5511, 6299, 7230, 7231, 7232, 10266, 10276, 10277, 10278, 11146, 11177, 11178, 15400, 16669, 16724, 17245);
UPDATE `creature_template_locale` SET `Title` = 'Чертежи' WHERE `locale` = 'ruRU' AND `entry` IN (514, 957, 1241, 1383, 2836, 2998, 3136, 3174, 3355, 3478, 3557, 4258, 4596, 4605, 5164, 5511, 6299, 7230, 7231, 7232, 10266, 10276, 10277, 10278, 11146, 11177, 11178, 15400, 16669, 16724, 17245);
DELETE FROM `creature_default_trainer` WHERE `CreatureId` IN (514, 957, 1241, 1383, 2836, 2998, 3136, 3174, 3355, 3478, 3557, 4258, 4596, 4605, 5164, 5511, 6299, 7230, 7231, 7232, 10266, 10276, 10277, 10278, 11146, 11177, 11178, 15400, 16669, 16724, 17245);

-- Строка обучения: у продавцов с готовой строкой товаров (7256, 7389) удаляется, у остальных открывает товары.
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (7256, 7389) AND `OptionID` = 0;
DELETE FROM `gossip_menu_option_locale` WHERE `OptionID` = 0 AND `MenuID` IN (7256, 7389, 581, 593, 597, 1012, 1017, 1022, 1041, 1042, 1043, 2741, 2742, 2743, 2744, 2745, 2746, 2747, 2748, 2749, 2750, 2761, 2781, 2782, 2783, 2784, 3201, 3202, 3203, 7494);
UPDATE `gossip_menu_option` SET `OptionIcon` = 1, `OptionText` = 'I want to browse your goods.', `OptionBroadcastTextID` = 3370, `OptionType` = 3, `OptionNpcFlag` = 128
WHERE `OptionID` = 0 AND `MenuID` IN (581, 593, 597, 1012, 1017, 1022, 1041, 1042, 1043, 2741, 2742, 2743, 2744, 2745, 2746, 2747, 2748, 2749, 2750, 2761, 2781, 2782, 2783, 2784, 3201, 3202, 3203, 7494);
-- Товары видны и персонажу без навыка кузнечного дела.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceEntry` = 0 AND `ConditionTypeOrReference` = 7 AND `ConditionValue1` = 164
  AND `SourceGroup` IN (581, 593, 597, 1012, 1017, 1022, 1041, 1042, 1043, 2741, 2742, 2743, 2744, 2745, 2746, 2747, 2748, 2749, 2750, 2761, 2781, 2782, 2783, 2784, 3201, 3202, 3203, 7494);

-- Чертежи: навык основы, класс предмета.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `skill` int unsigned, `item_class` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190000, 0, 2, 'Recipe: Copper sword'),
(190003, 0, 2, 'Recipe: Copper Knife'),
(190004, 25, 2, 'Recipe: Copper Dagger'),
(190005, 50, 2, 'Recipe: Bronze Knife'),
(190006, 75, 2, 'Recipe: Kris'),
(190007, 100, 2, 'Recipe: Iron Kris'),
(190008, 125, 2, 'Recipe: Rondel'),
(190009, 150, 2, 'Recipe: Mithril Dagger'),
(190010, 175, 2, 'Recipe: Thorium Dagger'),
(190011, 50, 2, 'Recipe: Bronze Shortsword'),
(190012, 25, 2, 'Recipe: Copper Shortsword'),
(190013, 75, 2, 'Recipe: Smotts'' Cutlass'),
(190014, 100, 2, 'Recipe: Longsword'),
(190015, 125, 2, 'Recipe: Broadsword'),
(190016, 150, 2, 'Recipe: Falchion'),
(190017, 175, 2, 'Recipe: Ebon Hilt of Marduk'),
(190018, 0, 0, 'Recipe: Rough Grinding Stone'),
(190019, 75, 0, 'Recipe: Coarse Grinding Stone'),
(190020, 125, 0, 'Recipe: Heavy Grinding Stone'),
(190021, 175, 0, 'Recipe: Solid Grinding Stone'),
(190022, 225, 0, 'Recipe: Dense Grinding Stone'),
(190023, 175, 0, 'Recipe: Water Elemental Flux'),
(190024, 175, 0, 'Recipe: Fire Elemental Flux'),
(190025, 175, 0, 'Recipe: Earth Elemental Flux'),
(190026, 175, 0, 'Recipe: Air Elemental Flux'),
(190027, 175, 0, 'Recipe: Empty Elemental Flux'),
(190028, 0, 2, 'Recipe: Copper Hatchet'),
(190029, 25, 2, 'Recipe: Copper Axe'),
(190030, 50, 2, 'Recipe: Hatchet'),
(190031, 75, 2, 'Recipe: Bronze Axe'),
(190032, 100, 2, 'Recipe: Iron Axe'),
(190033, 125, 2, 'Recipe: Crescent Axe'),
(190034, 150, 2, 'Recipe: Francisca'),
(190035, 175, 2, 'Recipe: Thorium Axe'),
(190036, 0, 0, 'Recipe: Rough Forge Hammer'),
(190037, 75, 0, 'Recipe: Bronze Forge Hammer'),
(190038, 125, 0, 'Recipe: Heavy Forge Hammer'),
(190039, 175, 0, 'Recipe: Solid Forge Hammer'),
(190040, 0, 2, 'Recipe: Copper Bludgeon'),
(190041, 25, 2, 'Recipe: Copper Mace'),
(190042, 50, 2, 'Recipe: Hammer'),
(190043, 75, 2, 'Recipe: Bronze Mace'),
(190044, 100, 2, 'Recipe: Iron Mace'),
(190045, 125, 2, 'Recipe: Truncheon'),
(190046, 150, 2, 'Recipe: Morning Star'),
(190047, 175, 2, 'Recipe: Thorium Mace'),
(190048, 75, 2, 'Recipe: Bronze Spear'),
(190049, 100, 2, 'Recipe: Iron Halberd'),
(190050, 125, 2, 'Recipe: Heavy Spear'),
(190051, 150, 2, 'Recipe: Mithril Glaive'),
(190052, 175, 2, 'Recipe: Thorium Halberd'),
(190053, 25, 2, 'Recipe: Copper Claymore'),
(190054, 50, 2, 'Recipe: Claymore'),
(190055, 75, 2, 'Recipe: Bronze Greatsword'),
(190056, 100, 2, 'Recipe: Iron Claymore'),
(190057, 125, 2, 'Recipe: Flamberge'),
(190058, 150, 2, 'Recipe: Zweihander'),
(190059, 175, 2, 'Recipe: Thorium Claymore'),
(190060, 25, 2, 'Recipe: Double-bladed Axe'),
(190061, 50, 2, 'Recipe: Tabar'),
(190062, 75, 2, 'Recipe: Bronze Battle Axe'),
(190063, 100, 2, 'Recipe: Battle Axe'),
(190064, 125, 2, 'Recipe: Bardiche'),
(190065, 150, 2, 'Recipe: Great Axe'),
(190066, 175, 2, 'Recipe: Thorium Greataxe'),
(190067, 25, 2, 'Recipe: Heavy Copper Maul'),
(190068, 50, 2, 'Recipe: Giant Mace'),
(190069, 75, 2, 'Recipe: Bronze Warhammer'),
(190070, 100, 2, 'Recipe: Maul'),
(190071, 125, 2, 'Recipe: War Hammer'),
(190072, 150, 2, 'Recipe: War Maul'),
(190073, 175, 2, 'Recipe: Thorium Maul'),
(190074, 0, 2, 'Recipe: Copper Knuckles'),
(190075, 25, 2, 'Recipe: Copper Claw'),
(190076, 50, 2, 'Recipe: Brass Knuckles'),
(190077, 75, 2, 'Recipe: Bronze Claw'),
(190078, 100, 2, 'Recipe: Heavy Iron Knuckles'),
(190079, 125, 2, 'Recipe: Steel Hand Blade'),
(190080, 150, 2, 'Recipe: Mithril Claw'),
(190081, 175, 2, 'Recipe: Thorium Knuckles'),
(190082, 100, 4, 'Recipe: Polished Scale Helm'),
(190083, 75, 4, 'Recipe: Rough Bronze Shoulders'),
(190084, 100, 4, 'Recipe: Durable Chain Shoulders'),
(190085, 25, 4, 'Recipe: Light Mail Armor'),
(190086, 50, 4, 'Recipe: Chainmail Armor'),
(190087, 75, 4, 'Recipe: Scalemail Vest'),
(190088, 100, 4, 'Recipe: Polished Scale Vest'),
(190089, 50, 4, 'Recipe: Chainmail Belt'),
(190090, 75, 4, 'Recipe: Scalemail Belt'),
(190091, 100, 4, 'Recipe: Polished Scale Belt'),
(190092, 25, 4, 'Recipe: Light Mail Leggings'),
(190093, 50, 4, 'Recipe: Chainmail Pants'),
(190094, 75, 4, 'Recipe: Scalemail Pants'),
(190095, 100, 4, 'Recipe: Polished Scale Leggings'),
(190096, 50, 4, 'Recipe: Chainmail Boots'),
(190097, 75, 4, 'Recipe: Scalemail Boots'),
(190098, 100, 4, 'Recipe: Polished Scale Boots'),
(190099, 50, 4, 'Recipe: Chainmail Bracers'),
(190100, 75, 4, 'Recipe: Scalemail Bracers'),
(190101, 100, 4, 'Recipe: Polished Scale Bracers'),
(190102, 50, 4, 'Recipe: Chainmail Gloves'),
(190103, 75, 4, 'Recipe: Scalemail Gloves'),
(190104, 100, 4, 'Recipe: Polished Scale Gloves'),
(190105, 125, 4, 'Recipe: Tempered Plate Helm'),
(190106, 150, 4, 'Recipe: Platemail Helm'),
(190107, 175, 4, 'Recipe: Thorium Plate Helm'),
(190108, 125, 4, 'Recipe: Tempered Plate Armor'),
(190109, 150, 4, 'Recipe: Platemail Armor'),
(190110, 175, 4, 'Recipe: Thorium Plate Armor'),
(190111, 125, 4, 'Recipe: Tempered Plate Shoulders'),
(190112, 150, 4, 'Recipe: Platemail Shoulders'),
(190113, 175, 4, 'Recipe: Thorium Plate Shoulders'),
(190114, 125, 4, 'Recipe: Tempered Plate Belt'),
(190115, 150, 4, 'Recipe: Platemail Belt'),
(190116, 175, 4, 'Recipe: Thorium Plate Belt'),
(190117, 125, 4, 'Recipe: Tempered Plate Leggings'),
(190118, 150, 4, 'Recipe: Platemail Leggings'),
(190119, 175, 4, 'Recipe: Thorium Plate Leggings'),
(190120, 125, 4, 'Recipe: Tempered Plate Boots'),
(190121, 150, 4, 'Recipe: Platemail Boots'),
(190122, 175, 4, 'Recipe: Thorium Plate Boots'),
(190123, 125, 4, 'Recipe: Tempered Plate Bracers'),
(190124, 150, 4, 'Recipe: Platemail Bracers'),
(190125, 175, 4, 'Recipe: Thorium Plate Bracers'),
(190126, 125, 4, 'Recipe: Tempered Plate Gloves'),
(190127, 150, 4, 'Recipe: Platemail Gloves'),
(190128, 175, 4, 'Recipe: Thorium Plate Gloves'),
(190129, 25, 4, 'Recipe: Dull Heater Shield'),
(190130, 50, 4, 'Recipe: Wall Shield'),
(190131, 75, 4, 'Recipe: Large Metal Shield'),
(190132, 100, 4, 'Recipe: Kite Shield'),
(190133, 125, 4, 'Recipe: Heavy Pavise'),
(190134, 125, 4, 'Recipe: Tempered Shield'),
(190135, 150, 4, 'Recipe: Crested Heater Shield'),
(190136, 175, 4, 'Recipe: Thorium Shield');

-- Продавцы: навык основ от и до, класс предмета (0 - все, 2 - оружие, 4 - доспехи и щиты).
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned, `skill_min` int unsigned, `skill_max` int unsigned, `item_class` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(5511, 0, 25, 0), -- Штормград: Терум Подземная Кузня
(957, 0, 25, 0), -- Штормград: Дейн Линдгрен
(7232, 0, 25, 2), -- Штормград: Боргус Сталерук
(4258, 0, 25, 0), -- Стальгорн: Бенгус Подземная Кузня
(10276, 0, 25, 0), -- Стальгорн: Ротгат Камнебород
(10277, 0, 25, 0), -- Стальгорн: Гроум Камнебород
(11146, 0, 25, 2), -- Стальгорн: Железнус Хладосталь
(5164, 0, 25, 4), -- Стальгорн: Грумнус Сталевар
(16724, 0, 25, 0), -- Экзодар: Миалла
(3355, 0, 25, 0), -- Оргриммар: Сару Холодная Ярость
(1383, 0, 25, 0), -- Оргриммар: Рык
(10266, 0, 25, 0), -- Оргриммар: Уг'ток
(7231, 0, 25, 2), -- Оргриммар: Келгрук Кровавый Топор
(11178, 0, 25, 2), -- Оргриммар: Боргош Сгибатель
(7230, 0, 25, 4), -- Оргриммар: Шайс Холодная Ярость
(11177, 0, 25, 4), -- Оргриммар: Окофус Жарбулат
(2998, 0, 25, 0), -- Громовой Утес: Карн Каменное Копыто
(10278, 0, 25, 0), -- Громовой Утес: Траг Каменное Копыто
(4596, 0, 25, 0), -- Подгород: Джеймс ван Брюнт
(4605, 0, 25, 0), -- Подгород: Базиль Фрай
(16669, 0, 25, 0), -- Луносвет: Бемаррин
(514, 0, 25, 0), -- Элвиннский лес: Кузнец Аргус
(1241, 0, 25, 0), -- Дун Морог: Тогнус Огниво
(17245, 0, 25, 0), -- Остров Лазурной Дымки: Кузнец Калипсо
(3609, 0, 25, 0), -- Тельдрассил: Шаломон
(3174, 0, 25, 0), -- Дуротар: Двукк
(15400, 0, 25, 0), -- Леса Вечной Песни: Аратель Кузня Солнца
(2136, 0, 25, 0), -- Тирисфальские леса: Оливье Дворр
(3077, 0, 25, 0), -- Мулгор: Махнотт Рваная Рана
(491, 50, 75, 0), -- Западный Край: Интендант Льюис
(167, 50, 75, 0), -- Лок Модан: Моран Медношпунт
(6299, 50, 75, 0), -- Темные берега: Дельфрум Кремнебород
(18427, 50, 75, 0), -- Остров Кровавой Дымки: Фазу
(3557, 50, 75, 0), -- Серебряный бор: Гийом Сорю
(17655, 50, 75, 0), -- Призрачные земли: Кузнец Франсиса
(3478, 50, 100, 0), -- Степи: Трауг
(790, 75, 100, 0), -- Красногорье: Карен Тейлор
(4085, 75, 100, 0), -- Когтистые горы: Низзик
(3136, 100, 100, 0), -- Сумеречный лес: Клариса Гнутодрев
(11137, 100, 100, 0), -- Ясеневый лес: За'андер
(6028, 100, 100, 0), -- Ясеневый лес: Буркрум
(1441, 100, 100, 0), -- Болотина: Брак Дарнад
(3543, 100, 100, 0), -- Предгорья Хилсбрада: Роберт Эбишер
(3539, 100, 100, 0), -- Предгорья Хилсбрада: Отт
(9551, 100, 125, 0), -- Тысяча Игл: Старн
(1471, 125, 125, 0), -- Нагорье Арати: Джаннос Неуступ
(2821, 125, 125, 0), -- Нагорье Арати: Кеена
(1322, 125, 125, 0), -- Пустоши: Макстон Штранг
(8878, 125, 125, 0), -- Пустоши: Мууран
(2836, 125, 150, 0), -- Тернистая долина: Брикк Мастерец
(8176, 150, 150, 0), -- Болото Печали: Гхарраш
(9179, 150, 150, 0), -- Бесплодные земли: Джаззрик
(4888, 150, 150, 0), -- Пылевые топи: Мария Хольдстон
(4884, 150, 150, 0), -- Пылевые топи: Злург
(5411, 150, 175, 0), -- Танарис: Кринкель Сталлер
(8161, 150, 175, 0), -- Внутренние земли: Харгган
(14737, 150, 175, 0), -- Внутренние земли: Кузнец Углежог
(7947, 150, 175, 0), -- Фералас: Вивианна
(8145, 150, 175, 0), -- Фералас: Шиендра Высокая Трава
(14624, 175, 175, 0), -- Тлеющее ущелье: Мастер-кузнец Закалон
(10361, 175, 175, 0), -- Азшара: Груул Черный Клинок
(5508, 175, 175, 0), -- Выжженные земли: Штрумнер Кремнепят
(3000, 175, 175, 0), -- Кратер Ун'Горо: Таратор
(15315, 175, 175, 0), -- Оскверненный лес: Майлина Холодная Луна
(10379, 175, 175, 0), -- Оскверненный лес: Альтсоба Тотем Ярости
(1296, 175, 175, 0), -- Пылающие степи: Фелдер Стовер
(11184, 175, 225, 0), -- Зимние Ключи: Виззрак
(16376, 175, 225, 0), -- Восточные Чумные земли: Ремесленник Вильгельм
(15176, 175, 225, 0); -- Силитус: Варгус

DELETE v FROM `npc_vendor` v JOIN `ap_tmp_blueprint` b ON b.`item` = v.`item`;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, b.`item`, 0, 0, 0, 0
FROM `ap_tmp_seller` s
JOIN `ap_tmp_blueprint` b ON b.`skill` BETWEEN s.`skill_min` AND s.`skill_max` AND (s.`item_class` = 0 OR b.`item_class` = s.`item_class`);
DROP TEMPORARY TABLE `ap_tmp_seller`;

-- Сундуки: таблица ссылок на каждый набор ступеней, шанс 20 % на один чертёж.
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
DELETE FROM `gameobject_loot_template` WHERE `Item` BETWEEN 1899001 AND 1899011;
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(2277, 1899001, 1899001, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 1-2'),
(2265, 1899001, 1899001, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 1-2'),
(2279, 1899002, 1899002, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 3'),
(2280, 1899003, 1899003, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 3-4'),
(2281, 1899004, 1899004, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 4-5'),
(16464, 1899004, 1899004, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 4-5'),
(2282, 1899005, 1899005, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 5'),
(2283, 1899006, 1899006, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 6'),
(2284, 1899007, 1899007, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 6-7'),
(16465, 1899007, 1899007, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 6-7'),
(5278, 1899008, 1899008, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 7'),
(9931, 1899009, 1899009, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 7-8'),
(16466, 1899010, 1899010, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 8'),
(9932, 1899010, 1899010, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 8'),
(9933, 1899011, 1899011, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 8-9'),
(16467, 1899011, 1899011, 20, 0, 1, 0, 1, 1, 'Blueprints: tier 8-9');
