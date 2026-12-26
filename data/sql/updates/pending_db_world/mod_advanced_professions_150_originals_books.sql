-- Книги эскизов: оригиналы без эскизов (#295)
-- Поправки статов именных предметов (карточка слота).
UPDATE `item_template` SET `stat_value2` = 2 WHERE `entry` = 3283 AND `stat_type2` = 3 AND `stat_value2` = 1;

-- Таблица ссылок книги (номер книги × 10): книга, слиток основы и вставки эскиза.
DELETE FROM `reference_loot_template` WHERE `Entry` IN (1944780);
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1944780, 194478, 0, 33.3333, 0, 1, 1, 1, 1, 'Recipe: Battle Chain Tunic'),
(1944780, 2840, 0, 33.3333, 0, 1, 1, 1, 1, 'Copper Bar'),
(1944780, 774, 0, 0, 0, 1, 1, 1, 1, 'Malachite');

-- Предмет с одной книгой: книга занимает его строки с тем же шансом и группой;
-- строка с долей от 4 % ссылается на таблицу книги.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_single`;
CREATE TEMPORARY TABLE `ap_tmp_single` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_single` VALUES
(3283, 194478, 'Recipe: Battle Chain Tunic');

DROP TEMPORARY TABLE IF EXISTS `ap_tmp_share`;
CREATE TEMPORARY TABLE `ap_tmp_share` (`tbl` varchar(16), `Entry` int unsigned, `Item` int unsigned, `share` float);
INSERT INTO `ap_tmp_share`
SELECT 'creature', o.`Entry`, o.`Item`, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`)
FROM `creature_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
WHERE o.`Item` IN (SELECT `original` FROM `ap_tmp_single`) AND o.`Reference` = 0;
INSERT INTO `ap_tmp_share`
SELECT 'reference', o.`Entry`, o.`Item`, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`)
FROM `reference_loot_template` o
JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
      FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
WHERE o.`Item` IN (SELECT `original` FROM `ap_tmp_single`) AND o.`Reference` = 0;

UPDATE `creature_loot_template` o
JOIN `ap_tmp_share` s ON s.`tbl` = 'creature' AND s.`Entry` = o.`Entry` AND s.`Item` = o.`Item`
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book` * 10, o.`Reference` = b.`book` * 10, o.`Comment` = CONCAT(b.`comment`, ' and materials')
WHERE o.`Reference` = 0 AND s.`share` >= 4;
UPDATE `reference_loot_template` o
JOIN `ap_tmp_share` s ON s.`tbl` = 'reference' AND s.`Entry` = o.`Entry` AND s.`Item` = o.`Item`
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book` * 10, o.`Reference` = b.`book` * 10, o.`Comment` = CONCAT(b.`comment`, ' and materials')
WHERE o.`Reference` = 0 AND s.`share` >= 4;
UPDATE `creature_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `reference_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `gameobject_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `item_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `pickpocketing_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;
UPDATE `fishing_loot_template` o
JOIN `ap_tmp_single` b ON b.`original` = o.`Item`
SET o.`Item` = b.`book`, o.`Comment` = b.`comment`
WHERE o.`Reference` = 0;

DROP TEMPORARY TABLE `ap_tmp_share`;
DROP TEMPORARY TABLE `ap_tmp_single`;

