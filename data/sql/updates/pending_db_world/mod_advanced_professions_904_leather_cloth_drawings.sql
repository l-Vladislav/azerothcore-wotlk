-- mod-advanced-professions: рисунки чертежей кожаных и тканевых изделий (#423).
-- Номер 904: файл применяется после _2_data.

UPDATE `ap_item_type` SET `sheet_art` = CONCAT('item-', `code`)
WHERE `id` IN (25, 26, 27, 28, 29, 30, 32, 38, 39, 40, 41, 42, 43, 45) AND `sheet_art` <> CONCAT('item-', `code`);
UPDATE `ap_config` SET `value` = `value` + 1 WHERE `name` IN ('catalog_version', 'static_version') AND ROW_COUNT() > 0;
