-- Задания портного: уровень вместо навыка, книга вместо игрового рецепта (#387)
UPDATE `quest_template_addon` SET `RequiredSkillID` = 0, `RequiredSkillPoints` = 0
WHERE `ID` IN (3379, 3385, 3402, 6032, 10831, 10832, 10833) AND `RequiredSkillID` IN (0, 197);

-- Минимальный уровень
UPDATE `quest_template` SET `MinLevel` = 44 WHERE `ID` IN (3379, 3385, 3402);
UPDATE `quest_template` SET `MinLevel` = 51 WHERE `ID` = 6032;

-- Книга вместо обучения игровому рецепту
UPDATE `quest_template` SET `RewardDisplaySpell` = 0, `RewardSpell` = 0, `RewardItem1` = 198639, `RewardAmount1` = 1 WHERE `ID` = 6032;
