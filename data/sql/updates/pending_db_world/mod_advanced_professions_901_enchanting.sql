-- mod-advanced-professions: Наложение чар на верстаке - роды частей, типы, ячейки, материалы, экраны (#409).
-- Номер 901: файл применяется после _2_data. Существующие строки не меняются: тип включает карточка его рецептов.
-- Биты 16 и 512 в ap_profession.screens: стол зачаровывателя разбирает основы с пылью.

SET @added := 0;

INSERT IGNORE INTO `ap_part_kind` (`id`, `code`, `name_ru`, `sort`, `enabled`) VALUES
(21, 'dust', 'Пыль', 58, 1),
(22, 'shard', 'Осколок', 59, 1),
(23, 'herb', 'Трава', 60, 1),
(24, 'vial', 'Колба', 61, 1);
SET @added := @added + ROW_COUNT();

INSERT IGNORE INTO `ap_item_type` (`id`, `code`, `name_ru`, `sub_ru`, `item_class`, `item_subclass`, `displayid`, `sheet_art`, `sort`, `enabled`, `fail_entry`, `profession_id`, `insert_mult`, `inventory_type`) VALUES
(58, 'staff', 'Посох', 'двуручное', 2, 10, 20390, '', 129, 0, 150000, 6, 2.0, 0),
(59, 'wand', 'Жезл', 'дальний бой', 2, 19, 18356, '', 130, 0, 150001, 6, 1.0, 0),
(60, 'offhand', 'Сфера', 'левая рука', 4, 0, 28483, '', 131, 0, 150002, 6, 1.0, 23),
(61, 'oils', 'Масла', 'расходуемое', 2, 14, 9731, '', 132, 0, 150003, 6, 1.0, 0);
SET @added := @added + ROW_COUNT();

INSERT IGNORE INTO `ap_type_subclass` (`type_id`, `item_subclass`, `ilvl_min`, `ilvl_max`) VALUES
(61, 14, 1012, 1012);
SET @added := @added + ROW_COUNT();

INSERT IGNORE INTO `ap_type_part` (`type_id`, `idx`, `label_ru`, `required`, `part_kind_id`) VALUES
(58, 1, 'Древко', 1, 2),
(58, 2, 'Обмотка', 1, 3),
(58, 3, 'Пыль', 1, 21),
(58, 4, 'Субстанция', 1, 19),
(58, 5, 'Осколок', 0, 22),
(59, 1, 'Древко', 1, 2),
(59, 2, 'Пыль', 1, 21),
(59, 3, 'Субстанция', 1, 19),
(59, 4, 'Осколок', 0, 22),
(60, 1, 'Оправа', 1, 2),
(60, 2, 'Пыль', 1, 21),
(60, 3, 'Субстанция', 1, 19),
(60, 4, 'Осколок', 0, 22),
(61, 1, 'Трава', 1, 23),
(61, 2, 'Колба', 1, 24),
(61, 3, 'Пыль', 0, 21),
(61, 4, 'Осколок', 0, 22);
SET @added := @added + ROW_COUNT();

-- Дерево, кожа, пыль, субстанция, осколок, трава, колба
INSERT IGNORE INTO `ap_material` (`profession_id`, `entry`, `role`, `part_kind_id`) VALUES
(6, 4470, 'base', 2),
(6, 11291, 'base', 2),
(6, 2318, 'base', 3),
(6, 2319, 'base', 3),
(6, 4234, 'base', 3),
(6, 4304, 'base', 3),
(6, 8170, 'base', 3),
(6, 10940, 'base', 21),
(6, 11083, 'base', 21),
(6, 11137, 'base', 21),
(6, 11176, 'base', 21),
(6, 16204, 'base', 21),
(6, 10938, 'base', 19),
(6, 10939, 'base', 19),
(6, 10998, 'base', 19),
(6, 11082, 'base', 19),
(6, 11135, 'base', 19),
(6, 11175, 'base', 19),
(6, 16203, 'base', 19),
(6, 11177, 'base', 22),
(6, 14343, 'base', 22),
(6, 14344, 'base', 22),
(6, 17034, 'base', 23),
(6, 17035, 'base', 23),
(6, 4625, 'base', 23),
(6, 8831, 'base', 23),
(6, 3371, 'base', 24),
(6, 3372, 'base', 24),
(6, 8925, 'base', 24),
(6, 18256, 'base', 24);
SET @added := @added + ROW_COUNT();

-- Камни и катализаторы - те же, что у Инженерного дела
INSERT IGNORE INTO `ap_material` (`profession_id`, `entry`, `role`, `stat_type`, `stat_value`, `name_ru`, `enabled`,
    `ilvl_min`, `ilvl_max`, `part_kind_id`, `insert_type_id`, `quality_min`, `quality_max`)
SELECT 6, `entry`, `role`, `stat_type`, `stat_value`, `name_ru`, `enabled`,
    `ilvl_min`, `ilvl_max`, `part_kind_id`, `insert_type_id`, `quality_min`, `quality_max`
FROM `ap_material` WHERE `profession_id` = 9 AND `role` IN ('insert', 'catalyst');
SET @added := @added + ROW_COUNT();

UPDATE `ap_profession` SET `screens` = `screens` | 528 WHERE `code` = 'enchanting';

UPDATE `ap_config` SET `value` = `value` + 1 WHERE `name` IN ('catalog_version', 'static_version') AND @added > 0;
