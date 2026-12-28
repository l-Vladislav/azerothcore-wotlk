-- mod-advanced-professions: рисунки шлемов, наплечников и плащей из кожи и ткани.
-- Номер 905: файл применяется после _2_data.

UPDATE `ap_item_type` SET `sheet_art` = CONCAT('item-', `code`)
WHERE `id` IN (23, 24, 33, 36, 37, 44) AND `sheet_art` <> CONCAT('item-', `code`);
UPDATE `ap_config` SET `value` = `value` + 1 WHERE `name` IN ('catalog_version', 'static_version') AND ROW_COUNT() > 0;
