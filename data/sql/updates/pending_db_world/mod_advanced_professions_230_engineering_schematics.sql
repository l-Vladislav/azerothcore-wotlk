-- Игровые схемы инженера заменяются чертежами и книгами эскизов верстака, книги без источника - у торговцев зон (#404, #354)
-- Схема игры, чертёж или книга, требуемый уровень у торговцев зон (0 - книга зонам не передаётся, чертёж продаётся по навыку).
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_plan`;
CREATE TEMPORARY TABLE `ap_tmp_plan` (`plan` int unsigned PRIMARY KEY, `book` int unsigned, `level` int unsigned, `comment` varchar(255), KEY (`book`));
INSERT INTO `ap_tmp_plan` VALUES
(4410, 199736, 17, 'Recipe: Shadow Goggles'),
(13309, 199609, 19, 'Recipe: Lovingly Crafted Boomstick'),
(4412, 199612, 24, 'Recipe: Moonsight Rifle'),
(10601, 197332, 25, 'Recipe: Bright-Eye Goggles'),
(4415, 197336, 32, 'Recipe: Craftsman''s Monocle'),
(10603, 197902, 35, 'Recipe: Catseye Ultra Goggles'),
(10605, 197900, 35, 'Recipe: Spellpower Goggles Xtreme'),
(10604, 199621, 39, 'Recipe: Mithril Heavy-bore Rifle'),
(10607, 197905, 41, 'Recipe: Deepdive Helmet'),
(16043, 199624, 47, 'Recipe: Thorium Rifle'),
(23804, 197934, 60, 'Recipe: Power Amplification Goggles'),
(4408, 190533, 0, 'Recipe: Mechanical Squirrel Box'),
(4409, 190488, 0, 'Recipe: Small Seaforium Charge'),
(4411, 190515, 0, 'Recipe: Flame Deflector'),
(4413, 190519, 0, 'Recipe: Discombobulator Ray'),
(4414, 190520, 0, 'Recipe: Portable Bronze Mortar'),
(4416, 190498, 0, 'Recipe: Goblin Land Mine'),
(4417, 190499, 0, 'Recipe: Large Seaforium Charge'),
(6672, 190497, 0, 'Recipe: Flash Bomb'),
(6716, 190489, 0, 'Recipe: Ez-Thro Dynamite'),
(7560, 190562, 0, 'Recipe: Gnomish Universal Remote'),
(7561, 190564, 0, 'Recipe: Goblin Jumper Cables'),
(7742, 190566, 0, 'Recipe: Gnomish Cloaking Device'),
(10602, 190559, 0, 'Recipe: Deadly Scope'),
(10606, 199051, 0, 'Recipe: Parachute Cloak'),
(10608, 190560, 0, 'Recipe: Sniper Scope'),
(10609, 190576, 0, 'Recipe: Mithril Mechanical Dragonling'),
(11827, 190535, 0, 'Recipe: Lil'' Smoky'),
(11828, 190534, 0, 'Recipe: Pet Bombling'),
(13308, 190518, 0, 'Recipe: Ice Deflector'),
(13310, 190558, 0, 'Recipe: Accurate Scope'),
(13311, 190565, 0, 'Recipe: Mechanical Dragonling'),
(14639, 190563, 0, 'Recipe: Minor Recombobulator'),
(16041, 190508, 0, 'Recipe: Thorium Grenade'),
(16042, 190477, 0, 'Recipe: Thorium Widget'),
(16044, 190536, 0, 'Recipe: Lifelike Mechanical Toad'),
(16045, 197918, 0, 'Recipe: Spellpower Goggles Xtreme Plus'),
(16046, 190530, 0, 'Recipe: Masterwork Target Dummy'),
(16047, 190471, 0, 'Recipe: Thorium Tube'),
(16048, 199625, 0, 'Recipe: Dark Iron Rifle'),
(16049, 190510, 0, 'Recipe: Dark Iron Bomb'),
(16050, 190478, 0, 'Recipe: Delicate Arcanite Converter'),
(16051, 190484, 0, 'Recipe: Thorium Shells'),
(16052, 190581, 0, 'Recipe: Voice Amplification Modulator'),
(16053, 197924, 0, 'Recipe: Master Engineer''s Goggles'),
(16054, 190583, 0, 'Recipe: Arcanite Dragonling'),
(16055, 190511, 0, 'Recipe: Arcane Bomb'),
(16056, 199630, 0, 'Recipe: Flawless Arcanite Rifle'),
(17720, 190523, 0, 'Recipe: Snowmaster 9000'),
(18290, 190561, 0, 'Recipe: Biznicks 247x128 Accurascope'),
(18291, 190585, 0, 'Recipe: Force Reactive Disk'),
(18292, 199631, 0, 'Recipe: Core Marksman Rifle'),
(18647, 190543, 0, 'Recipe: Red Firework'),
(18648, 190542, 0, 'Recipe: Green Firework'),
(18649, 190541, 0, 'Recipe: Blue Firework'),
(18650, 190500, 0, 'Recipe: Ez-Thro Dynamite II'),
(18651, 190476, 0, 'Recipe: Truesilver Transformer'),
(18652, 190577, 0, 'Recipe: Gyrofreeze Ice Reflector'),
(18653, 190528, 0, 'Recipe: Goblin Jumper Cables XL'),
(18654, 190529, 0, 'Recipe: Gnomish Alarm-o-Bot'),
(18655, 190579, 0, 'Recipe: Major Recombobulator'),
(18656, 190509, 0, 'Recipe: Powerful Seaforium Charge'),
(18657, 190582, 0, 'Recipe: Hyper-Radiant Flame Reflector'),
(18658, 190584, 0, 'Recipe: Ultra-Flash Shadow Reflector'),
(18661, 190527, 0, 'Recipe: World Enlarger'),
(19027, 190552, 0, 'Recipe: Snake Burst Firework'),
(20000, 197931, 0, 'Recipe: Bloodvine Goggles'),
(20001, 195302, 0, 'Recipe: Bloodvine Lens'),
(21724, 190539, 0, 'Recipe: Small Blue Rocket'),
(21725, 190540, 0, 'Recipe: Small Green Rocket'),
(21726, 190538, 0, 'Recipe: Small Red Rocket'),
(21727, 190544, 0, 'Recipe: Large Blue Rocket'),
(21728, 190545, 0, 'Recipe: Large Green Rocket'),
(21729, 190546, 0, 'Recipe: Large Red Rocket'),
(21730, 190547, 0, 'Recipe: Blue Rocket Cluster'),
(21731, 190548, 0, 'Recipe: Green Rocket Cluster'),
(21732, 190549, 0, 'Recipe: Red Rocket Cluster'),
(21733, 190553, 0, 'Recipe: Large Blue Rocket Cluster'),
(21734, 190554, 0, 'Recipe: Large Green Rocket Cluster'),
(21735, 190555, 0, 'Recipe: Large Red Rocket Cluster'),
(21737, 190551, 0, 'Recipe: Cluster Launcher'),
(21738, 190550, 0, 'Recipe: Firework Launcher'),
(22729, 190531, 0, 'Recipe: Steam Tonk Controller'),
(32381, 190464, 0, 'Recipe: Fused Wiring'),
(44918, 190551, 0, 'Recipe: Cluster Launcher'),
(44919, 190550, 0, 'Recipe: Firework Launcher');

-- Добыча: чертёж или книга занимает строку схемы с тем же шансом.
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

-- Условие игрового навыка к книгам не относится.
DELETE c FROM `conditions` c JOIN `ap_tmp_plan` p ON p.`plan` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` IN (1, 4, 5, 10) AND c.`ConditionTypeOrReference` = 7 AND c.`ConditionValue1` = 202;

-- Книги эскизов инженера уходят от торговцев тканью и кожей.
-- Не затрагиваются книги на месте схем: за репутацию у «Рин'вошо Торговец» (14921) и с ограниченным запасом.
DELETE FROM `npc_vendor` WHERE `entry` <> 14921 AND `maxcount` = 0 AND `item` IN (195302, 196015, 197326, 197332, 197336, 197894, 197895, 197897, 197900, 197902, 197904, 197905, 197907, 197908, 197918, 197924, 197931, 197934, 197962, 197963, 197964);

-- Торговцы: чертёж или книга вместо схемы, запас, особая цена и условия сохраняются.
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

-- Книги торговцев зон: книги схем и книги без источника, требуемый уровень изделия.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book`;
CREATE TEMPORARY TABLE `ap_tmp_book` (`book` int unsigned PRIMARY KEY, `level` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_book` SELECT `book`, `level`, `comment` FROM `ap_tmp_plan` WHERE `level` > 0;
INSERT INTO `ap_tmp_book` VALUES
(199604, 5, 'Recipe: Rough Boomstick'),
(199735, 10, 'Recipe: Flying Tiger Goggles'),
(199607, 16, 'Recipe: Deadly Blunderbuss'),
(199610, 21, 'Recipe: Silver-plated Shotgun'),
(197326, 25, 'Recipe: Green Tinted Goggles'),
(196015, 35, 'Recipe: Goblin Mining Helmet'),
(197894, 35, 'Recipe: Fire Goggles'),
(197895, 35, 'Recipe: Goblin Construction Helmet'),
(197897, 35, 'Recipe: Gnomish Goggles'),
(199619, 36, 'Recipe: Mithril Blunderbuss'),
(197904, 41, 'Recipe: Rose Colored Goggles'),
(197907, 41, 'Recipe: Goblin Rocket Helmet'),
(197908, 41, 'Recipe: Gnomish Mind Control Cap'),
(197962, 41, 'Recipe: Green Lens of the Whale'),
(197963, 41, 'Recipe: Green Lens of the Eagle'),
(197964, 41, 'Recipe: Green Lens of the Owl');

-- Торговцы зон: диапазон уровней зоны.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY, `level_min` int unsigned, `level_max` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(1250, 1, 10), -- Элвиннский лес: Дрейк Линдгрен
(1702, 1, 10), -- Дун Морог: Бронк Пропойца
(1694, 1, 10), -- Дун Морог: Лослор Рудж
(3608, 1, 10), -- Тельдрассил: Альдия
(17222, 1, 10), -- Остров Лазурной Дымки: Механолог Даэло
(11025, 1, 10), -- Дуротар: Мукдрак
(10993, 1, 10), -- Мулгор: Твизвик Пружинаждак
(2134, 1, 10), -- Тирисфальские леса: Миссис Винтерс
(16260, 1, 10), -- Леса Вечной Песни: Арайна
(8934, 10, 20), -- Западный Край: Кристофер Хьюэн
(3290, 10, 20), -- Лок Модан: Сыщ Жужело
(11037, 10, 20), -- Темные берега: Дженна Лемкенилли
(18811, 10, 20), -- Остров Кровавой Дымки: Мериаад
(2140, 10, 20), -- Серебряный бор: Эдвин Харли
(16187, 10, 20), -- Призрачные земли: Интендант Лимель
(3494, 10, 25), -- Степи: Оловень
(8738, 10, 25), -- Степи: Вазарио Цепесмаз
(3495, 10, 25), -- Степи: Заглушестер
(791, 15, 25), -- Красногорье: Линдси Ашлок
(4086, 15, 27), -- Когтистые горы: Виеникс
(1676, 18, 30), -- Сумеречный лес: Финбус Шестерлязг
(3133, 18, 30), -- Сумеречный лес: Гербель Бульхольм
(3955, 18, 30), -- Ясеневый лес: Шандрина
(1448, 20, 30), -- Болотина: Нил Аллен
(2682, 20, 30), -- Болотина: Фрадд Бынструмент
(3541, 20, 30), -- Предгорья Хилсбрада: Сара Рэйкрофт
(2401, 20, 30), -- Предгорья Хилсбрада: Кайрен Священный Прах
(6730, 25, 35), -- Тысяча Игл: Джинки Дзыньбламбум
(2684, 30, 40), -- Альтеракские горы: Ризз Болтень
(2808, 30, 40), -- Нагорье Арати: Викки Лонсав
(2820, 30, 40), -- Нагорье Арати: Грауд
(12960, 30, 40), -- Пустоши: Кристи Гальванис
(12027, 30, 40), -- Пустоши: Тукк
(7406, 30, 45), -- Тернистая долина: Карлс Пропеллерз
(2685, 30, 45), -- Тернистая долина: Мазк Карабинс
(2687, 30, 45), -- Тернистая долина: Гназ Огнепых
(2908, 35, 45), -- Бесплодные земли: Граул
(4896, 35, 45), -- Пылевые топи: Милла Сердия
(8126, 40, 50), -- Танарис: Никс Шепружин
(8736, 40, 50), -- Танарис: Жужжер Скрепокрыл
(2688, 40, 50), -- Внутренние земли: Руппо Свистопуль
(14637, 40, 50), -- Фералас: Зорбин Дребезгун
(8678, 45, 55), -- Азшара: Джуби Прибамбас
(12959, 48, 55), -- Кратер Ун'Горо: Нергал
(2803, 48, 55), -- Оскверненный лес: Малиген
(2806, 48, 55), -- Оскверненный лес: Тюкн
(9544, 50, 58), -- Пылающие степи: Юка Крутипроб
(11185, 53, 60), -- Зимние Ключи: Ксиззер Шумоболт
(12941, 53, 60), -- Восточные Чумные земли: Джез Фарлен
(12021, 55, 60), -- Лунная поляна: Даолин Летний Лист
(15179, 55, 60); -- Силитус: Мишта
DELETE v FROM `npc_vendor` v JOIN `ap_tmp_seller` s ON s.`entry` = v.`entry` JOIN `ap_tmp_book` b ON b.`book` = v.`item` AND b.`level` BETWEEN s.`level_min` AND s.`level_max`;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, b.`book`, 0, 0, 0, 0 FROM `ap_tmp_seller` s JOIN `ap_tmp_book` b ON b.`level` BETWEEN s.`level_min` AND s.`level_max`;
DROP TEMPORARY TABLE `ap_tmp_seller`;
DROP TEMPORARY TABLE `ap_tmp_book`;
DROP TEMPORARY TABLE `ap_tmp_plan`;

-- «Плетеный капюшон из оскверненного железа» (23493): книга у мастеров кожевничества Полуострова Адского Пламени.
DELETE FROM `npc_vendor` WHERE `item` = 196036;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`) VALUES
(18754, 0, 196036, 0, 0, 0, 0), -- Барим Треснувшее Копыто
(18771, 0, 196036, 0, 0, 0, 0); -- Брумман
