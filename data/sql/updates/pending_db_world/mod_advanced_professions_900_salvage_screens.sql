-- mod-advanced-professions: разбор на станках профессий (#388).
-- Номер 900: файл применяется после _39, _57, _64 и _65, которые заводят станки.
-- Бит 16 в ap_profession.screens: станок открывает вкладку «Разбор».

UPDATE `ap_profession` SET `screens` = `screens` | 16 WHERE `code` IN ('smelting', 'spinning', 'tanning');

UPDATE `ap_profession` SET `enabled` = 0 WHERE `code` = 'salvage';
UPDATE `ap_station` SET `enabled` = 0 WHERE `code` = 'salvage_table';
