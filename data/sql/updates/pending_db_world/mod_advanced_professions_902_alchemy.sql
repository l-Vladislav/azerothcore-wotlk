-- mod-advanced-professions: Алхимия на верстаке - род частей, типы, ячейки, материалы, экран (#418).
-- Номер 902: файл применяется после _2_data. Существующие строки не меняются: тип включает карточка его рецептов.
-- Бит 1024 в ap_profession.screens: алхимическая лаборатория - станок, ковки у Алхимии нет.

SET @added := 0;

INSERT IGNORE INTO `ap_part_kind` (`id`, `code`, `name_ru`, `sort`, `enabled`) VALUES
(25, 'alchemy_raw', 'Сырье алхимии', 62, 1);
SET @added := @added + ROW_COUNT();

INSERT IGNORE INTO `ap_item_type` (`id`, `code`, `name_ru`, `sub_ru`, `item_class`, `item_subclass`, `displayid`, `sheet_art`, `sort`, `enabled`, `fail_entry`, `profession_id`, `insert_mult`, `inventory_type`) VALUES
(62, 'potion', 'Зелья', 'расходуемое', 2, 14, 15714, '', 133, 0, 0, 5, 1.0, 0),
(63, 'elixir', 'Эликсиры и настои', 'расходуемое', 2, 14, 15790, '', 134, 0, 0, 5, 1.0, 0),
(64, 'transmute', 'Превращения', 'слитки и субстанции', 2, 14, 8025, '', 135, 0, 0, 5, 1.0, 0),
(65, 'alchemy_goods', 'Масла и реагенты', 'материалы', 2, 14, 18114, '', 136, 0, 0, 5, 1.0, 0);
SET @added := @added + ROW_COUNT();

-- Вымышленные окна ilvl: к типам не относится ни один предмет игры
INSERT IGNORE INTO `ap_type_subclass` (`type_id`, `item_subclass`, `ilvl_min`, `ilvl_max`) VALUES
(62, 14, 1013, 1013),
(63, 14, 1014, 1014),
(64, 14, 1015, 1015),
(65, 14, 1016, 1016);
SET @added := @added + ROW_COUNT();

INSERT IGNORE INTO `ap_type_part` (`type_id`, `idx`, `label_ru`, `required`, `part_kind_id`) VALUES
(62, 1, 'Трава', 0, 23),
(62, 2, 'Трава', 0, 23),
(62, 3, 'Сырье', 0, 25),
(62, 4, 'Сырье', 0, 25),
(62, 5, 'Колба', 0, 24),
(63, 1, 'Трава', 0, 23),
(63, 2, 'Трава', 0, 23),
(63, 3, 'Трава', 0, 23),
(63, 4, 'Сырье', 0, 25),
(63, 5, 'Колба', 1, 24),
(64, 1, 'Сырье', 1, 25),
(64, 2, 'Добавка', 0, 25),
(65, 1, 'Трава', 0, 23),
(65, 2, 'Трава', 0, 23),
(65, 3, 'Сырье', 0, 25),
(65, 4, 'Сырье', 0, 25),
(65, 5, 'Колба', 0, 24);
SET @added := @added + ROW_COUNT();

-- Трава, колба, сырье алхимии: составы 107 рецептов (#417)
INSERT IGNORE INTO `ap_material` (`profession_id`, `entry`, `role`, `part_kind_id`) VALUES
(5, 765, 'base', 23),
(5, 785, 'base', 23),
(5, 2447, 'base', 23),
(5, 2449, 'base', 23),
(5, 2450, 'base', 23),
(5, 2452, 'base', 23),
(5, 2453, 'base', 23),
(5, 3355, 'base', 23),
(5, 3356, 'base', 23),
(5, 3357, 'base', 23),
(5, 3358, 'base', 23),
(5, 3369, 'base', 23),
(5, 3818, 'base', 23),
(5, 3819, 'base', 23),
(5, 3820, 'base', 23),
(5, 3821, 'base', 23),
(5, 4625, 'base', 23),
(5, 8153, 'base', 23),
(5, 8831, 'base', 23),
(5, 8836, 'base', 23),
(5, 8838, 'base', 23),
(5, 8839, 'base', 23),
(5, 8845, 'base', 23),
(5, 8846, 'base', 23),
(5, 13463, 'base', 23),
(5, 13464, 'base', 23),
(5, 13465, 'base', 23),
(5, 13466, 'base', 23),
(5, 13467, 'base', 23),
(5, 13468, 'base', 23),
(5, 3371, 'base', 24),
(5, 3372, 'base', 24),
(5, 8925, 'base', 24),
(5, 18256, 'base', 24),
(5, 118, 'base', 25),
(5, 1288, 'base', 25),
(5, 3164, 'base', 25),
(5, 3575, 'base', 25),
(5, 3824, 'base', 25),
(5, 3858, 'base', 25),
(5, 4342, 'base', 25),
(5, 4402, 'base', 25),
(5, 5635, 'base', 25),
(5, 5637, 'base', 25),
(5, 6358, 'base', 25),
(5, 6359, 'base', 25),
(5, 6370, 'base', 25),
(5, 6371, 'base', 25),
(5, 6522, 'base', 25),
(5, 7067, 'base', 25),
(5, 7068, 'base', 25),
(5, 7070, 'base', 25),
(5, 7076, 'base', 25),
(5, 7077, 'base', 25),
(5, 7078, 'base', 25),
(5, 7080, 'base', 25),
(5, 7082, 'base', 25),
(5, 7972, 'base', 25),
(5, 9262, 'base', 25),
(5, 10286, 'base', 25),
(5, 10620, 'base', 25),
(5, 11176, 'base', 25),
(5, 12359, 'base', 25),
(5, 12363, 'base', 25),
(5, 12803, 'base', 25),
(5, 12808, 'base', 25),
(5, 13422, 'base', 25),
(5, 13423, 'base', 25);
SET @added := @added + ROW_COUNT();

UPDATE `ap_profession` SET `screens` = 1024 WHERE `code` = 'alchemy';

UPDATE `ap_config` SET `value` = `value` + 1 WHERE `name` IN ('catalog_version', 'static_version') AND @added > 0;
