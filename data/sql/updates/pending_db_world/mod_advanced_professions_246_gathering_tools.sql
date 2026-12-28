-- mod-advanced-professions: инструменты добычи верстака (#437).
-- Предметы 185012-185024 ведет admin_panel_items.sql.
UPDATE `item_template` SET `name` = 'Copper Mining Pick' WHERE `entry` = 2901;
UPDATE `item_template` SET `name` = 'Copper Skinning Knife' WHERE `entry` = 7005;
UPDATE `item_template_locale` SET `Name` = 'Медная кирка' WHERE `ID` = 2901 AND `locale` = 'ruRU';
UPDATE `item_template_locale` SET `Name` = 'Медный нож' WHERE `ID` = 7005 AND `locale` = 'ruRU';

INSERT IGNORE INTO `ap_gathering_tool` (`entry`, `skill_id`, `tier`) VALUES
(185012, 182, 1), -- Медный серп
(185013, 182, 2), -- Бронзовый серп
(185014, 186, 2), -- Бронзовая кирка
(185015, 393, 2), -- Бронзовый нож
(185016, 182, 3), -- Железный серп
(185017, 186, 3), -- Железная кирка
(185018, 393, 3), -- Железный нож
(185019, 182, 4), -- Мифриловый серп
(185020, 186, 4), -- Мифриловая кирка
(185021, 393, 4), -- Мифриловый нож
(185022, 182, 5), -- Ториевый серп
(185023, 186, 5), -- Ториевая кирка
(185024, 393, 5); -- Ториевый нож
