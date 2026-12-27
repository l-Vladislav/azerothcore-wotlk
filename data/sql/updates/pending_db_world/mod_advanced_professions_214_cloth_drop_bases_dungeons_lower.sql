-- Основы добычи Портного: подземелья: пояс, поножи, сапоги, наручи, перчатки
-- Сломанный предмет встает в строку оригинала, книга эскиза - в группу именных рецептов (GroupId 20)
-- с тем же шансом. Доля в группе с равными шансами записывается явным шансом.
-- Поправки статов именных предметов.
UPDATE `item_template` SET `stat_value1` = 16 WHERE `entry` = 10771 AND `stat_type1` = 5 AND `stat_value1` = 15;
UPDATE `item_template` SET `stat_value2` = 10 WHERE `entry` = 9407 AND `stat_type2` = 7 AND `stat_value2` = 9;
UPDATE `item_template` SET `stat_value3` = 10 WHERE `entry` = 9407 AND `stat_type3` = 5 AND `stat_value3` = 8;
UPDATE `item_template` SET `stat_value1` = 8 WHERE `entry` = 10578 AND `stat_type1` = 5 AND `stat_value1` = 6;
UPDATE `item_template` SET `stat_value3` = 4 WHERE `entry` = 9491 AND `stat_type3` = 7 AND `stat_value3` = 5;

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_base`;
CREATE TEMPORARY TABLE `ap_tmp_drop_base` (`original` int unsigned, `broken` int unsigned, `broken_comment` varchar(255));
INSERT INTO `ap_tmp_drop_base` VALUES
(6392, 136718, 'Broken Belt of Arugal'),
(10771, 136719, 'Broken Deathmage Sash'),
(17755, 136720, 'Broken Satyrmane Sash'),
(12466, 136721, 'Broken Dawnspire Cord'),
(11662, 136722, 'Broken Ban''thok Sash'),
(11807, 136723, 'Broken Sash of the Burning Heart'),
(16685, 136724, 'Broken Magister''s Belt'),
(16696, 136725, 'Broken Devout Belt'),
(16702, 136726, 'Broken Dreadmist Belt'),
(13403, 136727, 'Broken Grimgore Noose'),
(18327, 136728, 'Broken Whipvine Cord'),
(23126, 136729, 'Broken Waistband of Balzaphon'),
(12589, 136730, 'Broken Dustfeather Sash'),
(13956, 136731, 'Broken Clutch of Andros'),
(18740, 136732, 'Broken Thuzadin Sash'),
(22306, 136733, 'Broken Ironweave Belt'),
(23173, 136734, 'Broken Abomination Skin Leggings'),
(6910, 136735, 'Broken Leech Pants'),
(7709, 136736, 'Broken Blighted Leggings'),
(9407, 136737, 'Broken Stoneweaver Leggings'),
(9484, 136738, 'Broken Spellshock Leggings'),
(10807, 136739, 'Broken Kilt of the Atal''ai Prophet'),
(11841, 136740, 'Broken Senior Designer''s Pantaloons'),
(11929, 136741, 'Broken Haunting Specter Leggings'),
(18745, 136742, 'Broken Sacred Cloth Leggings'),
(13170, 136743, 'Broken Skyshroud Leggings'),
(13206, 136744, 'Broken Wolfshear Leggings'),
(13389, 136745, 'Broken Postmaster''s Trousers'),
(14577, 136746, 'Broken Skullsmoke Pants'),
(14632, 136747, 'Broken Necropile Leggings'),
(16687, 136748, 'Broken Magister''s Leggings'),
(16694, 136749, 'Broken Devout Skirt'),
(16699, 136750, 'Broken Dreadmist Leggings'),
(18386, 136751, 'Broken Padre''s Trousers'),
(22303, 136752, 'Broken Ironweave Pants'),
(12965, 136753, 'Broken Spiritshroud Leggings'),
(22342, 136754, 'Broken Leggings of Torment'),
(9454, 136755, 'Broken Acidic Walkers'),
(10578, 136756, 'Broken Thoughtcast Boots'),
(10629, 136757, 'Broken Mistwalker Boots'),
(17748, 136758, 'Broken Vinerot Sandals'),
(18697, 136759, 'Broken Coldstone Slippers'),
(22245, 136760, 'Broken Soot Encrusted Footwear'),
(11822, 136761, 'Broken Omnicast Boots'),
(12556, 136762, 'Broken High Priestess Boots'),
(13282, 136763, 'Broken Ogreseer Tower Boots'),
(16682, 136764, 'Broken Magister''s Boots'),
(16691, 136765, 'Broken Devout Sandals'),
(16704, 136766, 'Broken Dreadmist Sandals'),
(13391, 136767, 'Broken Postmaster''s Treads'),
(14631, 136768, 'Broken Necropile Boots'),
(22231, 136769, 'Broken Kayser''s Boots of Precision'),
(22311, 136770, 'Broken Ironweave Boots'),
(18507, 136771, 'Broken Boots of the Full Moon'),
(18735, 136772, 'Broken Maleki''s Footwraps'),
(13369, 136773, 'Broken Fire Striders'),
(18102, 136774, 'Broken Dragonrider Boots'),
(22247, 136775, 'Broken Faith Healer''s Boots'),
(1974, 136776, 'Broken Mindthrust Bracers'),
(12546, 136777, 'Broken Aristocratic Cuffs'),
(16683, 136778, 'Broken Magister''s Bindings'),
(16697, 136779, 'Broken Devout Bracers'),
(16703, 136780, 'Broken Dreadmist Bracers'),
(12626, 136781, 'Broken Funeral Cuffs'),
(18497, 136782, 'Broken Sublime Wristguards'),
(14629, 136783, 'Broken Necropile Cuffs'),
(22313, 136784, 'Broken Ironweave Bracers'),
(23129, 136785, 'Broken Bracers of Mending'),
(9491, 136786, 'Broken Hotshot Pilot''s Gloves'),
(18083, 136787, 'Broken Jumanza Grips'),
(11634, 136788, 'Broken Silkweb Gloves'),
(10808, 136789, 'Broken Gloves of the Atal''ai Prophet'),
(13181, 136790, 'Broken Demonskin Gloves'),
(22256, 136791, 'Broken Mana Shaping Handwraps'),
(12554, 136792, 'Broken Hands of the Exalted Herald'),
(16684, 136793, 'Broken Magister''s Gloves'),
(16692, 136794, 'Broken Devout Gloves'),
(16705, 136795, 'Broken Dreadmist Wraps'),
(13253, 136796, 'Broken Hands of Power'),
(18387, 136797, 'Broken Brightspark Gloves'),
(18730, 136798, 'Broken Shadowy Laced Handwraps'),
(22304, 136799, 'Broken Ironweave Gloves'),
(14543, 136800, 'Broken Darkshade Gloves'),
(18693, 136801, 'Broken Shivery Handwraps'),
(23128, 136802, 'Broken Shadow''s Grasp'),
(18295, 136803, 'Broken Phasing Boots'),
(11766, 136804, 'Broken Flameweave Cuffs'),
(13409, 136805, 'Broken Tearfall Bracers'),
(10787, 136806, 'Broken Atal''ai Gloves');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_drop_book`;
CREATE TEMPORARY TABLE `ap_tmp_drop_book` (`broken` int unsigned, `book` int unsigned, `n` int unsigned, `book_comment` varchar(255));
INSERT INTO `ap_tmp_drop_book` VALUES
(136718, 199370, 1, 'Recipe: Belt of Arugal'),
(136719, 199371, 1, 'Recipe: Deathmage Sash'),
(136720, 199372, 1, 'Recipe: Satyrmane Sash'),
(136721, 199373, 1, 'Recipe: Dawnspire Cord'),
(136722, 199374, 1, 'Recipe: Ban''thok Sash'),
(136723, 199375, 1, 'Recipe: Sash of the Burning Heart'),
(136724, 199376, 1, 'Recipe: Magister''s Belt'),
(136725, 199377, 1, 'Recipe: Devout Belt'),
(136726, 199378, 1, 'Recipe: Dreadmist Belt'),
(136727, 199379, 1, 'Recipe: Grimgore Noose'),
(136728, 199380, 1, 'Recipe: Whipvine Cord'),
(136729, 199381, 1, 'Recipe: Waistband of Balzaphon'),
(136730, 199382, 1, 'Recipe: Dustfeather Sash'),
(136731, 199383, 1, 'Recipe: Clutch of Andros'),
(136732, 199384, 1, 'Recipe: Thuzadin Sash'),
(136733, 199385, 1, 'Recipe: Ironweave Belt'),
(136734, 199386, 1, 'Recipe: Abomination Skin Leggings'),
(136735, 199387, 1, 'Recipe: Leech Pants'),
(136736, 199388, 1, 'Recipe: Blighted Leggings'),
(136737, 199389, 1, 'Recipe: Stoneweaver Leggings'),
(136738, 199390, 1, 'Recipe: Spellshock Leggings'),
(136739, 199391, 1, 'Recipe: Kilt of the Atal''ai Prophet'),
(136740, 199392, 1, 'Recipe: Senior Designer''s Pantaloons'),
(136741, 199393, 1, 'Recipe: Haunting Specter Leggings'),
(136742, 199394, 1, 'Recipe: Sacred Cloth Leggings'),
(136743, 199395, 1, 'Recipe: Skyshroud Leggings'),
(136744, 199396, 1, 'Recipe: Wolfshear Leggings'),
(136745, 199397, 1, 'Recipe: The Postmaster''s Trousers'),
(136746, 199398, 1, 'Recipe: Skullsmoke Pants'),
(136747, 199399, 1, 'Recipe: Necropile Leggings'),
(136748, 199400, 1, 'Recipe: Magister''s Leggings'),
(136749, 199401, 1, 'Recipe: Devout Skirt'),
(136750, 199402, 1, 'Recipe: Dreadmist Leggings'),
(136751, 199403, 1, 'Recipe: Padre''s Trousers'),
(136752, 199404, 1, 'Recipe: Ironweave Pants'),
(136753, 199405, 1, 'Recipe: Spiritshroud Leggings'),
(136754, 199406, 1, 'Recipe: Leggings of Torment'),
(136755, 199407, 1, 'Recipe: Acidic Walkers'),
(136756, 199408, 1, 'Recipe: Thoughtcast Boots'),
(136757, 199409, 1, 'Recipe: Mistwalker Boots'),
(136758, 199410, 1, 'Recipe: Vinerot Sandals'),
(136759, 199411, 1, 'Recipe: Coldstone Slippers'),
(136760, 199412, 1, 'Recipe: Soot Encrusted Footwear'),
(136761, 199413, 1, 'Recipe: Omnicast Boots'),
(136762, 199414, 1, 'Recipe: High Priestess Boots'),
(136763, 199415, 1, 'Recipe: Ogreseer Tower Boots'),
(136764, 199416, 1, 'Recipe: Magister''s Boots'),
(136765, 199417, 1, 'Recipe: Devout Sandals'),
(136766, 199418, 1, 'Recipe: Dreadmist Sandals'),
(136767, 199419, 1, 'Recipe: The Postmaster''s Treads'),
(136768, 199420, 1, 'Recipe: Necropile Boots'),
(136769, 199421, 1, 'Recipe: Kayser''s Boots of Precision'),
(136770, 199422, 1, 'Recipe: Ironweave Boots'),
(136771, 199423, 1, 'Recipe: Boots of the Full Moon'),
(136772, 199424, 1, 'Recipe: Maleki''s Footwraps'),
(136773, 199425, 1, 'Recipe: Fire Striders'),
(136774, 199426, 1, 'Recipe: Dragonrider Boots'),
(136775, 199427, 1, 'Recipe: Faith Healer''s Boots'),
(136776, 199428, 1, 'Recipe: Mindthrust Bracers'),
(136777, 199429, 1, 'Recipe: Aristocratic Cuffs'),
(136778, 199430, 1, 'Recipe: Magister''s Bindings'),
(136779, 199431, 1, 'Recipe: Devout Bracers'),
(136780, 199432, 1, 'Recipe: Dreadmist Bracers'),
(136781, 199433, 1, 'Recipe: Funeral Cuffs'),
(136782, 199434, 1, 'Recipe: Sublime Wristguards'),
(136783, 199435, 1, 'Recipe: Necropile Cuffs'),
(136784, 199436, 1, 'Recipe: Ironweave Bracers'),
(136785, 199437, 1, 'Recipe: Bracers of Mending'),
(136786, 199438, 1, 'Recipe: Hotshot Pilot''s Gloves'),
(136787, 199439, 1, 'Recipe: Jumanza Grips'),
(136788, 199440, 1, 'Recipe: Silkweb Gloves'),
(136789, 199441, 1, 'Recipe: Gloves of the Atal''ai Prophet'),
(136790, 199442, 1, 'Recipe: Demonskin Gloves'),
(136791, 199443, 1, 'Recipe: Mana Shaping Handwraps'),
(136792, 199444, 1, 'Recipe: Hands of the Exalted Herald'),
(136793, 199445, 1, 'Recipe: Magister''s Gloves'),
(136794, 199446, 1, 'Recipe: Devout Gloves'),
(136795, 199447, 1, 'Recipe: Dreadmist Wraps'),
(136796, 199448, 1, 'Recipe: Hands of Power'),
(136797, 199449, 1, 'Recipe: Brightspark Gloves'),
(136798, 199450, 1, 'Recipe: Shadowy Laced Handwraps'),
(136799, 199451, 1, 'Recipe: Ironweave Gloves'),
(136800, 199452, 1, 'Recipe: Darkshade Gloves'),
(136801, 199453, 1, 'Recipe: Shivery Handwraps'),
(136802, 199454, 1, 'Recipe: The Shadow''s Grasp'),
(136803, 199455, 3, 'Recipe: Phasing Boots of Fire Resistance'),
(136803, 199456, 3, 'Recipe: Phasing Boots of Shadow Resistance'),
(136803, 199457, 3, 'Recipe: Phasing Boots of Nature Resistance'),
(136804, 199458, 3, 'Recipe: Flameweave Cuffs of the Owl'),
(136804, 199459, 3, 'Recipe: Flameweave Cuffs of the Eagle'),
(136804, 199460, 3, 'Recipe: Flameweave Cuffs of the Whale'),
(136805, 199461, 3, 'Recipe: Tearfall Bracers of the Owl'),
(136805, 199462, 3, 'Recipe: Tearfall Bracers of the Eagle'),
(136805, 199463, 3, 'Recipe: Tearfall Bracers of the Whale'),
(136806, 199464, 3, 'Recipe: Atal''ai Gloves of the Owl'),
(136806, 199465, 3, 'Recipe: Atal''ai Gloves of the Eagle'),
(136806, 199466, 3, 'Recipe: Atal''ai Gloves of the Whale');

