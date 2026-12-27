-- Чертежи кожевника: бывшие учителя кожевничества, торговцы зон и сундуки (#346)
-- Бывшие учителя кожевничества становятся торговцами.
UPDATE `creature_template` SET `npcflag` = (`npcflag` & ~80) | 128, `subname` = 'Blueprints' WHERE `entry` IN (223, 1385, 1466, 1632, 3007, 3008, 3069, 3365, 3549, 3605, 3703, 3967, 4212, 4588, 5127, 5564, 5784, 5811, 7866, 7867, 7868, 7869, 7870, 7871, 8153, 11081, 11083, 11084, 11096, 11097, 11098, 16278, 16688, 16728, 17442);
UPDATE `creature_template_locale` SET `Title` = 'Чертежи' WHERE `locale` = 'ruRU' AND `entry` IN (223, 1385, 1466, 1632, 3007, 3008, 3069, 3365, 3549, 3605, 3703, 3967, 4212, 4588, 5127, 5564, 5784, 5811, 7866, 7867, 7868, 7869, 7870, 7871, 8153, 11081, 11083, 11084, 11096, 11097, 11098, 16278, 16688, 16728, 17442);
DELETE FROM `creature_default_trainer` WHERE `CreatureId` IN (223, 1385, 1466, 1632, 3007, 3008, 3069, 3365, 3549, 3605, 3703, 3967, 4212, 4588, 5127, 5564, 5784, 5811, 7866, 7867, 7868, 7869, 7870, 7871, 8153, 11081, 11083, 11084, 11096, 11097, 11098, 16278, 16688, 16728, 17442);
-- Скрипт ядра открывает только список обучения, товаров не показывает.
UPDATE `creature_template` SET `ScriptName` = '' WHERE `entry` IN (7866, 7867, 7868, 7869, 7870, 7871) AND `ScriptName` = 'npc_prof_leather';
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (3067, 3068, 3069, 3070, 3072, 3073) AND `OptionID` = 1;
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` IN (3067, 3068, 3069, 3070, 3072, 3073) AND `OptionID` = 1;

-- Строка обучения открывает товары.
DELETE FROM `gossip_menu_option_locale` WHERE `OptionID` = 0 AND `MenuID` IN (3067, 3068, 3069, 3070, 3072, 3073, 4172, 4173, 4174, 4181, 4182, 4183, 4184, 4185, 4186, 4187, 4188, 4203, 4204, 4205, 4206, 4207, 4208, 4209, 4210, 4211, 4241, 4242, 4243, 4244, 4842, 7430, 8732);
UPDATE `gossip_menu_option` SET `OptionIcon` = 1, `OptionText` = 'I want to browse your goods.', `OptionBroadcastTextID` = 3370, `OptionType` = 3, `OptionNpcFlag` = 128
WHERE `OptionID` = 0 AND `MenuID` IN (3067, 3068, 3069, 3070, 3072, 3073, 4172, 4173, 4174, 4181, 4182, 4183, 4184, 4185, 4186, 4187, 4188, 4203, 4204, 4205, 4206, 4207, 4208, 4209, 4210, 4211, 4241, 4242, 4243, 4244, 4842, 7430, 8732);
-- Товары видны и персонажу без навыка кожевничества.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceEntry` = 0 AND `ConditionTypeOrReference` = 7 AND `ConditionValue1` = 165
  AND `SourceGroup` IN (3067, 3068, 3069, 3070, 3072, 3073, 4172, 4173, 4174, 4181, 4182, 4183, 4184, 4185, 4186, 4187, 4188, 4203, 4204, 4205, 4206, 4207, 4208, 4209, 4210, 4211, 4241, 4242, 4243, 4244, 4842, 7430, 8732);

-- Чертежи: навык рецепта.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `skill` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190167, 25, 'Recipe: Dressed Leather Breastplate'),
(190168, 50, 'Recipe: Waxed Leather Breastplate'),
(190169, 75, 'Recipe: Boiled Leather Breastplate'),
(190170, 100, 'Recipe: Riveted Leather Breastplate'),
(190171, 100, 'Recipe: Riveted Leather Helm'),
(190172, 75, 'Recipe: Boiled Leather Shoulders'),
(190173, 100, 'Recipe: Riveted Leather Shoulders'),
(190174, 0, 'Recipe: Stitched Leather Belt'),
(190175, 50, 'Recipe: Waxed Leather Belt'),
(190176, 75, 'Recipe: Boiled Leather Belt'),
(190177, 100, 'Recipe: Riveted Leather Belt'),
(190178, 25, 'Recipe: Dressed Leather Leggings'),
(190179, 50, 'Recipe: Waxed Leather Leggings'),
(190180, 75, 'Recipe: Boiled Leather Leggings'),
(190181, 100, 'Recipe: Riveted Leather Leggings'),
(190182, 0, 'Recipe: Stitched Leather Boots'),
(190183, 50, 'Recipe: Waxed Leather Boots'),
(190184, 75, 'Recipe: Boiled Leather Boots'),
(190185, 100, 'Recipe: Riveted Leather Boots'),
(190186, 0, 'Recipe: Stitched Leather Bracers'),
(190187, 50, 'Recipe: Waxed Leather Bracers'),
(190188, 75, 'Recipe: Boiled Leather Bracers'),
(190189, 100, 'Recipe: Riveted Leather Bracers'),
(190190, 0, 'Recipe: Stitched Leather Gloves'),
(190191, 50, 'Recipe: Waxed Leather Gloves'),
(190192, 75, 'Recipe: Boiled Leather Gloves'),
(190193, 100, 'Recipe: Riveted Leather Gloves'),
(190194, 125, 'Recipe: Lamellar Leather Helm'),
(190195, 150, 'Recipe: Layered Leather Helm'),
(190196, 175, 'Recipe: Fortified Leather Helm'),
(190197, 125, 'Recipe: Lamellar Leather Shoulders'),
(190198, 150, 'Recipe: Layered Leather Shoulders'),
(190199, 175, 'Recipe: Fortified Leather Shoulders'),
(190200, 125, 'Recipe: Lamellar Leather Breastplate'),
(190201, 150, 'Recipe: Layered Leather Breastplate'),
(190202, 175, 'Recipe: Fortified Leather Breastplate'),
(190203, 125, 'Recipe: Lamellar Leather Belt'),
(190204, 150, 'Recipe: Layered Leather Belt'),
(190205, 175, 'Recipe: Fortified Leather Belt'),
(190206, 125, 'Recipe: Lamellar Leather Leggings'),
(190207, 150, 'Recipe: Layered Leather Leggings'),
(190208, 175, 'Recipe: Fortified Leather Leggings'),
(190209, 125, 'Recipe: Lamellar Leather Boots'),
(190210, 150, 'Recipe: Layered Leather Boots'),
(190211, 175, 'Recipe: Fortified Leather Boots'),
(190212, 125, 'Recipe: Lamellar Leather Bracers'),
(190213, 150, 'Recipe: Layered Leather Bracers'),
(190214, 175, 'Recipe: Fortified Leather Bracers'),
(190215, 125, 'Recipe: Lamellar Leather Gloves'),
(190216, 150, 'Recipe: Layered Leather Gloves'),
(190217, 175, 'Recipe: Fortified Leather Gloves'),
(190218, 125, 'Recipe: Dense Chain Helm'),
(190219, 150, 'Recipe: Splinted Chain Helm'),
(190220, 175, 'Recipe: Fortified Chain Helm'),
(190221, 125, 'Recipe: Dense Chain Shoulders'),
(190222, 150, 'Recipe: Splinted Chain Shoulders'),
(190223, 175, 'Recipe: Fortified Chain Shoulders'),
(190224, 125, 'Recipe: Dense Chain Breastplate'),
(190225, 150, 'Recipe: Splinted Chain Breastplate'),
(190226, 175, 'Recipe: Fortified Chain Breastplate'),
(190227, 125, 'Recipe: Dense Chain Belt'),
(190228, 150, 'Recipe: Splinted Chain Belt'),
(190229, 175, 'Recipe: Fortified Chain Belt'),
(190230, 125, 'Recipe: Dense Chain Leggings'),
(190231, 150, 'Recipe: Splinted Chain Leggings'),
(190232, 175, 'Recipe: Fortified Chain Leggings'),
(190233, 125, 'Recipe: Dense Chain Boots'),
(190234, 150, 'Recipe: Splinted Chain Boots'),
(190235, 175, 'Recipe: Fortified Chain Boots'),
(190236, 125, 'Recipe: Dense Chain Bracers'),
(190237, 150, 'Recipe: Splinted Chain Bracers'),
(190238, 175, 'Recipe: Fortified Chain Bracers'),
(190239, 125, 'Recipe: Dense Chain Gloves'),
(190240, 150, 'Recipe: Splinted Chain Gloves'),
(190241, 175, 'Recipe: Fortified Chain Gloves'),
(190242, 0, 'Recipe: Light Leather'),
(190243, 50, 'Recipe: Medium Leather'),
(190244, 100, 'Recipe: Heavy Leather'),
(190245, 125, 'Recipe: Thick Leather'),
(190246, 150, 'Recipe: Rugged Leather'),
(190247, 25, 'Recipe: Cured Light Hide'),
(190248, 50, 'Recipe: Cured Medium Hide'),
(190249, 100, 'Recipe: Cured Heavy Hide'),
(190250, 125, 'Recipe: Cured Thick Hide'),
(190251, 150, 'Recipe: Cured Rugged Hide'),
(190252, 0, 'Recipe: Light Armor Kit'),
(190253, 50, 'Recipe: Medium Armor Kit'),
(190254, 100, 'Recipe: Heavy Armor Kit'),
(190255, 125, 'Recipe: Thick Armor Kit'),
(190256, 150, 'Recipe: Rugged Armor Kit'),
(190257, 175, 'Recipe: Core Armor Kit'),
(190258, 0, 'Recipe: Light Leather Quiver'),
(190259, 0, 'Recipe: Small Leather Ammo Pouch'),
(190260, 100, 'Recipe: Heavy Quiver'),
(190261, 100, 'Recipe: Heavy Leather Ammo Pouch'),
(190262, 150, 'Recipe: Quickdraw Quiver'),
(190263, 150, 'Recipe: Thick Leather Ammo Pouch'),
(190264, 25, 'Recipe: Kodo Hide Bag'),
(190265, 100, 'Recipe: Heavy Leather Ball'),
(190266, 0, 'Recipe: Stitched Leather Cloak'),
(190267, 25, 'Recipe: Dressed Leather Cloak'),
(190268, 50, 'Recipe: Waxed Leather Cloak'),
(190269, 75, 'Recipe: Boiled Leather Cloak'),
(190270, 100, 'Recipe: Riveted Leather Cloak'),
(190271, 125, 'Recipe: Lamellar Leather Cloak'),
(190272, 150, 'Recipe: Layered Leather Cloak'),
(190273, 175, 'Recipe: Fortified Leather Cloak');

