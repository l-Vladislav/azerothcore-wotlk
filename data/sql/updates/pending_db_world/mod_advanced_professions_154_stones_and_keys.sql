-- Точила, грузила, отмычки и «Железная скоба»: чертежи у торговцев зон и в сундуках (#306)
-- Чертёж продают торговцы, у которых есть оба образца его ступени (#302).
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `sample_1` int unsigned, `sample_2` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190141, 190012, 190085, 'Recipe: Rough Sharpening Stone'),
(190142, 190011, 190011, 'Recipe: Coarse Sharpening Stone'),
(190143, 190014, 190014, 'Recipe: Heavy Sharpening Stone'),
(190144, 190015, 190015, 'Recipe: Solid Sharpening Stone'),
(190145, 190016, 190016, 'Recipe: Dense Sharpening Stone'),
(190146, 190012, 190085, 'Recipe: Rough Weightstone'),
(190147, 190011, 190011, 'Recipe: Coarse Weightstone'),
(190148, 190014, 190014, 'Recipe: Heavy Weightstone'),
(190149, 190015, 190015, 'Recipe: Solid Weightstone'),
(190150, 190016, 190016, 'Recipe: Dense Weightstone'),
(190151, 190013, 190013, 'Recipe: Silver Skeleton Key'),
(190152, 190014, 190014, 'Recipe: Golden Skeleton Key'),
(190153, 190015, 190015, 'Recipe: Truesilver Skeleton Key'),
(190154, 190017, 190017, 'Recipe: Arcanite Skeleton Key'),
(190155, 190014, 190014, 'Recipe: Iron Buckle');
DELETE FROM `npc_vendor` WHERE `item` BETWEEN 190141 AND 190155;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT v1.`entry`, 0, b.`item`, 0, 0, 0, 0
FROM `ap_tmp_blueprint` b
JOIN `npc_vendor` v1 ON v1.`item` = b.`sample_1`
JOIN `npc_vendor` v2 ON v2.`item` = b.`sample_2` AND v2.`entry` = v1.`entry`;
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN 1899001 AND 1899011 AND `Item` BETWEEN 190141 AND 190155;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`item`, 0, 0, 0, 1, 1, 1, 1, b.`comment`
FROM `ap_tmp_blueprint` b
JOIN `reference_loot_template` o ON o.`Item` = b.`sample_1` AND o.`Entry` BETWEEN 1899001 AND 1899011;
DROP TEMPORARY TABLE `ap_tmp_blueprint`;

-- Отмычки: вместо игрового навыка кузнечного дела - требуемый уровень.
UPDATE `item_template` SET `RequiredSkill` = 0, `RequiredSkillRank` = 0, `RequiredLevel` = 17 WHERE `entry` = 15869;
UPDATE `item_template` SET `RequiredSkill` = 0, `RequiredSkillRank` = 0, `RequiredLevel` = 25 WHERE `entry` = 15870;
UPDATE `item_template` SET `RequiredSkill` = 0, `RequiredSkillRank` = 0, `RequiredLevel` = 31 WHERE `entry` = 15871;
UPDATE `item_template` SET `RequiredSkill` = 0, `RequiredSkillRank` = 0, `RequiredLevel` = 50 WHERE `entry` = 15872;
