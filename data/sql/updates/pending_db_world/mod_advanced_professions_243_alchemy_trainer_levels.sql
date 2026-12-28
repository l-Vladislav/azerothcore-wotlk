-- Рецепты Запределья и Нордскола у учителей Алхимии: уровень персонажа вместо навыка (#424).
UPDATE `trainer_spell` SET `ReqSkillRank` = 1, `ReqLevel` = 15
WHERE `ReqSkillLine` = 171 AND `SpellId` IN (63732);
UPDATE `trainer_spell` SET `ReqSkillRank` = 1, `ReqLevel` = 50
WHERE `ReqSkillLine` = 171 AND `SpellId` IN (28544, 28545, 33738, 33740, 33741, 39636, 39638);
UPDATE `trainer_spell` SET `ReqSkillRank` = 1, `ReqLevel` = 55
WHERE `ReqSkillLine` = 171 AND `SpellId` IN (28551, 33732, 33733);
UPDATE `trainer_spell` SET `ReqSkillRank` = 1, `ReqLevel` = 60
WHERE `ReqSkillLine` = 171 AND `SpellId` IN (45061);
UPDATE `trainer_spell` SET `ReqSkillRank` = 1, `ReqLevel` = 65
WHERE `ReqSkillLine` = 171 AND `SpellId` IN (38070, 53838, 53839);
UPDATE `trainer_spell` SET `ReqSkillRank` = 1, `ReqLevel` = 70
WHERE `ReqSkillLine` = 171 AND `SpellId` IN (53812, 53836, 53837, 53840, 53841, 53842, 53847, 53848, 53898, 53899, 53900, 53905, 54218, 60350, 60367, 62213, 62409);
UPDATE `trainer_spell` SET `ReqSkillRank` = 1, `ReqLevel` = 75
WHERE `ReqSkillLine` = 171 AND `SpellId` IN (53901, 53902, 53903, 54213, 57425, 57427, 58868, 58871, 60396, 60403, 60405, 60893, 66658, 66660, 66662, 66663, 66664, 67025);
