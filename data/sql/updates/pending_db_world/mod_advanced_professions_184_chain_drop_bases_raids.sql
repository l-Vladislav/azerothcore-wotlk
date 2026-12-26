-- Основы добычи Кожевника: кольчуга 36+, рейды
-- Сломанный предмет встаёт в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(18870, 132162, 'Broken Helm of the Lifegiver'),
(16842, 132163, 'Broken Earthfury Helmet'),
(16846, 132164, 'Broken Giantstalker''s Helmet'),
(21804, 132165, 'Broken Coif of Elemental Fury'),
(19875, 132166, 'Broken Bloodstained Coif'),
(16939, 132167, 'Broken Dragonstalker''s Helm'),
(16947, 132168, 'Broken Helmet of Ten Storms'),
(18817, 132169, 'Broken Crown of Destruction'),
(23033, 132170, 'Broken Icy Scale Coif'),
(16844, 132171, 'Broken Earthfury Epaulets'),
(16848, 132172, 'Broken Giantstalker''s Epaulets'),
(18829, 132173, 'Broken Deep Earth Spaulders'),
(21454, 132174, 'Broken Runic Stone Shoulders'),
(21699, 132175, 'Broken Barrage Shoulders'),
(19373, 132176, 'Broken Black Brood Pauldrons'),
(16937, 132177, 'Broken Dragonstalker''s Spaulders'),
(16945, 132178, 'Broken Epaulets of Ten Storms'),
(21684, 132179, 'Broken Mantle of the Desert''s Fury'),
(22967, 132180, 'Broken Icy Scale Spaulders'),
(23664, 132181, 'Broken Pauldrons of Elemental Fury'),
(19904, 132182, 'Broken Runed Bloodstained Hauberk'),
(16841, 132183, 'Broken Earthfury Vestments'),
(16845, 132184, 'Broken Giantstalker''s Breastplate'),
(16942, 132185, 'Broken Dragonstalker''s Breastplate'),
(16950, 132186, 'Broken Breastplate of Ten Storms'),
(16838, 132187, 'Broken Earthfury Belt'),
(16851, 132188, 'Broken Giantstalker''s Belt'),
(21463, 132189, 'Broken Ossirian''s Binding'),
(16936, 132190, 'Broken Dragonstalker''s Belt'),
(16944, 132191, 'Broken Belt of Ten Storms'),
(19393, 132192, 'Broken Primalist''s Linked Waistguard'),
(21607, 132193, 'Broken Grasp of the Fallen Emperor'),
(19380, 132194, 'Broken Therazane''s Link'),
(23663, 132195, 'Broken Girdle of Elemental Fury'),
(16843, 132196, 'Broken Earthfury Legguards'),
(16847, 132197, 'Broken Giantstalker''s Leggings'),
(20260, 132198, 'Broken Seafury Leggings'),
(19887, 132199, 'Broken Bloodstained Legplates'),
(21476, 132200, 'Broken Obsidian Scaled Leggings'),
(19401, 132201, 'Broken Primalist''s Linked Legguards'),
(19433, 132202, 'Broken Emberweave Leggings'),
(16938, 132203, 'Broken Dragonstalker''s Legguards'),
(16946, 132204, 'Broken Legplates of Ten Storms'),
(21668, 132205, 'Broken Scaled Leggings of Qiraji Fury'),
(21651, 132206, 'Broken Scaled Sand Reaver Leggings'),
(21626, 132207, 'Broken Slime-coated Leggings'),
(23665, 132208, 'Broken Leggings of Elemental Fury'),
(16837, 132209, 'Broken Earthfury Boots'),
(16849, 132210, 'Broken Giantstalker''s Boots'),
(19144, 132211, 'Broken Sabatons of the Flamewalker'),
(19919, 132212, 'Broken Bloodstained Greaves'),
(20262, 132213, 'Broken Seafury Boots'),
(21497, 132214, 'Broken Boots of the Qiraji General'),
(21482, 132215, 'Broken Boots of the Fiery Sands'),
(21705, 132216, 'Broken Boots of the Fallen Prophet'),
(16941, 132217, 'Broken Dragonstalker''s Greaves'),
(16949, 132218, 'Broken Greaves of Ten Storms'),
(16840, 132219, 'Broken Earthfury Bracers'),
(16850, 132220, 'Broken Giantstalker''s Bracers'),
(18812, 132221, 'Broken Wristguards of True Flight'),
(21502, 132222, 'Broken Sand Reaver Wristguards'),
(16935, 132223, 'Broken Dragonstalker''s Bracers'),
(16943, 132224, 'Broken Bracers of Ten Storms'),
(16839, 132225, 'Broken Earthfury Gauntlets'),
(16852, 132226, 'Broken Giantstalker''s Gloves'),
(20257, 132227, 'Broken Seafury Gauntlets'),
(21487, 132228, 'Broken Slimy Scaled Gauntlets'),
(22715, 132229, 'Broken Gloves of the Tormented'),
(21480, 132230, 'Broken Scaled Silithid Gauntlets'),
(21890, 132231, 'Broken Gloves of the Fallen Prophet'),
(16940, 132232, 'Broken Dragonstalker''s Gauntlets'),
(16948, 132233, 'Broken Gauntlets of Ten Storms'),
(21624, 132234, 'Broken Gauntlets of Kalimdor'),
(21599, 132235, 'Broken Vek''lor''s Gloves of Devastation');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(132162, 197185, 1, 'Recipe: Helm of the Lifegiver'),
(132163, 197186, 1, 'Recipe: Earthfury Helmet'),
(132164, 197187, 1, 'Recipe: Giantstalker''s Helmet'),
(132165, 197188, 1, 'Recipe: Coif of Elemental Fury'),
(132166, 197189, 1, 'Recipe: Bloodstained Coif'),
(132167, 197190, 1, 'Recipe: Dragonstalker''s Helm'),
(132168, 197191, 1, 'Recipe: Helmet of Ten Storms'),
(132169, 197192, 1, 'Recipe: Crown of Destruction'),
(132170, 197193, 1, 'Recipe: Icy Scale Coif'),
(132171, 197194, 1, 'Recipe: Earthfury Epaulets'),
(132172, 197195, 1, 'Recipe: Giantstalker''s Epaulets'),
(132173, 197196, 1, 'Recipe: Deep Earth Spaulders'),
(132174, 197197, 1, 'Recipe: Runic Stone Shoulders'),
(132175, 197198, 1, 'Recipe: Barrage Shoulders'),
(132176, 197199, 1, 'Recipe: Black Brood Pauldrons'),
(132177, 197200, 1, 'Recipe: Dragonstalker''s Spaulders'),
(132178, 197201, 1, 'Recipe: Epaulets of Ten Storms'),
(132179, 197202, 1, 'Recipe: Mantle of the Desert''s Fury'),
(132180, 197203, 1, 'Recipe: Icy Scale Spaulders'),
(132181, 197204, 1, 'Recipe: Pauldrons of Elemental Fury'),
(132182, 197205, 1, 'Recipe: Runed Bloodstained Hauberk'),
(132183, 197206, 1, 'Recipe: Earthfury Vestments'),
(132184, 197207, 1, 'Recipe: Giantstalker''s Breastplate'),
(132185, 197208, 1, 'Recipe: Dragonstalker''s Breastplate'),
(132186, 197209, 1, 'Recipe: Breastplate of Ten Storms'),
(132187, 197210, 1, 'Recipe: Earthfury Belt'),
(132188, 197211, 1, 'Recipe: Giantstalker''s Belt'),
(132189, 197212, 1, 'Recipe: Ossirian''s Binding'),
(132190, 197213, 1, 'Recipe: Dragonstalker''s Belt'),
(132191, 197214, 1, 'Recipe: Belt of Ten Storms'),
(132192, 197215, 1, 'Recipe: Primalist''s Linked Waistguard'),
(132193, 197216, 1, 'Recipe: Grasp of the Fallen Emperor'),
(132194, 197217, 1, 'Recipe: Therazane''s Link'),
(132195, 197218, 1, 'Recipe: Girdle of Elemental Fury'),
(132196, 197219, 1, 'Recipe: Earthfury Legguards'),
(132197, 197220, 1, 'Recipe: Giantstalker''s Leggings'),
(132198, 197221, 1, 'Recipe: Seafury Leggings'),
(132199, 197222, 1, 'Recipe: Bloodstained Legplates'),
(132200, 197223, 1, 'Recipe: Obsidian Scaled Leggings'),
(132201, 197224, 1, 'Recipe: Primalist''s Linked Legguards'),
(132202, 197225, 1, 'Recipe: Emberweave Leggings'),
(132203, 197226, 1, 'Recipe: Dragonstalker''s Legguards'),
(132204, 197227, 1, 'Recipe: Legplates of Ten Storms'),
(132205, 197228, 1, 'Recipe: Scaled Leggings of Qiraji Fury'),
(132206, 197229, 1, 'Recipe: Scaled Sand Reaver Leggings'),
(132207, 197230, 1, 'Recipe: Slime-coated Leggings'),
(132208, 197231, 1, 'Recipe: Leggings of Elemental Fury'),
(132209, 197232, 1, 'Recipe: Earthfury Boots'),
(132210, 197233, 1, 'Recipe: Giantstalker''s Boots'),
(132211, 197234, 1, 'Recipe: Sabatons of the Flamewalker'),
(132212, 197235, 1, 'Recipe: Bloodstained Greaves'),
(132213, 197236, 1, 'Recipe: Seafury Boots'),
(132214, 197237, 1, 'Recipe: Boots of the Qiraji General'),
(132215, 197238, 1, 'Recipe: Boots of the Fiery Sands'),
(132216, 197239, 1, 'Recipe: Boots of the Fallen Prophet'),
(132217, 197240, 1, 'Recipe: Dragonstalker''s Greaves'),
(132218, 197241, 1, 'Recipe: Greaves of Ten Storms'),
(132219, 197242, 1, 'Recipe: Earthfury Bracers'),
(132220, 197243, 1, 'Recipe: Giantstalker''s Bracers'),
(132221, 197244, 1, 'Recipe: Wristguards of True Flight'),
(132222, 197245, 1, 'Recipe: Sand Reaver Wristguards'),
(132223, 197246, 1, 'Recipe: Dragonstalker''s Bracers'),
(132224, 197247, 1, 'Recipe: Bracers of Ten Storms'),
(132225, 197248, 1, 'Recipe: Earthfury Gauntlets'),
(132226, 197249, 1, 'Recipe: Giantstalker''s Gloves'),
(132227, 197250, 1, 'Recipe: Seafury Gauntlets'),
(132228, 197251, 1, 'Recipe: Slimy Scaled Gauntlets'),
(132229, 197252, 1, 'Recipe: Gloves of the Tormented'),
(132230, 197253, 1, 'Recipe: Scaled Silithid Gauntlets'),
(132231, 197254, 1, 'Recipe: Gloves of the Fallen Prophet'),
(132232, 197255, 1, 'Recipe: Dragonstalker''s Gauntlets'),
(132233, 197256, 1, 'Recipe: Gauntlets of Ten Storms'),
(132234, 197257, 1, 'Recipe: Gauntlets of Kalimdor'),
(132235, 197258, 1, 'Recipe: Vek''lor''s Gloves of Devastation');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (197185, 197186, 197187, 197188, 197189, 197190, 197191, 197192, 197193, 197194, 197195, 197196, 197197, 197198, 197199, 197200, 197201, 197202, 197203, 197204, 197205, 197206, 197207, 197208, 197209, 197210, 197211, 197212, 197213, 197214, 197215, 197216, 197217, 197218, 197219, 197220, 197221, 197222, 197223, 197224, 197225, 197226, 197227, 197228, 197229, 197230, 197231, 197232, 197233, 197234, 197235, 197236, 197237, 197238, 197239, 197240, 197241, 197242, 197243, 197244, 197245, 197246, 197247, 197248, 197249, 197250, 197251, 197252, 197253, 197254, 197255, 197256, 197257, 197258);
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `creature_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

UPDATE `reference_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `reference_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (197185, 197186, 197187, 197188, 197189, 197190, 197191, 197192, 197193, 197194, 197195, 197196, 197197, 197198, 197199, 197200, 197201, 197202, 197203, 197204, 197205, 197206, 197207, 197208, 197209, 197210, 197211, 197212, 197213, 197214, 197215, 197216, 197217, 197218, 197219, 197220, 197221, 197222, 197223, 197224, 197225, 197226, 197227, 197228, 197229, 197230, 197231, 197232, 197233, 197234, 197235, 197236, 197237, 197238, 197239, 197240, 197241, 197242, 197243, 197244, 197245, 197246, 197247, 197248, 197249, 197250, 197251, 197252, 197253, 197254, 197255, 197256, 197257, 197258);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `reference_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

