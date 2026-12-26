-- Игровые чертежи кузнеца заменяются книгами эскизов верстака (#308)
-- Чертёж, книга, число книг чертежа, требуемый уровень изделия у кузнецов зон (0 - зонам не передаётся).
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_plan`;
CREATE TEMPORARY TABLE `ap_tmp_plan` (`plan` int unsigned, `book` int unsigned, `n` int unsigned, `level` int unsigned, `comment` varchar(255), PRIMARY KEY (`plan`, `book`));
INSERT INTO `ap_tmp_plan` VALUES
(3609, 192365, 1, 5, 'Recipe: Copper Chain Vest'),
(3610, 193065, 3, 11, 'Recipe: Gemmed Copper Gauntlets of the Monkey'),
(3610, 193067, 3, 11, 'Recipe: Gemmed Copper Gauntlets of the Boar'),
(3610, 193068, 3, 11, 'Recipe: Gemmed Copper Gauntlets of the Bear'),
(2881, 192386, 1, 13, 'Recipe: Runed Copper Breastplate'),
(6735, 192388, 1, 15, 'Recipe: Ironforge Breastplate'),
(2882, 192255, 1, 20, 'Recipe: Silvered Bronze Shoulders'),
(2883, 191107, 1, 20, 'Recipe: Deadly Bronze Poniard'),
(5578, 192410, 1, 21, 'Recipe: Silvered Bronze Breastplate'),
(5543, 191578, 1, 23, 'Recipe: Iridescent Hammer'),
(3611, 192797, 1, 24, 'Recipe: Green Iron Boots'),
(3608, 191595, 1, 25, 'Recipe: Mighty Iron Hammer'),
(3612, 193138, 1, 25, 'Recipe: Green Iron Gauntlets'),
(10424, 192737, 1, 26, 'Recipe: Silvered Bronze Leggings'),
(10858, 192093, 1, 26, 'Recipe: Solid Iron Maul'),
(3870, 192315, 1, 27, 'Recipe: Green Iron Shoulders'),
(7978, 192316, 1, 27, 'Recipe: Barbaric Iron Shoulders'),
(7979, 192479, 1, 27, 'Recipe: Barbaric Iron Breastplate'),
(12162, 191330, 1, 27, 'Recipe: Hardened Iron Shortsword'),
(3867, 192095, 1, 29, 'Recipe: Golden Iron Destroyer'),
(3872, 192739, 1, 29, 'Recipe: Golden Scale Leggings'),
(3866, 191329, 1, 30, 'Recipe: Jade Serpentblade'),
(3871, 192317, 1, 30, 'Recipe: Golden Scale Shoulders'),
(7980, 192206, 1, 30, 'Recipe: Barbaric Iron Helm'),
(12163, 191811, 1, 31, 'Recipe: Moonsteel Broadsword'),
(12164, 191957, 1, 32, 'Recipe: Massive Iron Axe'),
(17706, 191425, 1, 33, 'Recipe: Edge of Winter'),
(12261, 191228, 1, 34, 'Recipe: Searing Golden Blade'),
(3868, 191813, 1, 35, 'Recipe: Frost Tiger Blade'),
(3869, 191959, 1, 35, 'Recipe: Shadow Crescent Axe'),
(7992, 191420, 1, 39, 'Recipe: Blue Glittering Axe'),
(7975, 193607, 1, 40, 'Recipe: Heavy Mithril Pants'),
(7983, 193609, 1, 40, 'Recipe: Ornate Mithril Pants'),
(7984, 193856, 1, 40, 'Recipe: Ornate Mithril Gloves'),
(7985, 193448, 1, 40, 'Recipe: Ornate Mithril Shoulder'),
(8029, 191332, 1, 40, 'Recipe: Wicked Mithril Blade'),
(7990, 193280, 1, 42, 'Recipe: Heavy Mithril Helm'),
(7993, 191333, 1, 43, 'Recipe: Dazzling Mithril Rapier'),
(8028, 191615, 1, 44, 'Recipe: Runed Mithril Hammer'),
(12682, 193365, 1, 45, 'Recipe: Thorium Armor'),
(12683, 193532, 1, 45, 'Recipe: Thorium Belt'),
(8030, 191245, 1, 46, 'Recipe: Ebon Shiv'),
(12684, 193781, 1, 46, 'Recipe: Thorium Bracers'),
(12687, 193453, 1, 47, 'Recipe: Imperial Plate Shoulders'),
(12688, 193534, 1, 47, 'Recipe: Imperial Plate Belt'),
(12690, 193784, 1, 49, 'Recipe: Imperial Plate Bracers'),
(12819, 191449, 1, 50, 'Recipe: Ornate Thorium Handaxe'),
(12821, 191450, 1, 50, 'Recipe: Dawn''s Edge'),
(12693, 193702, 1, 51, 'Recipe: Thorium Boots'),
(12694, 193286, 1, 51, 'Recipe: Thorium Helm'),
(12823, 191995, 1, 51, 'Recipe: Huge Thorium Battleaxe'),
(12824, 192136, 1, 51, 'Recipe: Enchanted Battlehammer'),
(12825, 191336, 1, 51, 'Recipe: Blazing Rapier'),
(12696, 193370, 1, 52, 'Recipe: Demon Forged Breastplate'),
(12698, 193458, 1, 53, 'Recipe: Dawnbringer Shoulders'),
(12700, 193705, 1, 54, 'Recipe: Imperial Plate Boots'),
(12701, 193289, 1, 54, 'Recipe: Imperial Plate Helm'),
(12704, 193618, 1, 55, 'Recipe: Thorium Leggings'),
(12705, 193374, 1, 55, 'Recipe: Imperial Plate Chest'),
(12711, 193290, 1, 55, 'Recipe: Whitesoul Helm'),
(12715, 193622, 1, 56, 'Recipe: Imperial Plate Leggings'),
(12725, 193294, 1, 57, 'Recipe: Enchanted Thorium Helm'),
(12726, 193626, 1, 58, 'Recipe: Enchanted Thorium Leggings'),
(12727, 193377, 1, 58, 'Recipe: Enchanted Thorium Breastplate'),
(11611, 191997, 1, 0, 'Recipe: Dark Iron Sunderer'),
(11612, 193371, 1, 0, 'Recipe: Dark Iron Plate'),
(11615, 193457, 1, 0, 'Recipe: Dark Iron Shoulders'),
(12706, 193460, 1, 0, 'Recipe: Runic Plate Shoulders'),
(12707, 193706, 1, 0, 'Recipe: Runic Plate Boots'),
(12714, 193292, 1, 0, 'Recipe: Runic Plate Helm'),
(12717, 193293, 1, 0, 'Recipe: Lionheart Helm'),
(12718, 193376, 1, 0, 'Recipe: Runic Breastplate'),
(12719, 193623, 1, 0, 'Recipe: Runic Plate Leggings'),
(12720, 193869, 1, 0, 'Recipe: Stronghold Gauntlets'),
(12827, 191646, 1, 0, 'Recipe: Serenity'),
(12828, 191647, 1, 0, 'Recipe: Volcanic Hammer'),
(12830, 191843, 1, 0, 'Recipe: Corruption'),
(12834, 191846, 1, 0, 'Recipe: Arcanite Champion'),
(12836, 191339, 1, 0, 'Recipe: Frostguard'),
(17051, 193787, 1, 0, 'Recipe: Dark Iron Bracers'),
(17052, 193619, 1, 0, 'Recipe: Dark Iron Leggings'),
(17059, 191337, 1, 0, 'Recipe: Dark Iron Reaver'),
(17060, 191478, 1, 0, 'Recipe: Dark Iron Destroyer'),
(18592, 192140, 1, 0, 'Recipe: Sulfuron Hammer'),
(19203, 193538, 1, 0, 'Recipe: Girdle of the Dawn'),
(19205, 193871, 1, 0, 'Recipe: Gloves of the Dawn'),
(19206, 193297, 1, 0, 'Recipe: Dark Iron Helm'),
(19207, 193872, 1, 0, 'Recipe: Dark Iron Gauntlets'),
(19208, 191265, 1, 0, 'Recipe: Black Amnesty'),
(19209, 191728, 1, 0, 'Recipe: Blackfury'),
(19210, 191654, 1, 0, 'Recipe: Ebon Hand'),
(19211, 191338, 1, 0, 'Recipe: Blackguard'),
(19212, 191999, 1, 0, 'Recipe: Nightfall'),
(19779, 193382, 1, 0, 'Recipe: Darksoul Breastplate'),
(19780, 193628, 1, 0, 'Recipe: Darksoul Leggings'),
(19781, 193463, 1, 0, 'Recipe: Darksoul Shoulders'),
(20040, 194651, 3, 0, 'Recipe: Dark Iron Boots of Stamina'),
(20040, 194652, 3, 0, 'Recipe: Dark Iron Boots of the Gorilla'),
(20040, 194653, 3, 0, 'Recipe: Dark Iron Boots of the Tiger'),
(20553, 193870, 1, 0, 'Recipe: Darkrune Gauntlets'),
(20554, 193380, 1, 0, 'Recipe: Darkrune Breastplate'),
(20555, 193296, 1, 0, 'Recipe: Darkrune Helm'),
(22209, 193540, 1, 0, 'Recipe: Heavy Obsidian Belt'),
(22219, 194284, 1, 0, 'Recipe: Jagged Obsidian Shield'),
(22388, 193620, 1, 0, 'Recipe: Titanic Leggings'),
(22766, 193383, 1, 0, 'Recipe: Ironvine Breastplate'),
(22767, 193873, 1, 0, 'Recipe: Ironvine Gloves'),
(22768, 193541, 1, 0, 'Recipe: Ironvine Belt');

-- Добыча: книга занимает строку чертежа с тем же шансом; несколько книг делят шанс поровну.
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, IF(p.`n` = 1, o.`Chance`, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / p.`n`),
  o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `creature_loot_template` o
JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item`
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count` FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
WHERE o.`Reference` = 0;
DELETE o FROM `creature_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, IF(p.`n` = 1, o.`Chance`, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / p.`n`),
  o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `reference_loot_template` o
JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item`
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count` FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
WHERE o.`Reference` = 0;
DELETE o FROM `reference_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, IF(p.`n` = 1, o.`Chance`, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / p.`n`),
  o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `gameobject_loot_template` o
JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item`
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count` FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
WHERE o.`Reference` = 0;
DELETE o FROM `gameobject_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, p.`book`, 0, IF(p.`n` = 1, o.`Chance`, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / p.`n`),
  o.`QuestRequired`, o.`LootMode`, o.`GroupId`, o.`MinCount`, o.`MaxCount`, p.`comment`
FROM `item_loot_template` o
JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item`
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count` FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
WHERE o.`Reference` = 0;
DELETE o FROM `item_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` WHERE o.`Reference` = 0;

-- Чертежи изделий со сломанной основой: у босса уже есть основа и книга.
DELETE FROM `creature_loot_template` WHERE `Reference` = 0 AND `Item` IN (11610, 12833, 12835, 12837, 12838, 12839, 22222, 22389, 22390);
DELETE FROM `reference_loot_template` WHERE `Reference` = 0 AND `Item` IN (11610, 12833, 12835, 12837, 12838, 12839, 22222, 22389, 22390);

-- Условие навыка кузнечного дела к книгам не относится.
DELETE c FROM `conditions` c JOIN `ap_tmp_plan` p ON p.`plan` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` IN (1, 4, 5, 10) AND c.`ConditionTypeOrReference` = 7 AND c.`ConditionValue1` = 164;

-- Торговцы: книга вместо чертежа, запас и требование к репутации сохраняются.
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
-- «Огненные латные рукавицы» (5124) выдаёт готовое изделие, эскиза у него нет.
UPDATE `quest_template` SET `RewardItem1` = 12631, `RewardAmount1` = 1, `RewardItem2` = 0, `RewardAmount2` = 0 WHERE `ID` = 5124 AND `RewardItem1` = 12699;

-- Кузнецы зон: диапазон уровней зоны.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned, `level_min` int unsigned, `level_max` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(514, 1, 10), -- Элвиннский лес: Кузнец Аргус
(1241, 1, 10), -- Дун Морог: Тогнус Огниво
(17245, 1, 10), -- Остров Лазурной Дымки: Кузнец Калипсо
(3609, 1, 10), -- Тельдрассил: Шаломон
(3174, 1, 10), -- Дуротар: Двукк
(15400, 1, 10), -- Леса Вечной Песни: Аратель Кузня Солнца
(2136, 1, 10), -- Тирисфальские леса: Оливье Дворр
(3077, 1, 10), -- Мулгор: Махнотт Рваная Рана
(491, 10, 20), -- Западный Край: Интендант Льюис
(167, 10, 20), -- Лок Модан: Моран Медношпунт
(6299, 10, 20), -- Темные берега: Дельфрум Кремнебород
(18427, 10, 20), -- Остров Кровавой Дымки: Фазу
(3557, 10, 20), -- Серебряный бор: Гийом Сорю
(17655, 10, 20), -- Призрачные земли: Кузнец Франсиса
(3478, 10, 25), -- Степи: Трауг
(790, 15, 25), -- Красногорье: Карен Тейлор
(4085, 15, 27), -- Когтистые горы: Низзик
(3136, 18, 30), -- Сумеречный лес: Клариса Гнутодрев
(11137, 18, 30), -- Ясеневый лес: За'андер
(6028, 18, 30), -- Ясеневый лес: Буркрум
(1441, 20, 30), -- Болотина: Брак Дарнад
(3543, 20, 30), -- Предгорья Хилсбрада: Роберт Эбишер
(3539, 20, 30), -- Предгорья Хилсбрада: Отт
(9551, 25, 35), -- Тысяча Игл: Старн
(1471, 30, 40), -- Нагорье Арати: Джаннос Неуступ
(2821, 30, 40), -- Нагорье Арати: Кеена
(1322, 30, 40), -- Пустоши: Макстон Штранг
(8878, 30, 40), -- Пустоши: Мууран
(2836, 30, 45), -- Тернистая долина: Брикк Мастерец
(8176, 35, 45), -- Болото Печали: Гхарраш
(9179, 35, 45), -- Бесплодные земли: Джаззрик
(4888, 35, 45), -- Пылевые топи: Мария Хольдстон
(4884, 35, 45), -- Пылевые топи: Злург
(5411, 40, 50), -- Танарис: Кринкель Сталлер
(8161, 40, 50), -- Внутренние земли: Харгган
(14737, 40, 50), -- Внутренние земли: Кузнец Углежог
(7947, 40, 50), -- Фералас: Вивианна
(8145, 40, 50), -- Фералас: Шиендра Высокая Трава
(14624, 43, 50), -- Тлеющее ущелье: Мастер-кузнец Закалон
(10361, 45, 55), -- Азшара: Груул Черный Клинок
(5508, 45, 55), -- Выжженные земли: Штрумнер Кремнепят
(3000, 48, 55), -- Кратер Ун'Горо: Таратор
(15315, 48, 55), -- Оскверненный лес: Майлина Холодная Луна
(10379, 48, 55), -- Оскверненный лес: Альтсоба Тотем Ярости
(1296, 50, 58), -- Пылающие степи: Фелдер Стовер
(11184, 53, 60), -- Зимние Ключи: Виззрак
(16376, 53, 60), -- Восточные Чумные земли: Ремесленник Вильгельм
(15176, 55, 60); -- Силитус: Варгус
DELETE v FROM `npc_vendor` v JOIN `ap_tmp_seller` s ON s.`entry` = v.`entry` JOIN `ap_tmp_plan` p ON p.`book` = v.`item` AND p.`level` BETWEEN s.`level_min` AND s.`level_max`;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, p.`book`, 0, 0, 0, 0 FROM `ap_tmp_seller` s JOIN `ap_tmp_plan` p ON p.`level` BETWEEN s.`level_min` AND s.`level_max`;
DROP TEMPORARY TABLE `ap_tmp_seller`;
DROP TEMPORARY TABLE `ap_tmp_plan`;
