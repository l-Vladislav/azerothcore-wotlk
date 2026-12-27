-- Задания кузнеца принимают основы верстака, чертежи «Кузнечных изделий» убираются из продажи и сундуков (#405)
-- Требуемые предметы: предмет игры, основа.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_base`;
CREATE TEMPORARY TABLE `ap_tmp_base` (`quest` int unsigned, `item` int unsigned, `base` int unsigned, PRIMARY KEY (`quest`, `item`));
INSERT INTO `ap_tmp_base` VALUES
(1578, 2845, 180312), -- Медный топор
(1578, 2851, 181084), -- Медный плетеный пояс - Простой плетеный пояс
(1618, 6214, 180909), -- Тяжелая медная кувалда
(1618, 2857, 181377), -- Рунический медный пояс - Кольчужный пояс
(2751, 7957, 180686), -- Бронзовый длинный меч
(2752, 7956, 180941), -- Бронзовый боевой молот
(2752, 7958, 180796), -- Бронзовый боевой топор
(2753, 3835, 181731), -- Зеленые железные наручи - Полированные чешуйчатые наручи
(2756, 7922, 182075), -- Стальной латный шлем - Закаленный латный шлем
(2758, 6040, 182495), -- Золотые чешуйчатые наручи - Закаленные латные наручи
(7891, 3835, 181731); -- Зеленые железные наручи - Полированные чешуйчатые наручи
UPDATE `quest_template` q JOIN `ap_tmp_base` b ON b.`quest` = q.`ID` AND b.`item` = q.`RequiredItemId1` SET q.`RequiredItemId1` = b.`base`;
UPDATE `quest_template` q JOIN `ap_tmp_base` b ON b.`quest` = q.`ID` AND b.`item` = q.`RequiredItemId2` SET q.`RequiredItemId2` = b.`base`;
DROP TEMPORARY TABLE `ap_tmp_base`;

-- Тексты заданий, английские.
UPDATE `quest_template` SET `LogDescription` = REPLACE(`LogDescription`, '6 Copper Chain Belts', '6 Unadorned Chain Belts'),
  `QuestDescription` = REPLACE(`QuestDescription`, 'copper axes and copper chain belts', 'copper axes and unadorned chain belts') WHERE `ID` = 1578;
UPDATE `quest_template` SET `LogDescription` = REPLACE(`LogDescription`, '4 Runed Copper Belts', '4 Chainmail Belts') WHERE `ID` = 1618;
UPDATE `quest_template` SET `LogDescription` = REPLACE(`LogDescription`, 'four Green Iron Bracers', 'four Polished Scale Bracers'),
  `QuestDescription` = REPLACE(`QuestDescription`, 'four green iron bracers', 'four polished scale bracers') WHERE `ID` = 2753;
UPDATE `quest_template` SET `LogDescription` = REPLACE(`LogDescription`, 'four Steel Plate Helms', 'four Tempered Plate Helms'),
  `QuestDescription` = REPLACE(`QuestDescription`, 'four steel helms', 'four tempered plate helms') WHERE `ID` = 2756;
UPDATE `quest_template` SET `LogDescription` = REPLACE(`LogDescription`, 'six Golden Scale Bracers', 'six Tempered Plate Bracers'),
  `QuestDescription` = REPLACE(`QuestDescription`, 'six golden scale bracers', 'six tempered plate bracers') WHERE `ID` = 2758;
UPDATE `quest_template` SET `LogTitle` = 'Polished Scale Bracers' WHERE `ID` = 7891;
UPDATE `quest_request_items` SET `CompletionText` = REPLACE(`CompletionText`, 'green iron bracers', 'polished scale bracers') WHERE `ID` = 7891;

-- Тексты заданий, русские.
UPDATE `quest_template_locale` SET `Objectives` = REPLACE(`Objectives`, '6 медных плетеных поясов', '6 простых плетеных поясов'),
  `Details` = REPLACE(`Details`, 'медных топоров и плетеных поясов', 'медных топоров и простых плетеных поясов') WHERE `ID` = 1578 AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Objectives` = REPLACE(`Objectives`, '4 рунических медных пояса', '4 кольчужных пояса') WHERE `ID` = 1618 AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Objectives` = REPLACE(`Objectives`, '4 пары зеленых железных наручей', '4 пары полированных чешуйчатых наручей'),
  `Details` = REPLACE(`Details`, '4 пары зеленых железных наручей', '4 пары полированных чешуйчатых наручей') WHERE `ID` = 2753 AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Objectives` = REPLACE(`Objectives`, '4 стальных латных шлема', '4 закаленных латных шлема'),
  `Details` = REPLACE(`Details`, '4 стальных латных шлема', '4 закаленных латных шлема') WHERE `ID` = 2756 AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Objectives` = REPLACE(`Objectives`, '6 пар золотых чешуйчатых наручей', '6 пар закаленных латных наручей'),
  `Details` = REPLACE(`Details`, 'шесть пар золотых чешуйчатых наручей', 'шесть пар закаленных латных наручей') WHERE `ID` = 2758 AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Title` = 'Полированные чешуйчатые наручи' WHERE `ID` = 7891 AND `locale` = 'ruRU';
UPDATE `quest_request_items_locale` SET `CompletionText` = REPLACE(`CompletionText`,
  'Как насчет зеленых железных браслетов, $N? Ты сможешь сделать мне зеленые железные наручи?',
  'Как насчет полированных чешуйчатых наручей, $N? Ты сможешь сделать мне такие наручи?') WHERE `ID` = 7891 AND `locale` = 'ruRU';

-- Чертежи «Кузнечных изделий».
DELETE FROM `npc_vendor` WHERE `item` BETWEEN 190279 AND 190288;
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN 1899001 AND 1899011 AND `Reference` = 0 AND `Item` BETWEEN 190279 AND 190288;