UPDATE `gameobject_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (197185, 197186, 197187, 197188, 197189, 197190, 197191, 197192, 197193, 197194, 197195, 197196, 197197, 197198, 197199, 197200, 197201, 197202, 197203, 197204, 197205, 197206, 197207, 197208, 197209, 197210, 197211, 197212, 197213, 197214, 197215, 197216, 197217, 197218, 197219, 197220, 197221, 197222, 197223, 197224, 197225, 197226, 197227, 197228, 197229, 197230, 197231, 197232, 197233, 197234, 197235, 197236, 197237, 197238, 197239, 197240, 197241, 197242, 197243, 197244, 197245, 197246, 197247, 197248, 197249, 197250, 197251, 197252, 197253, 197254, 197255, 197256, 197257, 197258);
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `gameobject_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

UPDATE `item_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (197185, 197186, 197187, 197188, 197189, 197190, 197191, 197192, 197193, 197194, 197195, 197196, 197197, 197198, 197199, 197200, 197201, 197202, 197203, 197204, 197205, 197206, 197207, 197208, 197209, 197210, 197211, 197212, 197213, 197214, 197215, 197216, 197217, 197218, 197219, 197220, 197221, 197222, 197223, 197224, 197225, 197226, 197227, 197228, 197229, 197230, 197231, 197232, 197233, 197234, 197235, 197236, 197237, 197238, 197239, 197240, 197241, 197242, 197243, 197244, 197245, 197246, 197247, 197248, 197249, 197250, 197251, 197252, 197253, 197254, 197255, 197256, 197257, 197258);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `item_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

-- Сумма шансов группы 20 больше 100 %: книги Кожевника падают группой 21.
UPDATE `creature_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (15263, 15516) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

-- Сумма шансов группы 20 больше 100 %: книги Кожевника падают группой 21.
UPDATE `reference_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (12000) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
