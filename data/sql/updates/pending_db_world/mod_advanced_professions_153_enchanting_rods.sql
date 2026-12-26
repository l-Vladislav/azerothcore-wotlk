-- Жезлы для наложения чар: чертежи у торговцев зон и в сундуках (#304)
-- Чертёж продают торговцы, у которых есть оба образца его ступени (#302).
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `sample_1` int unsigned, `sample_2` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190137, 190013, 190013, 'Recipe: Silver Rod'),
(190138, 190014, 190014, 'Recipe: Golden Rod'),
(190139, 190015, 190015, 'Recipe: Truesilver Rod'),
(190140, 190017, 190017, 'Recipe: Arcanite Rod');
DELETE FROM `npc_vendor` WHERE `item` BETWEEN 190137 AND 190140;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT v1.`entry`, 0, b.`item`, 0, 0, 0, 0
FROM `ap_tmp_blueprint` b
JOIN `npc_vendor` v1 ON v1.`item` = b.`sample_1`
JOIN `npc_vendor` v2 ON v2.`item` = b.`sample_2` AND v2.`entry` = v1.`entry`;
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN 1899001 AND 1899011 AND `Item` BETWEEN 190137 AND 190140;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`item`, 0, 0, 0, 1, 1, 1, 1, b.`comment`
FROM `ap_tmp_blueprint` b
JOIN `reference_loot_template` o ON o.`Item` = b.`sample_1` AND o.`Entry` BETWEEN 1899001 AND 1899011;
DROP TEMPORARY TABLE `ap_tmp_blueprint`;
