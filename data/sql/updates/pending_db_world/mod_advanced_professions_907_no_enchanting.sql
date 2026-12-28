-- Наложение чар: без обучения и игровых формул (#454)
-- Номер 907: файл применяется после миграций, которые меняют торговцев и добычу.

-- Учителя старого мира продают чертежи, учителя Запределья и Нордскола - товары.
DELETE FROM `creature_default_trainer` WHERE `CreatureId` IN (1317, 3011, 3345, 3606, 4213, 4616, 5157, 5695, 7949, 11065, 11066, 11067, 11068, 11070, 11071, 11072, 11073, 11074, 16160, 16633, 16725, 18753, 18773, 19251, 19252, 19540, 26906, 26954, 26980, 26990, 28693, 33583, 33610, 33633, 33676);
UPDATE `creature_template` SET `npcflag` = (`npcflag` & ~80) | 128, `subname` = 'Blueprints' WHERE `entry` IN (1317, 3011, 3345, 3606, 4213, 4616, 5157, 5695, 7949, 11065, 11066, 11067, 11068, 11070, 11071, 11072, 11073, 11074, 16160, 16633, 16725);
UPDATE `creature_template_locale` SET `Title` = 'Чертежи' WHERE `locale` = 'ruRU' AND `entry` IN (1317, 3011, 3345, 3606, 4213, 4616, 5157, 5695, 7949, 11065, 11066, 11067, 11068, 11070, 11071, 11072, 11073, 11074, 16160, 16633, 16725);
UPDATE `creature_template` SET `npcflag` = (`npcflag` & ~80) | 128, `subname` = 'Enchanting Supplies' WHERE `entry` IN (18753, 18773, 19251, 19252, 19540, 26906, 26954, 26980, 26990, 28693, 33583, 33633, 33676);
UPDATE `creature_template_locale` SET `Title` = 'Товары для наложения чар' WHERE `locale` = 'ruRU' AND `entry` IN (18753, 18773, 19251, 19252, 19540, 26906, 26954, 26980, 26990, 28693, 33583, 33633, 33676);
UPDATE `creature_template` SET `npcflag` = `npcflag` & ~80 WHERE `entry` = 33610;

-- Приветствия. Меню 7818, 8760 и 10365 общие с другими профессиями, поэтому у торговцев свое.
DELETE FROM `npc_text` WHERE `ID` IN (724105, 724106);
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `BroadcastTextID0`, `Probability0`) VALUES
(724105, 'I sell blueprints for staves, wands and orbs. Interested?', 'I sell blueprints for staves, wands and orbs. Interested?', 0, 1),
(724106, 'I sell enchanting supplies. Interested?', 'I sell enchanting supplies. Interested?', 0, 1);
DELETE FROM `npc_text_locale` WHERE `Locale` = 'ruRU' AND `ID` IN (724105, 724106);
INSERT INTO `npc_text_locale` (`ID`, `Locale`, `Text0_0`, `Text0_1`) VALUES
(724105, 'ruRU', 'Я продаю чертежи посохов, жезлов и сфер. Интересует?', 'Я продаю чертежи посохов, жезлов и сфер. Интересует?'),
(724106, 'ruRU', 'Я продаю товары для наложения чар. Интересует?', 'Я продаю товары для наложения чар. Интересует?');
DELETE FROM `gossip_menu` WHERE (`MenuID`, `TextID`) IN ((4161, 5207), (4163, 5213), (4170, 5248), (8731, 11045), (8866, 10651));
DELETE FROM `gossip_menu` WHERE `TextID` IN (724105, 724106);
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES
(4161, 724105), (4163, 724105), (4170, 724105), (8731, 724105), (8866, 724105), (724106, 724106);
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 724106;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcFlag`) VALUES
(724106, 0, 1, 'I want to browse your goods.', 3370, 3, 128);
UPDATE `creature_template` SET `gossip_menu_id` = 724106 WHERE `entry` IN (18753, 18773, 19252, 19540, 33633, 33676);

-- Чертежи масел по ступени продавца.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_seller`;
CREATE TEMPORARY TABLE `ap_tmp_seller` (`entry` int unsigned PRIMARY KEY, `skill_min` int unsigned, `skill_max` int unsigned);
INSERT INTO `ap_tmp_seller` VALUES
(1317, 50, 125),
(3011, 50, 125),
(3345, 50, 125),
(3606, 0, 50),
(4213, 50, 125),
(4616, 50, 125),
(5157, 50, 125),
(5695, 0, 50),
(7949, 50, 125),
(11065, 0, 50),
(11066, 0, 50),
(11067, 0, 50),
(11068, 0, 50),
(11070, 0, 50),
(11071, 0, 50),
(11072, 125, 175),
(11073, 150, 175),
(11074, 125, 175),
(16160, 0, 50),
(16633, 0, 125),
(16725, 0, 125);
DELETE FROM `npc_vendor` WHERE `item` BETWEEN 190636 AND 190642 AND `entry` IN (1317, 3011, 3345, 3606, 4213, 4616, 5157, 5695, 7949, 11065, 11066, 11067, 11068, 11070, 11071, 11072, 11073, 11074, 16160, 16633, 16725);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT s.`entry`, 0, r.`teach_item`, 0, 0, 0, 0
FROM `ap_tmp_seller` s
JOIN `ap_recipe` r ON r.`teach_item` BETWEEN 190636 AND 190642 AND r.`req_skill` BETWEEN s.`skill_min` AND s.`skill_max`;
DROP TEMPORARY TABLE `ap_tmp_seller`;

