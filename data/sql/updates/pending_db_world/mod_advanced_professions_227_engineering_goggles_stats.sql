-- Инженерные очки: статы, рейтинги, сила заклинаний и сопротивления 90 % от исходных (#400).
-- Величина из заклинания предмета записывается статом, заклинание с предмета снимается.
-- У 4373, 10545 и 16008 стат вставки равен сумме вставок (правило 5.4), итог статов - около 90 %.

UPDATE `item_template` SET `stat_type1` = 6, `stat_value1` = 3, `stat_type2` = 7, `stat_value2` = 3, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 4368;
UPDATE `item_template` SET `stat_type1` = 6, `stat_value1` = 6, `stat_type2` = 5, `stat_value2` = 4, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 4373;
UPDATE `item_template` SET `stat_type1` = 7, `stat_value1` = 7, `stat_type2` = 6, `stat_value2` = 6, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 4385;
UPDATE `item_template` SET `stat_type1` = 6, `stat_value1` = 8, `stat_type2` = 7, `stat_value2` = 8, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 10499;
UPDATE `item_template` SET `stat_type1` = 5, `stat_value1` = 14, `stat_type2` = 0, `stat_value2` = 0, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 4393;
UPDATE `item_template` SET `fire_res` = 15 WHERE `entry` = 10500;
UPDATE `item_template` SET `fire_res` = 14 WHERE `entry` = 10543;
UPDATE `item_template` SET `stat_type1` = 7, `stat_value1` = 14, `stat_type2` = 0, `stat_value2` = 0, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 10542;
UPDATE `item_template` SET `stat_type1` = 3, `stat_value1` = 6, `stat_type2` = 7, `stat_value2` = 12, `stat_type3` = 6, `stat_value3` = 6 WHERE `entry` = 10545;
UPDATE `item_template` SET `stat_type1` = 45, `stat_value1` = 19, `stat_type2` = 0, `stat_value2` = 0, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 10502;
UPDATE `item_template` SET `spellid_1` = 0, `spelltrigger_1` = 0, `spellcooldown_1` = -1, `spellcategorycooldown_1` = -1 WHERE `entry` = 10502 AND `spellid_1` = 14248;
UPDATE `item_template` SET `stat_type1` = 6, `stat_value1` = 12, `stat_type2` = 5, `stat_value2` = 11, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 10503;
UPDATE `item_template` SET `stat_type1` = 7, `stat_value1` = 9, `stat_type2` = 0, `stat_value2` = 0, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 10504;
UPDATE `item_template` SET `stat_type1` = 7, `stat_value1` = 14, `stat_type2` = 0, `stat_value2` = 0, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 10506;
UPDATE `item_template` SET `stat_type1` = 7, `stat_value1` = 14, `stat_type2` = 0, `stat_value2` = 0, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 10588;
UPDATE `item_template` SET `stat_type1` = 6, `stat_value1` = 13, `stat_type2` = 0, `stat_value2` = 0, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 10726;
UPDATE `item_template` SET `stat_type1` = 45, `stat_value1` = 24, `stat_type2` = 0, `stat_value2` = 0, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 15999;
UPDATE `item_template` SET `spellid_1` = 0, `spelltrigger_1` = 0, `spellcooldown_1` = -1, `spellcategorycooldown_1` = -1 WHERE `entry` = 15999 AND `spellid_1` = 14054;
UPDATE `item_template` SET `stat_type1` = 6, `stat_value1` = 18, `stat_type2` = 7, `stat_value2` = 12, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 16008;
UPDATE `item_template` SET `stat_type1` = 7, `stat_value1` = 11, `stat_type2` = 32, `stat_value2` = 25, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 19998;
UPDATE `item_template` SET `spellid_1` = 0, `spelltrigger_1` = 0, `spellcooldown_1` = -1, `spellcategorycooldown_1` = -1 WHERE `entry` = 19998 AND `spellid_1` = 7598;
UPDATE `item_template` SET `stat_type1` = 31, `stat_value1` = 14, `stat_type2` = 32, `stat_value2` = 13, `stat_type3` = 0, `stat_value3` = 0 WHERE `entry` = 19999;
UPDATE `item_template` SET `spellid_1` = 0, `spelltrigger_1` = 0, `spellcooldown_1` = -1, `spellcategorycooldown_1` = -1 WHERE `entry` = 19999 AND `spellid_1` = 23729;
UPDATE `item_template` SET `spellid_2` = 0, `spelltrigger_2` = 0, `spellcooldown_2` = -1, `spellcategorycooldown_2` = -1 WHERE `entry` = 19999 AND `spellid_2` = 18384;
UPDATE `item_template` SET `stat_type1` = 21, `stat_value1` = 28, `stat_type2` = 7, `stat_value2` = 41, `stat_type3` = 45, `stat_value3` = 32 WHERE `entry` = 23761;
UPDATE `item_template` SET `spellid_1` = 0, `spelltrigger_1` = 0, `spellcooldown_1` = -1, `spellcategorycooldown_1` = -1 WHERE `entry` = 23761 AND `spellid_1` = 18053;
