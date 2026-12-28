-- Чертежи алхимии: учителя, торговцы зон, сундуки, замена рецептов игры, задания (#420)
-- Классическим рецептам учителя не обучают; ступени навыка и рецепты Запределья и Нордскола остаются.
DELETE FROM `trainer_spell` WHERE `ReqSkillLine` = 171 AND `SpellId` IN (2331, 2332, 2334, 2337, 3170, 3171, 3173, 3176, 3177, 3447, 3448, 3450, 3452, 7179, 7181, 7836, 7837, 7841, 7845, 11448, 11449, 11450, 11451, 11457, 11460, 11461, 11465, 11467, 11478, 12609, 15833, 17551, 22808);

-- Учителя алхимии классических зон обучают и продают чертежи.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 145 WHERE `entry` IN (1215, 1246, 1386, 1470, 2132, 2391, 2837, 3009, 3184, 3347, 3603, 3964, 4160, 4609, 4611, 4900, 5177, 5499, 5500, 7948, 11041, 11042, 11044, 11046, 11047, 16161, 16642, 16723, 17215);
DELETE FROM `gossip_menu_option` WHERE `OptionID` = 1 AND `MenuID` IN (4110, 4111, 4112, 4114, 4115, 4116, 4117, 4118, 4119, 4121, 4122, 4123, 4125, 4126, 4127, 4128, 4129, 4130, 4131, 4132, 4133, 4134, 4201, 7384, 8733, 8863);
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcFlag`) VALUES
(4110, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4111, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4112, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4114, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4115, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4116, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4117, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4118, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4119, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4121, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4122, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4123, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4125, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4126, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4127, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4128, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4129, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4130, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4131, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4132, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4133, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4134, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(4201, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(7384, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(8733, 1, 1, 'I want to browse your goods.', 3370, 3, 128),
(8863, 1, 1, 'I want to browse your goods.', 3370, 3, 128);
-- «Дедал» (17215): сценарий возвращает флаги вместе с торговлей.
UPDATE `smart_scripts` SET `action_param1` = 211 WHERE `entryorguid` = 17215 AND `source_type` = 0 AND `id` = 1 AND `action_type` = 81;

-- Чертежи: навык рецепта.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `skill` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190643, 0, 'Recipe: Minor Healing Potion'),
(190644, 50, 'Recipe: Minor Mana Potion'),
(190645, 50, 'Recipe: Minor Rejuvenation Potion'),
(190647, 25, 'Recipe: Lesser Healing Potion'),
(190651, 50, 'Recipe: Swim Speed Potion'),
(190652, 75, 'Recipe: Healing Potion'),
(190654, 75, 'Recipe: Lesser Mana Potion'),
(190658, 100, 'Recipe: Greater Healing Potion'),
(190659, 100, 'Recipe: Mana Potion'),
(190660, 100, 'Recipe: Lesser Invisibility Potion'),
(190665, 125, 'Recipe: Greater Mana Potion'),
(190668, 150, 'Recipe: Superior Healing Potion'),
(190671, 150, 'Recipe: Dreamless Sleep Potion'),
(190689, 0, 'Recipe: Elixir of Lion''s Strength'),
(190690, 0, 'Recipe: Elixir of Minor Defense'),
(190691, 0, 'Recipe: Weak Troll''s Blood Elixir'),
(190693, 25, 'Recipe: Elixir of Minor Fortitude'),
(190694, 50, 'Recipe: Elixir of Wisdom'),
(190695, 50, 'Recipe: Elixir of Water Breathing'),
(190697, 75, 'Recipe: Strong Troll''s Blood Elixir'),
(190698, 100, 'Recipe: Elixir of Defense'),
(190700, 100, 'Recipe: Elixir of Firepower'),
(190702, 100, 'Recipe: Elixir of Fortitude'),
(190704, 125, 'Recipe: Elixir of Agility'),
(190707, 125, 'Recipe: Elixir of Greater Defense'),
(190708, 125, 'Recipe: Catseye Elixir'),
(190709, 150, 'Recipe: Elixir of Greater Water Breathing'),
(190710, 150, 'Recipe: Elixir of Detect Undead'),
(190711, 150, 'Recipe: Arcane Elixir'),
(190712, 150, 'Recipe: Elixir of Greater Intellect'),
(190714, 150, 'Recipe: Elixir of Greater Agility'),
(190718, 150, 'Recipe: Elixir of Detect Demon'),
(190742, 50, 'Recipe: Blackmouth Oil'),
(190743, 75, 'Recipe: Fire Oil'),
(190746, 125, 'Recipe: Oil of Immolation'),
(190749, 150, 'Recipe: Stonescale Oil');

-- Продавцы: навык рецептов от и до.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY, `skill_min` int unsigned, `skill_max` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(1215, 0, 50), -- Начальные учителя: Алхимик Маллори
(1246, 0, 50), -- Начальные учителя: Восур Брактел
(1470, 0, 50), -- Начальные учителя: Гхак Целитель
(3603, 0, 50), -- Начальные учителя: Циндра Ласковый Шепот
(5500, 0, 50), -- Начальные учителя: Тель'Атир
(11041, 0, 50), -- Начальные учителя: Милла Фаранкора
(17215, 0, 50), -- Начальные учителя: Дедал
(2132, 0, 50), -- Начальные учителя: Каролай Аниса
(3184, 0, 50), -- Начальные учителя: Мяо'зан
(11044, 0, 50), -- Начальные учителя: Доктор Мартин Фелбен
(11046, 0, 50), -- Начальные учителя: Вуут
(11047, 0, 50), -- Начальные учителя: Крей
(16161, 0, 50), -- Начальные учителя: Чародей Шинатрен
(16723, 0, 125), -- Умельцы, в городе нет начального учителя: Луск
(16642, 0, 125), -- Умельцы, в городе нет начального учителя: Камберон
(3964, 50, 125), -- Умельцы: Кайланна
(4900, 50, 125), -- Умельцы: Алхимик Наретт
(5177, 50, 125), -- Умельцы: Талли Гонобобельзз
(5499, 50, 125), -- Умельцы: Лилиссия Ночной Бриз
(11042, 50, 125), -- Умельцы: Сильванна Лесная Луна
(2391, 50, 125), -- Умельцы: Серж Хинотт
(3009, 50, 125), -- Умельцы: Бена Заиндевевшее Копыто
(3347, 50, 125), -- Умельцы: Йелмак
(4609, 50, 125), -- Умельцы: Доктор Марш
(2837, 50, 125), -- Умельцы: Джаксин Чун
(4160, 100, 150), -- Искусники: Айнетиль
(4611, 100, 150), -- Искусники: Доктор Герберт Галси
(7948, 125, 150), -- Мастера: Кайланна Шепот Ветра
(1386, 125, 150), -- Мастера: Рогвар
(1250, 0, 25), -- Элвиннский лес: Дрейк Линдгрен
(1691, 0, 25), -- Дун Морог: Крег Бильмн
(3608, 0, 25), -- Тельдрассил: Альдия
(17490, 0, 25), -- Остров Лазурной Дымки: Эрг из племени Тихвой
(3168, 0, 25), -- Дуротар: Флакк
(3081, 0, 25), -- Мулгор: Вунна Темная Грива
(2134, 0, 25), -- Тирисфальские леса: Миссис Винтерс
(16260, 0, 25), -- Леса Вечной Песни: Арайна
(8934, 50, 75), -- Западный Край: Кристофер Хьюэн
(1474, 50, 75), -- Лок Модан: Ранн Пламепряд
(4189, 50, 75), -- Темные берега: Вальдарон
(18811, 50, 75), -- Остров Кровавой Дымки: Мериаад
(2140, 50, 75), -- Серебряный бор: Эдвин Харли
(16187, 50, 75), -- Призрачные земли: Интендант Лимель
(3499, 50, 100), -- Степи: Раник
(791, 75, 100), -- Красногорье: Линдси Ашлок
(4086, 75, 100), -- Когтистые горы: Виеникс
(1672, 100, 100), -- Сумеречный лес: Логан Эва
(3955, 100, 100), -- Ясеневый лес: Шандрина
(1448, 100, 100), -- Болотина: Нил Аллен
(3541, 100, 100), -- Предгорья Хилсбрада: Сара Рэйкрофт
(2401, 100, 100), -- Предгорья Хилсбрада: Кайрен Священный Прах
(4877, 100, 125), -- Тысяча Игл: Джандия
(6730, 100, 125), -- Тысяча Игл: Джинки Дзыньбламбум
(2684, 125, 125), -- Альтеракские горы: Ризз Болтень
(2808, 125, 125), -- Нагорье Арати: Викки Лонсав
(2820, 125, 125), -- Нагорье Арати: Грауд
(12960, 125, 125), -- Пустоши: Кристи Гальванис
(12027, 125, 125), -- Пустоши: Тукк
(2672, 125, 150), -- Тернистая долина: Трусишка Кросби
(1148, 125, 150), -- Тернистая долина: Неррист
(989, 150, 150), -- Болото Печали: Баналаш
(2908, 150, 150), -- Бесплодные земли: Граул
(4896, 150, 150), -- Пылевые топи: Милла Сердия
(6568, 150, 150), -- Танарис: Визглик
(12958, 150, 150), -- Внутренние земли: Гиджет Свистопулька
(14637, 150, 150); -- Фералас: Зорбин Дребезгун

DELETE v FROM `npc_vendor` v JOIN `ap_tmp_blueprint` b ON b.`item` = v.`item`;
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

-- Рецепт игры и чертеж.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_plan`;
CREATE TEMPORARY TABLE `ap_tmp_plan` (`plan` int unsigned PRIMARY KEY, `book` int unsigned, `comment` varchar(255), KEY (`book`));
INSERT INTO `ap_tmp_plan` VALUES
(2553, 190692, 'Recipe: Elixir of Minor Agility'),
(2555, 190648, 'Recipe: Swiftness Potion'),
(3393, 190653, 'Recipe: Minor Magic Resistance Potion'),
(3394, 190655, 'Recipe: Potion of Curing'),
(3395, 190673, 'Recipe: Limited Invulnerability Potion'),
(3396, 190699, 'Recipe: Elixir of Lesser Agility'),
(3830, 190702, 'Recipe: Elixir of Fortitude'),
(3831, 190703, 'Recipe: Major Troll''s Blood Elixir'),
(3832, 190706, 'Recipe: Elixir of Detect Lesser Invisibility'),
(4597, 190646, 'Recipe: Discolored Healing Potion'),
(4624, 190669, 'Recipe: Lesser Stoneshield Potion'),
(5640, 190649, 'Recipe: Rage Potion'),
(5642, 190657, 'Recipe: Free Action Potion'),
(5643, 190662, 'Recipe: Great Rage Potion'),
(6053, 190650, 'Recipe: Holy Protection Potion'),
(6054, 190656, 'Recipe: Shadow Protection Potion'),
(6055, 190661, 'Recipe: Fire Protection Potion'),
(6056, 190663, 'Recipe: Frost Protection Potion'),
(6057, 190664, 'Recipe: Nature Protection Potion'),
(6068, 190744, 'Recipe: Shadow Oil'),
(6211, 190701, 'Recipe: Elixir of Ogre''s Strength'),
(6663, 190696, 'Recipe: Elixir of Giant Growth'),
(9293, 190667, 'Recipe: Magic Resistance Potion'),
(9294, 190670, 'Recipe: Wildvine Potion'),
(9295, 190672, 'Recipe: Invisibility Potion'),
(9296, 190713, 'Recipe: Gift of Arthas'),
(9297, 190715, 'Recipe: Elixir of Dream Vision'),
(9298, 190716, 'Recipe: Elixir of Giants'),
(9300, 190717, 'Recipe: Elixir of Demonslaying'),
(9301, 190719, 'Recipe: Elixir of Shadow Power'),
(9302, 190748, 'Recipe: Ghost Dye'),
(9303, 190747, 'Recipe: Philosopher''s Stone'),
(12958, 190738, 'Recipe: Arcanite Bar'),
(13476, 190674, 'Recipe: Mighty Rage Potion'),
(13477, 190675, 'Recipe: Superior Mana Potion'),
(13478, 190721, 'Recipe: Elixir of Superior Defense'),
(13479, 190722, 'Recipe: Elixir of the Sages'),
(13480, 190676, 'Recipe: Major Healing Potion'),
(13481, 190723, 'Recipe: Elixir of Brute Force'),
(13482, 190734, 'Recipe: Essence of Fire from Essence of Air'),
(13483, 190732, 'Recipe: Essence of Earth from Essence of Fire'),
(13484, 190735, 'Recipe: Essence of Water from Essence of Earth'),
(13485, 190737, 'Recipe: Essence of Air from Essence of Water'),
(13486, 190736, 'Recipe: Essence of Water from Essence of Undeath'),
(13487, 190740, 'Recipe: Essence of Undeath from Essence of Water'),
(13488, 190733, 'Recipe: Essence of Earth from Living Essence'),
(13489, 190739, 'Recipe: Living Essence from Essence of Earth'),
(13490, 190678, 'Recipe: Greater Stoneshield Potion'),
(13491, 190725, 'Recipe: Elixir of the Mongoose'),
(13492, 190679, 'Recipe: Purification Potion'),
(13493, 190726, 'Recipe: Greater Arcane Elixir'),
(13494, 190682, 'Recipe: Greater Fire Protection Potion'),
(13495, 190681, 'Recipe: Greater Frost Protection Potion'),
(13496, 190683, 'Recipe: Greater Nature Protection Potion'),
(13497, 190685, 'Recipe: Greater Arcane Protection Potion'),
(13499, 190684, 'Recipe: Greater Shadow Protection Potion'),
(13501, 190686, 'Recipe: Major Mana Potion'),
(13518, 190687, 'Recipe: Potion of Petrification'),
(13519, 190728, 'Recipe: Flask of the Titans'),
(13520, 190729, 'Recipe: Flask of Distilled Wisdom'),
(13521, 190730, 'Recipe: Flask of Supreme Power'),
(13522, 190731, 'Recipe: Flask of Chromatic Resistance'),
(14634, 190745, 'Recipe: Frost Oil'),
(17709, 190705, 'Recipe: Elixir of Frost Power'),
(18257, 190688, 'Recipe: Major Rejuvenation Potion'),
(20011, 190724, 'Recipe: Mageblood Elixir'),
(20012, 190677, 'Recipe: Greater Dreamless Sleep Potion'),
(20013, 190680, 'Recipe: Living Action Potion'),
(20014, 190727, 'Recipe: Mighty Troll''s Blood Elixir'),
(20761, 190741, 'Recipe: Elemental Fire'),
(21547, 190720, 'Recipe: Elixir of Greater Firepower'),
(31354, 190728, 'Recipe: Flask of the Titans'),
(31355, 190730, 'Recipe: Flask of Supreme Power'),
(31356, 190729, 'Recipe: Flask of Distilled Wisdom'),
(31357, 190731, 'Recipe: Flask of Chromatic Resistance');

-- Добыча: чертеж занимает строку рецепта с тем же шансом.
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

-- Условие игрового навыка к чертежам не относится.
DELETE c FROM `conditions` c JOIN `ap_tmp_plan` p ON p.`plan` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` IN (1, 4, 5, 10) AND c.`ConditionTypeOrReference` = 7 AND c.`ConditionValue1` = 171;

-- Торговцы: запас, особая цена, условия и репутация сохраняются.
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
WHERE i.`RequiredReputationFaction` > 0 AND p.`plan` NOT IN (31354, 31355, 31356, 31357);

-- Настои есть и в добыче: репутацию проверяет условие торговца, а не предмет.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 23 AND `SourceEntry` IN (190728, 190729, 190730, 190731);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `ConditionTypeOrReference`, `ConditionValue1`, `ConditionValue2`, `Comment`) VALUES
(23, 21432, 190728, 5, 935, 128, 'Almaador - Only sell item if Exalted with The Sha''tar'),
(23, 21643, 190730, 5, 989, 128, 'Alurmi - Only sell item if Exalted with Keepers of Time'),
(23, 17904, 190729, 5, 942, 128, 'Fedryen Swiftspear - Only sell item if Exalted with Cenarion Expedition'),
(23, 21655, 190731, 5, 1011, 128, 'Nakodu - Only sell item if Exalted with Lower City');

-- Награды заданий.
UPDATE `quest_template` t JOIN `ap_tmp_plan` p ON p.`plan` = t.`RewardItem1` SET t.`RewardItem1` = p.`book`;
DROP TEMPORARY TABLE `ap_tmp_plan`;

-- Задания алхимика: уровень вместо навыка, чертеж вместо обучения рецепту игры.
UPDATE `quest_template_addon` SET `RequiredSkillID` = 0, `RequiredSkillPoints` = 0 WHERE `ID` IN (715, 1581, 2203, 2501) AND `RequiredSkillID` IN (0, 171);
UPDATE `quest_template` SET `MinLevel` = 33 WHERE `ID` = 715;
UPDATE `quest_template` SET `MinLevel` = 32 WHERE `ID` IN (2203, 2501);
UPDATE `quest_template` SET `RewardDisplaySpell` = 0, `RewardSpell` = 0, `RewardItem1` = 190666, `RewardAmount1` = 1 WHERE `ID` IN (2203, 2501);

-- Разговор «Генри Штерн» (8696) рецепту алхимии не обучает.
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 1443 AND `OptionID` IN (1, 3);
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 1443 AND `OptionID` IN (1, 3);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (1442, 1502);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 1443 AND `SourceEntry` IN (1, 3);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8696 AND `id` = 1;