-- Игровые формулы.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_formula`;
CREATE TEMPORARY TABLE `ap_tmp_formula` (`entry` int unsigned PRIMARY KEY);
INSERT INTO `ap_tmp_formula` SELECT `entry` FROM `item_template` WHERE `class` = 9 AND `subclass` = 8 AND `entry` < 100000;

-- Группы с суммой шансов 100: доля формул переходит остальным предметам группы.
UPDATE `reference_loot_template` SET `Chance` = 0 WHERE `Entry` = 34154 AND `GroupId` = 1;
SET @rest := (SELECT SUM(`Chance`) FROM `item_loot_template` WHERE `Entry` = 17726 AND `GroupId` = 1 AND `Item` NOT IN (SELECT `entry` FROM `ap_tmp_formula`));
UPDATE `item_loot_template` SET `Chance` = `Chance` * 100 / @rest WHERE `Entry` = 17726 AND `GroupId` = 1 AND @rest BETWEEN 1 AND 99.9;

DELETE FROM `npc_vendor` WHERE `item` IN (SELECT `entry` FROM `ap_tmp_formula`);
DELETE FROM `creature_loot_template` WHERE `Reference` IN (30411, 34045);
DELETE FROM `creature_loot_template` WHERE `Reference` = 0 AND `Item` IN (SELECT `entry` FROM `ap_tmp_formula`);
DELETE FROM `gameobject_loot_template` WHERE `Reference` = 0 AND `Item` IN (SELECT `entry` FROM `ap_tmp_formula`);
DELETE FROM `reference_loot_template` WHERE `Reference` = 0 AND `Item` IN (SELECT `entry` FROM `ap_tmp_formula`);
DELETE FROM `item_loot_template` WHERE `Reference` = 0 AND `Item` IN (SELECT `entry` FROM `ap_tmp_formula`);
DELETE FROM `pickpocketing_loot_template` WHERE `Reference` = 0 AND `Item` IN (SELECT `entry` FROM `ap_tmp_formula`);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 23) AND `SourceEntry` IN (SELECT `entry` FROM `ap_tmp_formula`);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` IN (1, 10) AND `SourceEntry` IN (30411, 34045);
DROP TEMPORARY TABLE `ap_tmp_formula`;

-- Продавали только формулы.
UPDATE `creature_template` SET `npcflag` = `npcflag` & ~128 WHERE `entry` IN (18664, 32514);
