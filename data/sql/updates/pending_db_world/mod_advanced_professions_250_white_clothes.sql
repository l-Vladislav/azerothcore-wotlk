-- Белая одежда ткани и кожи - ковочные основы: задания, добыча и источники чертежей (#450)
-- Задания принимают изделие основы обычного качества.
UPDATE `quest_template` SET `RequiredItemId3` = 132270 WHERE `ID` = 565 AND `RequiredItemId3` = 3719; -- Плащ жителя холмов
UPDATE `quest_template` SET `RequiredItemId1` = 132266 WHERE `ID` = 1582 AND `RequiredItemId1` = 4239; -- Тисненые кожаные перчатки
UPDATE `quest_template` SET `RequiredItemId3` = 132268 WHERE `ID` = 1582 AND `RequiredItemId3` = 2310; -- Тисненый кожаный плащ
UPDATE `quest_template` SET `RequiredItemId1` = 132261 WHERE `ID` = 7882 AND `RequiredItemId1` = 2314; -- Утяжеленный кожаный доспех
UPDATE `quest_template` SET `RequiredItemId1` = 132263 WHERE `ID` = 7883 AND `RequiredItemId1` = 5739; -- Варварская портупея

-- Статы именных предметов под камни основы ilvl 37.
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 7111 AND `stat_type2` = 5 AND `stat_value2` = 8;
UPDATE `item_template` SET `stat_value3` = 10 WHERE `entry` = 7111 AND `stat_type3` = 6 AND `stat_value3` = 8;
UPDATE `item_template` SET `stat_value1` = 10 WHERE `entry` = 4038 AND `stat_type1` = 7 AND `stat_value1` = 8;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 4038 AND `stat_type2` = 5 AND `stat_value2` = 8;

-- Таблица ссылок книги: рулон основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` = 1987380;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1987380, 198738, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Robe of Doan'),
(1987380, 4339, 0, 33.3333, 0, 1, 1, 1, 1, 'Bolt of Mageweave'),
(1987380, 7971, 0, 0, 0, 1, 1, 1, 1, 'Black Pearl');

-- Чертеж «Парадные ботинки» (190423): навык 0 вместо 125, продавцы и сундуки ступени 0.
DELETE FROM `npc_vendor` WHERE `item` = 190423;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT `entry`, 0, 190423, 0, 0, 0, 0 FROM (SELECT DISTINCT `entry` FROM `npc_vendor` WHERE `item` = 190398) s;
DELETE FROM `reference_loot_template` WHERE `Item` = 190423 AND `Entry` BETWEEN 1899001 AND 1899011;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1899001, 190423, 0, 0, 0, 1, 1, 1, 1, 'Recipe: Dress Shoes');
