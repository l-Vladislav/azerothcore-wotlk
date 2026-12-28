-- Масла Наложения чар: чертеж верстака у тех же торговцев вместо игровой формулы.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_oil`;
CREATE TEMPORARY TABLE `ap_tmp_oil` (`formula` int unsigned, `book` int unsigned);
INSERT INTO `ap_tmp_oil` VALUES
(20758, 190636), -- Слабое волшебное масло (20744)
(20752, 190637), -- Слабое масло маны (20745)
(20753, 190638), -- Простое волшебное масло (20746)
(20754, 190639), -- Простое масло маны (20747)
(20755, 190640), -- Волшебное масло (20750)
(20756, 190641), -- Блестящее волшебное масло (20749)
(20757, 190642); -- Блестящее масло маны (20748)
INSERT IGNORE INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
SELECT v.`entry`, v.`slot`, o.`book`, v.`maxcount`, v.`incrtime`, v.`ExtendedCost`, 0
FROM `npc_vendor` v JOIN `ap_tmp_oil` o ON o.`formula` = v.`item`;
DELETE v FROM `npc_vendor` v JOIN `ap_tmp_oil` o ON o.`formula` = v.`item`;
DROP TEMPORARY TABLE `ap_tmp_oil`;