-- Продавцы: навык рецептов от и до.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY, `skill_min` int unsigned, `skill_max` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(5564, 0, 25), -- Города: Саймон Дубильщик
(11096, 0, 25), -- Города: Рандал Ворт
(5127, 0, 25), -- Города: Фимбл Остроигл
(1466, 0, 25), -- Города: Гретта Остроигл
(4212, 0, 25), -- Города: Телонис
(11081, 0, 25), -- Города: Фальдрон
(11083, 0, 25), -- Города: Дарианна
(16728, 0, 25), -- Города: Акам
(4588, 0, 25), -- Города: Артур Мур
(223, 0, 25), -- Города: Дэн Голтас
(3365, 0, 25), -- Города: Каролек
(5811, 0, 25), -- Города: Камари
(3007, 0, 25), -- Города: Уна
(11084, 0, 25), -- Города: Тарн
(3008, 0, 25), -- Города: Мак
(16688, 0, 25), -- Города: Линалис
(1632, 0, 25), -- Элвиннский лес: Адель Филдер
(74, 0, 25), -- Элвиннский лес: Курран Сталль
(1238, 0, 25), -- Дун Морог: Гамли Ледошкур
(3605, 0, 25), -- Тельдрассил: Надайя Гривопряд
(3591, 0, 25), -- Тельдрассил: Фрейя Крыло Ночи
(17442, 0, 25), -- Остров Лазурной Дымки: Мурдо
(17929, 0, 25), -- Остров Лазурной Дымки: Киони
(3166, 0, 25), -- Дуротар: Кутак
(3069, 0, 25), -- Мулгор: Чоу Толстая Шкура
(3079, 0, 25), -- Мулгор: Варг Шепот Ветра
(3549, 0, 25), -- Тирисфальские леса: Шелена Робарт
(2137, 0, 25), -- Тирисфальские леса: Элиза Каллен
(16278, 0, 25), -- Леса Вечной Песни: Сатейн
(16186, 0, 25), -- Леса Вечной Песни: Вара
(954, 50, 75), -- Лок Модан: Кэт Сэмпсон
(4186, 50, 75), -- Темные берега: Мавралинн
(3552, 50, 75), -- Серебряный бор: Александра Лефевр
(18277, 50, 75), -- Призрачные земли: Кинамиса
(3703, 50, 100), -- Степи: Крульмоо Полная Луна
(5784, 50, 100), -- Степи: Валдор
(3483, 50, 100), -- Степи: Джахан Соколиное Крыло
(3492, 50, 100), -- Степи: Веретеныш
(2697, 75, 100), -- Красногорье: Клайд Рантал
(3967, 100, 100), -- Ясеневый лес: Айндия Душистый Ветер
(3958, 100, 100), -- Ясеневый лес: Лардан
(2698, 100, 100), -- Предгорья Хилсбрада: Джорлж Кандарте
(7869, 125, 125), -- Нагорье Арати: Брумн Заиндевевшее Копыто
(2816, 125, 125), -- Нагорье Арати: Андрод Фадран
(2819, 125, 125), -- Нагорье Арати: Тункк
(8153, 125, 125), -- Пустоши: Нарв Кожемяка
(1385, 125, 150), -- Тернистая долина: Браун
(7871, 125, 150), -- Тернистая долина: Сех'Джиб
(2699, 125, 150), -- Тернистая долина: Риккиз
(7867, 150, 150), -- Бесплодные земли: Торкаф Око Дракона
(984, 150, 150), -- Болото Печали: Тралош
(11874, 150, 150), -- Болото Печали: Масат Т'андр
(11097, 150, 175), -- Внутренние земли: Дракк Крепкорук
(8160, 150, 175), -- Внутренние земли: Ниома
(11098, 150, 175), -- Фералас: Нарана Железная Шкура
(7870, 150, 175), -- Фералас: Кариссия Лунная Охотница
(7852, 150, 175), -- Фералас: Пратт Макгруббен
(7854, 150, 175), -- Фералас: Джангор Быстрый Странник
(7868, 175, 175), -- Тлеющее ущелье: Сара Дубильщица
(7866, 175, 175), -- Азшара: Питер Гален
(12942, 175, 175), -- Западные Чумные земли: Леонард Портер
(12943, 175, 175), -- Западные Чумные земли: Верг Крепкий Клинок
(12956, 175, 175); -- Силитус: Заннок Проткни-Шкуру

DELETE v FROM `npc_vendor` v JOIN `ap_tmp_seller` s ON s.`entry` = v.`entry` JOIN `ap_tmp_blueprint` b ON b.`item` = v.`item`;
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
