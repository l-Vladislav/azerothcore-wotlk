-- mod-advanced-professions: масла стола зачаровывателя - станочная профессия (#421).
-- Номер 903: файл применяется после _2_data.
-- Бит 2048 в ap_profession.screens: масла изготавливаются серией, без навыка и неудачи.

SET @changed := 0;

INSERT IGNORE INTO `ap_profession` (`id`, `code`, `name_ru`, `station_id`, `screens`, `has_skill`, `skill_max`, `sort`, `enabled`) VALUES
(19, 'enchanting_oils', 'Масла зачаровывателя', 5, 2048, 0, 500, 65, 1);
SET @changed := @changed + ROW_COUNT();

-- Материалы составов масел
INSERT IGNORE INTO `ap_material` (`profession_id`, `entry`, `role`, `part_kind_id`)
SELECT DISTINCT 19, m.`entry`, m.`role`, m.`part_kind_id`
FROM `ap_material` m
JOIN `ap_recipe_item` i ON i.`item_entry` = m.`entry`
JOIN `ap_recipe` r ON r.`id` = i.`recipe_id` AND r.`type_id` = 61
WHERE m.`profession_id` = 6 AND m.`role` = 'base';
SET @changed := @changed + ROW_COUNT();

UPDATE `ap_item_type` SET `profession_id` = 19, `fail_entry` = 0 WHERE `id` = 61 AND `code` = 'oils';
SET @changed := @changed + ROW_COUNT();

UPDATE `ap_config` SET `value` = `value` + 1 WHERE `name` IN ('catalog_version', 'static_version') AND @changed > 0;