-- Оригинал со случайным суффиксом: шанс делится поровну между книгами его копий.
-- Доля в группе с равными шансами записывается явным шансом.
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book`;
CREATE TEMPORARY TABLE `ap_tmp_book` (`original` int unsigned, `book` int unsigned, `comment` varchar(255));
INSERT INTO `ap_tmp_book` VALUES
(15214, 194479, 'Recipe: Nobles Brand of Strength'),
(15214, 194480, 'Recipe: Nobles Brand of the Bear'),
(15214, 194481, 'Recipe: Nobles Brand of the Tiger'),
(8196, 194482, 'Recipe: Ebon Scimitar of the Bear'),
(8196, 194483, 'Recipe: Ebon Scimitar of the Owl'),
(8196, 194484, 'Recipe: Ebon Scimitar of the Monkey'),
(3192, 194485, 'Recipe: Short Bastard Sword of Agility'),
(3192, 194486, 'Recipe: Short Bastard Sword of Strength'),
(3192, 194487, 'Recipe: Short Bastard Sword of the Whale'),
(3196, 194488, 'Recipe: Edged Bastard Sword of the Tiger'),
(3196, 194489, 'Recipe: Edged Bastard Sword of the Wolf'),
(3196, 194490, 'Recipe: Edged Bastard Sword of the Monkey'),
(3197, 194491, 'Recipe: Stonecutter Claymore of Strength'),
(3197, 194492, 'Recipe: Stonecutter Claymore of Agility'),
(3197, 194493, 'Recipe: Stonecutter Claymore of Stamina'),
(15252, 194494, 'Recipe: Tusker Sword of the Bear'),
(15252, 194495, 'Recipe: Tusker Sword of the Boar'),
(15252, 194496, 'Recipe: Tusker Sword of the Eagle'),
(15253, 194497, 'Recipe: Beheading Blade of the Tiger'),
(15253, 194498, 'Recipe: Beheading Blade of the Whale'),
(15253, 194499, 'Recipe: Beheading Blade of Stamina'),
(15254, 194500, 'Recipe: Dark Espadon of the Monkey'),
(15254, 194501, 'Recipe: Dark Espadon of the Wolf'),
(15254, 194502, 'Recipe: Dark Espadon of Agility'),
(15256, 194503, 'Recipe: Massacre Sword of the Tiger'),
(15256, 194504, 'Recipe: Massacre Sword of the Boar'),
(15256, 194505, 'Recipe: Massacre Sword of the Eagle'),
(15258, 194506, 'Recipe: Divine Warblade of Strength'),
(15258, 194507, 'Recipe: Divine Warblade of Agility'),
(15258, 194508, 'Recipe: Divine Warblade of Stamina'),
(15240, 194509, 'Recipe: Demon''s Claw of the Tiger'),
(15240, 194510, 'Recipe: Demon''s Claw of the Bear'),
(15240, 194511, 'Recipe: Demon''s Claw of the Boar'),
(3195, 194512, 'Recipe: Barbaric Battle Axe of Agility'),
(3195, 194513, 'Recipe: Barbaric Battle Axe of Stamina'),
(3195, 194514, 'Recipe: Barbaric Battle Axe of the Tiger'),
(15269, 194515, 'Recipe: Massive Battle Axe of the Boar'),
(15269, 194516, 'Recipe: Massive Battle Axe of the Monkey'),
(15269, 194517, 'Recipe: Massive Battle Axe of the Wolf'),
(15272, 194518, 'Recipe: Razor Axe of the Tiger'),
(15272, 194519, 'Recipe: Razor Axe of the Bear'),
(15272, 194520, 'Recipe: Razor Axe of the Boar'),
(15222, 194521, 'Recipe: Barbed Club of Strength'),
(15222, 194522, 'Recipe: Barbed Club of Stamina'),
(15222, 194523, 'Recipe: Barbed Club of the Owl'),
(15223, 194524, 'Recipe: Jagged Star of Spirit'),
(15223, 194525, 'Recipe: Jagged Star of Agility'),
(15223, 194526, 'Recipe: Jagged Star of Stamina'),
(1207, 194527, 'Recipe: Murphstar of Spirit'),
(1207, 194528, 'Recipe: Murphstar of Agility'),
(1207, 194529, 'Recipe: Murphstar of Intellect'),
(8194, 194530, 'Recipe: Goblin Nutcracker of Strength'),
(8194, 194531, 'Recipe: Goblin Nutcracker of Stamina'),
(8194, 194532, 'Recipe: Goblin Nutcracker of the Bear'),
(15228, 194533, 'Recipe: Smashing Star of the Bear'),
(15228, 194534, 'Recipe: Smashing Star of the Tiger'),
(15228, 194535, 'Recipe: Smashing Star of the Monkey'),
(4570, 194536, 'Recipe: Birchwood Maul of Strength'),
(4570, 194537, 'Recipe: Birchwood Maul of the Boar'),
(4570, 194538, 'Recipe: Birchwood Maul of the Bear'),
(15261, 194539, 'Recipe: Sequoia Branch of Strength'),
(15261, 194540, 'Recipe: Sequoia Branch of the Bear'),
(15261, 194541, 'Recipe: Sequoia Branch of the Boar'),
(3208, 194542, 'Recipe: Conk Hammer of Strength'),
(3208, 194543, 'Recipe: Conk Hammer of Stamina'),
(3208, 194544, 'Recipe: Conk Hammer of Spirit'),
(15265, 194545, 'Recipe: Painbringer of the Gorilla'),
(15265, 194546, 'Recipe: Painbringer of the Tiger'),
(15265, 194547, 'Recipe: Painbringer of the Bear'),
(15267, 194548, 'Recipe: Brutehammer of Strength'),
(15267, 194549, 'Recipe: Brutehammer of Stamina'),
(15267, 194550, 'Recipe: Brutehammer of Spirit'),
(15550, 194551, 'Recipe: Thick Scale Crown of Stamina'),
(15550, 194552, 'Recipe: Thick Scale Crown of the Boar'),
(15550, 194553, 'Recipe: Thick Scale Crown of the Gorilla'),
(15479, 194554, 'Recipe: Charger''s Armor of Stamina'),
(15479, 194555, 'Recipe: Charger''s Armor of the Tiger'),
(15479, 194556, 'Recipe: Charger''s Armor of the Monkey'),
(6545, 194557, 'Recipe: Soldier''s Armor of the Boar'),
(6545, 194558, 'Recipe: Soldier''s Armor of the Gorilla'),
(6545, 194559, 'Recipe: Soldier''s Armor of the Eagle'),
(7418, 194560, 'Recipe: Phalanx Breastplate of Stamina'),
(7418, 194561, 'Recipe: Phalanx Breastplate of the Bear'),
(7418, 194562, 'Recipe: Phalanx Breastplate of the Tiger'),
(9788, 194563, 'Recipe: Raider''s Belt of the Bear'),
(9788, 194564, 'Recipe: Raider''s Belt of the Monkey'),
(9788, 194565, 'Recipe: Raider''s Belt of the Tiger'),
(15497, 194566, 'Recipe: Outrunner''s Cord of the Boar'),
(15497, 194567, 'Recipe: Outrunner''s Cord of the Gorilla'),
(15497, 194568, 'Recipe: Outrunner''s Cord of the Eagle'),
(15510, 194569, 'Recipe: Grunt''s Belt of the Tiger'),
(15510, 194570, 'Recipe: Grunt''s Belt of the Whale'),
(15510, 194571, 'Recipe: Grunt''s Belt of Strength'),
(9814, 194572, 'Recipe: Fortified Belt of the Gorilla'),
(9814, 194573, 'Recipe: Fortified Belt of the Bear'),
(9814, 194574, 'Recipe: Fortified Belt of the Monkey'),
(15515, 194575, 'Recipe: Spiked Chain Belt of Strength'),
(15515, 194576, 'Recipe: Spiked Chain Belt of the Boar'),
(15515, 194577, 'Recipe: Spiked Chain Belt of the Tiger'),
(15528, 194578, 'Recipe: Sentry''s Sash of the Boar'),
(15528, 194579, 'Recipe: Sentry''s Sash of the Gorilla'),
(15528, 194580, 'Recipe: Sentry''s Sash of the Tiger'),
(9869, 194581, 'Recipe: Renegade Belt of Strength'),
(9869, 194582, 'Recipe: Renegade Belt of the Gorilla'),
(9869, 194583, 'Recipe: Renegade Belt of the Tiger'),
(15571, 194584, 'Recipe: Marauder''s Belt of the Boar'),
(15571, 194585, 'Recipe: Marauder''s Belt of the Whale'),
(15571, 194586, 'Recipe: Marauder''s Belt of the Monkey'),
(6337, 194587, 'Recipe: Infantry Leggings of the Monkey'),
(6337, 194588, 'Recipe: Infantry Leggings of Strength'),
(6337, 194589, 'Recipe: Infantry Leggings of the Wolf'),
(15485, 194590, 'Recipe: War Torn Pants of the Boar'),
(15485, 194591, 'Recipe: War Torn Pants of Strength'),
(15485, 194592, 'Recipe: War Torn Pants of the Tiger'),
(15493, 194593, 'Recipe: Bloodspattered Loincloth of the Eagle'),
(15493, 194594, 'Recipe: Bloodspattered Loincloth of the Gorilla'),
(15493, 194595, 'Recipe: Bloodspattered Loincloth of the Tiger'),
(15511, 194596, 'Recipe: Grunt''s Legguards of the Gorilla'),
(15511, 194597, 'Recipe: Grunt''s Legguards of the Monkey'),
(15511, 194598, 'Recipe: Grunt''s Legguards of the Tiger'),
(7423, 194599, 'Recipe: Phalanx Leggings of the Gorilla'),
(7423, 194600, 'Recipe: Phalanx Leggings of the Bear'),
(7423, 194601, 'Recipe: Phalanx Leggings of the Tiger'),
(15551, 194602, 'Recipe: Thick Scale Legguards of the Boar'),
(15551, 194603, 'Recipe: Thick Scale Legguards of the Monkey'),
(15551, 194604, 'Recipe: Thick Scale Legguards of Strength'),
(15498, 194605, 'Recipe: Outrunner''s Slippers of the Gorilla'),
(15498, 194606, 'Recipe: Outrunner''s Slippers of the Eagle'),
(15498, 194607, 'Recipe: Outrunner''s Slippers of the Tiger'),
(15506, 194608, 'Recipe: Grunt''s AnkleWraps of the Boar'),
(15506, 194609, 'Recipe: Grunt''s AnkleWraps of the Whale'),
(15506, 194610, 'Recipe: Grunt''s AnkleWraps of the Monkey'),
(15516, 194611, 'Recipe: Spiked Chain Slippers of Stamina'),
(15516, 194612, 'Recipe: Spiked Chain Slippers of the Gorilla'),
(15516, 194613, 'Recipe: Spiked Chain Slippers of the Tiger'),
(15499, 194614, 'Recipe: Outrunner''s Cuffs of the Gorilla'),
(15499, 194615, 'Recipe: Outrunner''s Cuffs of the Monkey'),
(15499, 194616, 'Recipe: Outrunner''s Cuffs of the Tiger'),
(6591, 194617, 'Recipe: Battleforge Wristguards of the Tiger'),
(6591, 194618, 'Recipe: Battleforge Wristguards of the Gorilla'),
(6591, 194619, 'Recipe: Battleforge Wristguards of the Bear'),
(15566, 194620, 'Recipe: Marauder''s Bracers of Strength'),
(15566, 194621, 'Recipe: Marauder''s Bracers of the Boar'),
(15566, 194622, 'Recipe: Marauder''s Bracers of the Tiger'),
(15491, 194623, 'Recipe: Bloodspattered Gloves of Spirit'),
(15491, 194624, 'Recipe: Bloodspattered Gloves of the Monkey'),
(15491, 194625, 'Recipe: Bloodspattered Gloves of the Eagle'),
(9787, 194626, 'Recipe: Raider''s Gauntlets of the Tiger'),
(9787, 194627, 'Recipe: Raider''s Gauntlets of the Whale'),
(9787, 194628, 'Recipe: Raider''s Gauntlets of the Bear'),
(15502, 194629, 'Recipe: Outrunner''s Gloves of the Gorilla'),
(15502, 194630, 'Recipe: Outrunner''s Gloves of the Monkey'),
(15502, 194631, 'Recipe: Outrunner''s Gloves of Strength'),
(15509, 194632, 'Recipe: Grunt''s Handwraps of the Gorilla'),
(15509, 194633, 'Recipe: Grunt''s Handwraps of the Boar'),
(15509, 194634, 'Recipe: Grunt''s Handwraps of Strength'),
(9868, 194635, 'Recipe: Renegade Gauntlets of Strength'),
(9868, 194636, 'Recipe: Renegade Gauntlets of the Boar'),
(9868, 194637, 'Recipe: Renegade Gauntlets of the Tiger'),
(20653, 194638, 'Recipe: Abyssal Plate Gauntlets of Striking'),
(20653, 194639, 'Recipe: Abyssal Plate Gauntlets of Restoration'),
(20662, 194640, 'Recipe: Abyssal Plate Greaves of Striking'),
(20662, 194641, 'Recipe: Abyssal Plate Greaves of Restoration'),
(20671, 194642, 'Recipe: Abyssal Plate Legguards of Striking'),
(20671, 194643, 'Recipe: Abyssal Plate Legguards of Restoration'),
(20673, 194644, 'Recipe: Abyssal Plate Girdle of Striking'),
(20673, 194645, 'Recipe: Abyssal Plate Girdle of Restoration'),
(20673, 194646, 'Recipe: Abyssal Plate Girdle of Sorcery'),
(20683, 194647, 'Recipe: Abyssal Plate Epaulets of Striking'),
(20683, 194648, 'Recipe: Abyssal Plate Epaulets of Restoration'),
(20687, 194649, 'Recipe: Abyssal Plate Vambraces of Restoration'),
(20687, 194650, 'Recipe: Abyssal Plate Vambraces of Striking'),
(20039, 194651, 'Recipe: Dark Iron Boots of Stamina'),
(20039, 194652, 'Recipe: Dark Iron Boots of the Gorilla'),
(20039, 194653, 'Recipe: Dark Iron Boots of the Tiger');
DROP TEMPORARY TABLE IF EXISTS `ap_tmp_book_count`;
CREATE TEMPORARY TABLE `ap_tmp_book_count` SELECT `original`, COUNT(*) AS `n` FROM `ap_tmp_book` GROUP BY `original`;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `creature_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `creature_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `creature_loot_template` WHERE `Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND `Reference` = 0;

INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `reference_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `reference_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `reference_loot_template` WHERE `Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND `Reference` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `gameobject_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `gameobject_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `gameobject_loot_template` WHERE `Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND `Reference` = 0;

INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `item_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `item_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `item_loot_template` WHERE `Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND `Reference` = 0;

INSERT INTO `pickpocketing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `pickpocketing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `pickpocketing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `pickpocketing_loot_template` WHERE `Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND `Reference` = 0;

INSERT INTO `fishing_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, b.`book`, 0, s.`share` / c.`n`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, b.`comment`
FROM (SELECT o.*, IF(o.`Chance` > 0, o.`Chance`, (100 - g.`explicit_sum`) / g.`equal_count`) AS `share`
      FROM `fishing_loot_template` o
      JOIN (SELECT `Entry`, `GroupId`, SUM(`Chance`) AS `explicit_sum`, SUM(`Chance` = 0) AS `equal_count`
            FROM `fishing_loot_template` GROUP BY `Entry`, `GroupId`) g
        ON g.`Entry` = o.`Entry` AND g.`GroupId` = o.`GroupId`
      WHERE o.`Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND o.`Reference` = 0) s
JOIN `ap_tmp_book` b ON b.`original` = s.`Item`
JOIN `ap_tmp_book_count` c ON c.`original` = s.`Item`;
DELETE FROM `fishing_loot_template` WHERE `Item` IN (15214, 8196, 3192, 3196, 3197, 15252, 15253, 15254, 15256, 15258, 15240, 3195, 15269, 15272, 15222, 15223, 1207, 8194, 15228, 4570, 15261, 3208, 15265, 15267, 15550, 15479, 6545, 7418, 9788, 15497, 15510, 9814, 15515, 15528, 9869, 15571, 6337, 15485, 15493, 15511, 7423, 15551, 15498, 15506, 15516, 15499, 6591, 15566, 15491, 9787, 15502, 15509, 9868, 20653, 20662, 20671, 20673, 20683, 20687, 20039) AND `Reference` = 0;

-- Условие добычи оригинала переходит на каждую его книгу.
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
  `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT c.`SourceTypeOrReferenceId`, c.`SourceGroup`, b.`book`, c.`SourceId`, c.`ElseGroup`, c.`ConditionTypeOrReference`,
  c.`ConditionTarget`, c.`ConditionValue1`, c.`ConditionValue2`, c.`ConditionValue3`, c.`NegativeCondition`, c.`ErrorType`, c.`ErrorTextId`, c.`ScriptName`, b.`comment`
FROM `conditions` c
JOIN `ap_tmp_book` b ON b.`original` = c.`SourceEntry`
JOIN `creature_loot_template` l ON l.`Entry` = c.`SourceGroup` AND l.`Item` = b.`book`
WHERE c.`SourceTypeOrReferenceId` = 1;
DELETE c FROM `conditions` c
JOIN `ap_tmp_book` b ON b.`original` = c.`SourceEntry`
WHERE c.`SourceTypeOrReferenceId` = 1;

DROP TEMPORARY TABLE `ap_tmp_book_count`;
DROP TEMPORARY TABLE `ap_tmp_book`;
