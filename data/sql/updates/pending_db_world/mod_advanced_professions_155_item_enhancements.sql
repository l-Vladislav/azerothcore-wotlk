-- Шипы для щита, противовес, цепь, шпоры и «Точило стихий»: чертежи у торговцев зон и в сундуках (#307)
-- Чертёж продают торговцы, у которых есть оба образца его ступени (#302).
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_blueprint`;
CREATE TEMPORARY TABLE `ap_tmp_blueprint` (`item` int unsigned PRIMARY KEY, `sample_1` int unsigned, `sample_2` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_blueprint` VALUES
(190156, 190014, 190014, 'Recipe: Iron Shield Spike'),
(190157, 190015, 190015, 'Recipe: Iron Counterweight'),
(190158, 190015, 190015, 'Recipe: Steel Weapon Chain'),
(190159, 190016, 190016, 'Recipe: Mithril Shield Spike'),
(190160, 190016, 190016, 'Recipe: Mithril Spurs'),
(190161, 190017, 190017, 'Recipe: Thorium Shield Spike'),
(190162, 190022, 190022, 'Recipe: Elemental Sharpening Stone');
DELETE FROM `npc_vendor` WHERE `item` BETWEEN 190156 AND 190162;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT v1.`entry`, 0, b.`item`, 0, 0, 0, 0
FROM `ap_tmp_blueprint` b
JOIN `npc_vendor` v1 ON v1.`item` = b.`sample_1`
JOIN `npc_vendor` v2 ON v2.`item` = b.`sample_2` AND v2.`entry` = v1.`entry`;
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN 1899001 AND 1899011 AND `Item` BETWEEN 190156 AND 190162;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`item`, 0, 0, 0, 1, 1, 1, 1, b.`comment`
FROM `ap_tmp_blueprint` b
JOIN `reference_loot_template` o ON o.`Item` = b.`sample_1` AND o.`Entry` BETWEEN 1899001 AND 1899011;
DROP TEMPORARY TABLE `ap_tmp_blueprint`;

-- Игровые чертежи этих изделий заменяются чертежами верстака, шанс прежний.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_plan`;
CREATE TEMPORARY TABLE `ap_tmp_plan` (`plan` int unsigned PRIMARY KEY, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_plan` VALUES
(6044, 190156, 'Recipe: Iron Shield Spike'),
(6045, 190157, 'Recipe: Iron Counterweight'),
(6046, 190158, 'Recipe: Steel Weapon Chain'),
(7976, 190159, 'Recipe: Mithril Shield Spike'),
(7989, 190160, 'Recipe: Mithril Spurs'),
(12692, 190161, 'Recipe: Thorium Shield Spike'),
(18264, 190162, 'Recipe: Elemental Sharpening Stone');
UPDATE `creature_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` SET o.`Item` = p.`book`, o.`Comment` = p.`comment` WHERE o.`Reference` = 0;
UPDATE `reference_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` SET o.`Item` = p.`book`, o.`Comment` = p.`comment` WHERE o.`Reference` = 0;
UPDATE `gameobject_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` SET o.`Item` = p.`book`, o.`Comment` = p.`comment` WHERE o.`Reference` = 0;
UPDATE `item_loot_template` o JOIN `ap_tmp_plan` p ON p.`plan` = o.`Item` SET o.`Item` = p.`book`, o.`Comment` = p.`comment` WHERE o.`Reference` = 0;
DELETE c FROM `conditions` c JOIN `ap_tmp_plan` p ON p.`plan` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` IN (1, 4, 5, 10) AND c.`ConditionTypeOrReference` = 7 AND c.`ConditionValue1` = 164;
DROP TEMPORARY TABLE `ap_tmp_plan`;
