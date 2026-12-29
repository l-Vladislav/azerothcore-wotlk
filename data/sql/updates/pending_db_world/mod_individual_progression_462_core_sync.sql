-- Значения mod-individual-progression, перезаписанные обновлением ядра.
UPDATE `creature_template` SET `minlevel` = 57, `maxlevel` = 57 WHERE `entry` = 4624;
UPDATE `creature_template` SET `maxlevel` = 59 WHERE `entry` = 11284;
UPDATE `creature_template` SET `minlevel` = 59, `maxlevel` = 60 WHERE `entry` = 12380;
UPDATE `creature_template` SET `minlevel` = 20 WHERE `entry` = 24736;
UPDATE `creature_template` SET `minlevel` = 60, `maxlevel` = 60 WHERE `entry` = 25889;
UPDATE `creature_template` SET `minlevel` = 61 WHERE `entry` = 26222;
UPDATE `creature_template` SET `minlevel` = 62 WHERE `entry` = 26223;
UPDATE `creature_template` SET `minlevel` = 53 WHERE `entry` = 28060;
UPDATE `creature_template` SET `minlevel` = 55, `maxlevel` = 55 WHERE `entry` = 31431;
UPDATE `creature_template` SET `minlevel` = 55, `maxlevel` = 55 WHERE `entry` = 32834;
UPDATE `creature_template` SET `minlevel` = 55, `maxlevel` = 55 WHERE `entry` = 37671;

-- Изменения базовых файлов mod-individual-progression между c87e666 и 7205563.
UPDATE `creature_template` SET `minlevel` = 80, `maxlevel` = 80, `speed_run` = 1.28968, `detection_range` = 20.0, `DamageModifier` = 23.8, `HealthModifier` = 50.0 WHERE `entry` = 10404;
UPDATE `creature_template` SET `minlevel` = 83, `maxlevel` = 83, `DamageModifier` = 35.0, `HealthModifier` = 60.0, `ArmorModifier` = 1.0, `BaseAttackTime` = 2000, `RangeAttackTime` = 2000 WHERE `entry` = 15929;
UPDATE `creature_template` SET `minlevel` = 83, `maxlevel` = 83, `DamageModifier` = 35.0, `HealthModifier` = 60.0, `ArmorModifier` = 1.0, `BaseAttackTime` = 2000, `RangeAttackTime` = 2000 WHERE `entry` = 15930;
UPDATE `creature_template` SET `minlevel` = 81, `maxlevel` = 81, `speed_walk` = 0.8, `DamageModifier` = 2.0, `HealthModifier` = 2.0, `RangeAttackTime` = 2000 WHERE `entry` = 16390;
UPDATE `creature_template` SET `minlevel` = 81, `maxlevel` = 81, `DamageModifier` = 7.5, `HealthModifier` = 16.0, `RangeAttackTime` = 2000, `unit_class` = 1 WHERE `entry` = 16505;
UPDATE `creature_template` SET `minlevel` = 81, `maxlevel` = 81, `DamageModifier` = 7.5, `HealthModifier` = 8.0, `RangeAttackTime` = 2000 WHERE `entry` = 16506;
UPDATE `creature_template` SET `minlevel` = 80, `maxlevel` = 80, `speed_walk` = 0.83333, `DamageModifier` = 1.0, `HealthModifier` = 1.0, `RangeAttackTime` = 2000 WHERE `entry` = 16698;
UPDATE `gameobject_template_addon` SET `faction` = 0 WHERE `entry` IN (175404, 176643, 176645);
UPDATE `quest_template` SET `LogDescription` = 'Speak with Magister Astalor Bloodsworn in the hidden chamber beneath Blood Knight headquarters.' WHERE `ID` IN (9681, 109681);
DELETE FROM `creature_questender` WHERE `quest` = 13188;
INSERT INTO `creature_questender` (`id`, `quest`) VALUES
(1748, 13188),
(29611, 13188);