UPDATE `creature_loot_template` o JOIN `ap_tmp_drop_base` b ON b.`original` = o.`Item`
SET o.`Item` = b.`broken`, o.`Comment` = b.`broken_comment` WHERE o.`Reference` = 0;
DELETE FROM `creature_loot_template` WHERE `GroupId` IN (20, 21) AND `Item` IN (199370, 199371, 199372, 199373, 199374, 199375, 199376, 199377, 199378, 199379, 199380, 199381, 199382, 199383, 199384, 199385, 199386, 199387, 199388, 199389, 199390, 199391, 199392, 199393, 199394, 199395, 199396, 199397, 199398, 199399, 199400, 199401, 199402, 199403, 199404, 199405, 199406, 199407, 199408, 199409, 199410, 199411, 199412, 199413, 199414, 199415, 199416, 199417, 199418, 199419, 199420, 199421, 199422, 199423, 199424, 199425, 199426, 199427, 199428, 199429, 199430, 199431, 199432, 199433, 199434, 199435, 199436, 199437, 199438, 199439, 199440, 199441, 199442, 199443, 199444, 199445, 199446, 199447, 199448, 199449, 199450, 199451, 199452, 199453, 199454, 199455, 199456, 199457, 199458, 199459, 199460, 199461, 199462, 199463, 199464, 199465, 199466);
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
DELETE FROM `reference_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199370, 199371, 199372, 199373, 199374, 199375, 199376, 199377, 199378, 199379, 199380, 199381, 199382, 199383, 199384, 199385, 199386, 199387, 199388, 199389, 199390, 199391, 199392, 199393, 199394, 199395, 199396, 199397, 199398, 199399, 199400, 199401, 199402, 199403, 199404, 199405, 199406, 199407, 199408, 199409, 199410, 199411, 199412, 199413, 199414, 199415, 199416, 199417, 199418, 199419, 199420, 199421, 199422, 199423, 199424, 199425, 199426, 199427, 199428, 199429, 199430, 199431, 199432, 199433, 199434, 199435, 199436, 199437, 199438, 199439, 199440, 199441, 199442, 199443, 199444, 199445, 199446, 199447, 199448, 199449, 199450, 199451, 199452, 199453, 199454, 199455, 199456, 199457, 199458, 199459, 199460, 199461, 199462, 199463, 199464, 199465, 199466);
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
DELETE FROM `gameobject_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199370, 199371, 199372, 199373, 199374, 199375, 199376, 199377, 199378, 199379, 199380, 199381, 199382, 199383, 199384, 199385, 199386, 199387, 199388, 199389, 199390, 199391, 199392, 199393, 199394, 199395, 199396, 199397, 199398, 199399, 199400, 199401, 199402, 199403, 199404, 199405, 199406, 199407, 199408, 199409, 199410, 199411, 199412, 199413, 199414, 199415, 199416, 199417, 199418, 199419, 199420, 199421, 199422, 199423, 199424, 199425, 199426, 199427, 199428, 199429, 199430, 199431, 199432, 199433, 199434, 199435, 199436, 199437, 199438, 199439, 199440, 199441, 199442, 199443, 199444, 199445, 199446, 199447, 199448, 199449, 199450, 199451, 199452, 199453, 199454, 199455, 199456, 199457, 199458, 199459, 199460, 199461, 199462, 199463, 199464, 199465, 199466);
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
DELETE FROM `item_loot_template` WHERE `GroupId` = 20 AND `Item` IN (199370, 199371, 199372, 199373, 199374, 199375, 199376, 199377, 199378, 199379, 199380, 199381, 199382, 199383, 199384, 199385, 199386, 199387, 199388, 199389, 199390, 199391, 199392, 199393, 199394, 199395, 199396, 199397, 199398, 199399, 199400, 199401, 199402, 199403, 199404, 199405, 199406, 199407, 199408, 199409, 199410, 199411, 199412, 199413, 199414, 199415, 199416, 199417, 199418, 199419, 199420, 199421, 199422, 199423, 199424, 199425, 199426, 199427, 199428, 199429, 199430, 199431, 199432, 199433, 199434, 199435, 199436, 199437, 199438, 199439, 199440, 199441, 199442, 199443, 199444, 199445, 199446, 199447, 199448, 199449, 199450, 199451, 199452, 199453, 199454, 199455, 199456, 199457, 199458, 199459, 199460, 199461, 199462, 199463, 199464, 199465, 199466);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`Entry`, b.`book`, 0, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) / b.`n`,
       0, o.`LootMode`, 20, 1, 1, b.`book_comment`
FROM `item_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
  ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
JOIN `ap_tmp_drop_book` b ON b.`broken` = o.`Item`
WHERE o.`Reference` = 0;

-- Сумма шансов группы больше 100 %: книги Портного падают группой 21.
UPDATE `creature_loot_template` SET `GroupId` = 21
WHERE `GroupId` = 20 AND `Entry` IN (10440, 10506) AND `Item` IN (SELECT `book` FROM `ap_tmp_drop_book`);

DROP TEMPORARY TABLE `ap_tmp_drop_book`;
DROP TEMPORARY TABLE `ap_tmp_drop_base`;
