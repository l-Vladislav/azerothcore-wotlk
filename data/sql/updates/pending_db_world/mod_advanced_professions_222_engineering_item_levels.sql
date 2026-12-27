-- Предметы инженера: уровень персонажа вместо навыка и специализации (#391).
-- RequiredSkillRank не обнуляется: по нему сервер считает уровень манекенов 4366, 4392, 16023.

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 1
WHERE `RequiredSkill` = 202 AND `entry` IN (4358, 6219);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 5
WHERE `RequiredSkill` = 202 AND `entry` IN (4360);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 10
WHERE `RequiredSkill` = 202 AND `entry` IN (4365, 4366, 4367, 4368);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 15
WHERE `RequiredSkill` = 202 AND `entry` IN (4373, 7506);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 20
WHERE `RequiredSkill` = 202 AND `entry` IN (4370, 4374, 4378, 4381, 4384, 4385);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 25
WHERE `RequiredSkill` = 202 AND `entry` IN (4380, 4390, 4403, 7148, 10499, 10507);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 30
WHERE `RequiredSkill` = 202 AND `entry` IN (4392, 4395, 4397, 4398, 11590, 17716);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 35
WHERE `RequiredSkill` = 202 AND `entry` IN (4394, 7189, 10500, 10501, 10502, 10514, 10518, 10542, 10543, 10545,
    10577, 10586, 10646, 10716, 10719, 10720, 10721, 10724, 18641);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 40
WHERE `RequiredSkill` = 202 AND `entry` IN (10503, 10504, 10506, 10562, 10587, 10588, 10725, 10726, 18660, 135540,
    135541, 135542);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 45
WHERE `RequiredSkill` = 202 AND `entry` IN (15993, 15999, 16023, 18587, 18594, 18637, 18645, 18984, 18986);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 50
WHERE `RequiredSkill` = 202 AND `entry` IN (16005, 16008, 16040, 18232);

UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 60
WHERE `RequiredSkill` = 202 AND `entry` IN (23761);

-- Требуемый уровень задан в игре
UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0
WHERE `RequiredSkill` = 202 AND `entry` IN (4391, 4393, 4396, 9508, 10576, 16022, 18168, 18634, 18638, 18639,
    19998, 19999);

-- «Солонка»: навык кожевничества
UPDATE `item_template` SET `RequiredSkill` = 0, `requiredspell` = 0, `RequiredLevel` = 40
WHERE `RequiredSkill` = 165 AND `entry` IN (15846);
