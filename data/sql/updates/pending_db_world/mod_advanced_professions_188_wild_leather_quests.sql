-- Цепочка «Дикарские кожаные доспехи»: уровень вместо навыка кожевничества, книга эскиза на выбор (#350)
UPDATE `quest_template_addon` SET `RequiredSkillID` = 0, `RequiredSkillPoints` = 0 WHERE `ID` BETWEEN 2847 AND 2860 AND `RequiredSkillID` IN (0, 165);
UPDATE `quest_template` SET `MinLevel` = 39 WHERE `ID` IN (2847, 2848, 2854, 2855);
UPDATE `quest_template` SET `MinLevel` = 40 WHERE `ID` IN (2849, 2850, 2856, 2857);
UPDATE `quest_template` SET `MinLevel` = 44 WHERE `ID` IN (2851, 2858);
UPDATE `quest_template` SET `MinLevel` = 45 WHERE `ID` IN (2852, 2853, 2859, 2860);
UPDATE `quest_template` SET `RewardItem1` = 0, `RewardAmount1` = 0,
  `RewardChoiceItemID1` = 195410, `RewardChoiceItemQuantity1` = 1,
  `RewardChoiceItemID2` = 195411, `RewardChoiceItemQuantity2` = 1,
  `RewardChoiceItemID3` = 195412, `RewardChoiceItemQuantity3` = 1
WHERE `ID` IN (2848, 2855);
UPDATE `quest_template` SET `RewardItem1` = 0, `RewardAmount1` = 0,
  `RewardChoiceItemID1` = 195511, `RewardChoiceItemQuantity1` = 1,
  `RewardChoiceItemID2` = 195512, `RewardChoiceItemQuantity2` = 1,
  `RewardChoiceItemID3` = 195513, `RewardChoiceItemQuantity3` = 1
WHERE `ID` IN (2849, 2856);
UPDATE `quest_template` SET `RewardItem1` = 0, `RewardAmount1` = 0,
  `RewardChoiceItemID1` = 195318, `RewardChoiceItemQuantity1` = 1,
  `RewardChoiceItemID2` = 195319, `RewardChoiceItemQuantity2` = 1,
  `RewardChoiceItemID3` = 195320, `RewardChoiceItemQuantity3` = 1
WHERE `ID` IN (2850, 2857);
UPDATE `quest_template` SET `RewardItem1` = 0, `RewardAmount1` = 0,
  `RewardChoiceItemID1` = 195802, `RewardChoiceItemQuantity1` = 1,
  `RewardChoiceItemID2` = 195803, `RewardChoiceItemQuantity2` = 1,
  `RewardChoiceItemID3` = 195804, `RewardChoiceItemQuantity3` = 1
WHERE `ID` IN (2851, 2858);
UPDATE `quest_template` SET `RewardItem1` = 0, `RewardAmount1` = 0,
  `RewardChoiceItemID1` = 195708, `RewardChoiceItemQuantity1` = 1,
  `RewardChoiceItemID2` = 195709, `RewardChoiceItemQuantity2` = 1,
  `RewardChoiceItemID3` = 195710, `RewardChoiceItemQuantity3` = 1
WHERE `ID` IN (2852, 2859);
UPDATE `quest_template` SET `RewardItem1` = 0, `RewardAmount1` = 0,
  `RewardChoiceItemID1` = 197269, `RewardChoiceItemQuantity1` = 1,
  `RewardChoiceItemID2` = 197270, `RewardChoiceItemQuantity2` = 1,
  `RewardChoiceItemID3` = 197271, `RewardChoiceItemQuantity3` = 1
WHERE `ID` IN (2853, 2860);
