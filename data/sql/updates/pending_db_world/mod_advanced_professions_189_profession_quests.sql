-- Задания профессий: уровень вместо навыка, книга вместо игрового чертежа, все специализации (#351)
-- Кузнец и кожевник: условие навыка
UPDATE `quest_template_addon` SET `RequiredSkillID` = 0, `RequiredSkillPoints` = 0
WHERE `ID` IN (1578, 1582, 1618, 2751, 2752, 2753, 2754, 2755, 2756, 2757, 2758, 2759, 2760, 2761, 2762, 2763, 2764, 2765, 2771, 2772, 2773, 3321, 5103, 5126, 5127, 5141, 5143, 5144, 5145, 5146, 5148, 5283, 5284, 5301, 5302, 5305, 5306, 5307, 7493, 7497, 7649, 7650, 7651, 7652, 7653, 7654, 7655, 7656, 7657, 7658, 7659, 10891, 10892) AND `RequiredSkillID` IN (0, 164, 165);

-- Минимальный уровень
UPDATE `quest_template` SET `MinLevel` = 5 WHERE `ID` IN (1578);
UPDATE `quest_template` SET `MinLevel` = 13 WHERE `ID` IN (1582);
UPDATE `quest_template` SET `MinLevel` = 15 WHERE `ID` IN (1618);
UPDATE `quest_template` SET `MinLevel` = 27 WHERE `ID` IN (2751, 2752);
UPDATE `quest_template` SET `MinLevel` = 30 WHERE `ID` IN (2754);
UPDATE `quest_template` SET `MinLevel` = 31 WHERE `ID` IN (2753);
UPDATE `quest_template` SET `MinLevel` = 32 WHERE `ID` IN (2755);
UPDATE `quest_template` SET `MinLevel` = 36 WHERE `ID` IN (2758);
UPDATE `quest_template` SET `MinLevel` = 37 WHERE `ID` IN (2756);
UPDATE `quest_template` SET `MinLevel` = 40 WHERE `ID` IN (2757, 2759, 2760, 2761, 2762, 2763, 2764, 2765);
UPDATE `quest_template` SET `MinLevel` = 43 WHERE `ID` IN (2773);
UPDATE `quest_template` SET `MinLevel` = 44 WHERE `ID` IN (2771, 2772, 3321);
UPDATE `quest_template` SET `MinLevel` = 47 WHERE `ID` IN (7652, 7653, 7659, 10891, 10892);
UPDATE `quest_template` SET `MinLevel` = 49 WHERE `ID` IN (7655);
UPDATE `quest_template` SET `MinLevel` = 50 WHERE `ID` IN (5306);
UPDATE `quest_template` SET `MinLevel` = 51 WHERE `ID` IN (5305, 5307);
UPDATE `quest_template` SET `MinLevel` = 52 WHERE `ID` IN (5126, 5127);
UPDATE `quest_template` SET `MinLevel` = 54 WHERE `ID` IN (7654, 7657);
UPDATE `quest_template` SET `MinLevel` = 55 WHERE `ID` IN (5103, 7493, 7497, 7656);
UPDATE `quest_template` SET `MinLevel` = 56 WHERE `ID` IN (7658);
UPDATE `quest_template` SET `MinLevel` = 57 WHERE `ID` IN (7651);
UPDATE `quest_template` SET `MinLevel` = 58 WHERE `ID` IN (7649, 7650);

-- Книга вместо обучения игровому рецепту
UPDATE `quest_template` SET `RewardSpell` = 0, `RewardItem1` = 196433, `RewardAmount1` = 1 WHERE `ID` IN (2756);
UPDATE `quest_template` SET `RewardSpell` = 0, `RewardItem1` = 193282, `RewardAmount1` = 1 WHERE `ID` IN (2771);
UPDATE `quest_template` SET `RewardSpell` = 0, `RewardItem1` = 193698, `RewardAmount1` = 1 WHERE `ID` IN (2772);
UPDATE `quest_template` SET `RewardSpell` = 0, `RewardItem1` = 193362, `RewardAmount1` = 1 WHERE `ID` IN (2773);
UPDATE `quest_template` SET `RewardSpell` = 0, `RewardItem1` = 197265, `RewardAmount1` = 1 WHERE `ID` IN (7493, 7497);

-- Том, начинающий задания 7649-7651, и находка для задания 5124 доступны без навыка
UPDATE `item_template` SET `RequiredSkill` = 0, `RequiredSkillRank` = 0 WHERE `entry` IN (18769, 18770, 18771);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 4 AND `SourceGroup` = 13574 AND `SourceEntry` = 12812;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(4, 13574, 12812, 0, 0, 27, 0, 55, 3, 0, 0, 0, 0, '', 'Unfired Plate Gauntlets - level 55 or higher');

-- Специализации не исключают друг друга
UPDATE `quest_template_addon` SET `ExclusiveGroup` = 0
WHERE `ID` IN (3526, 3629, 3630, 3632, 3633, 3634, 3635, 3637, 3638, 3640, 3642, 4181, 5141, 5143, 5144, 5145, 5146, 5148,
  5283, 5284, 5301, 5302, 10831, 10832, 10833, 10897, 10899, 10902);
UPDATE `quest_template` SET `MinLevel` = 40 WHERE `ID` IN (5141, 5143, 5144, 5145, 5146, 5148, 5283, 5284, 5301, 5302);

-- Обучение специализации не удаляет остальные: эффекты SPELL_EFFECT_UNLEARN_SPECIALIZATION сняты
DELETE FROM `spell_dbc` WHERE `ID` IN (9789, 9790, 10657, 10659, 10661);
INSERT INTO `spell_dbc` (
  `ID`, `Attributes`, `CastingTimeIndex`, `ProcChance`, `RangeIndex`, `EquippedItemClass`, `Effect_1`,
  `EffectDieSides_1`, `EffectBasePoints_1`, `ImplicitTargetA_1`, `EffectTriggerSpell_1`, `SpellVisualID_1`,
  `SpellIconID`, `Name_Lang_Mask`, `NameSubtext_Lang_Mask`, `Description_Lang_Mask`, `AuraDescription_Lang_Mask`,
  `EffectChainAmplitude_1`, `EffectChainAmplitude_2`, `EffectChainAmplitude_3`, `SchoolMask`, `Name_Lang_enUS`,
  `Name_Lang_zhTW`, `Name_Lang_ruRU`
) VALUES
(9789, 256, 1, 101, 6, -1, 36, 1, 24, 25, 9787, 107, 335, 16712190, 16712188, 16712188, 16712188, 1, 1, 1, 1, 'Weaponsmith', 'Оружейник', 'Оружейник'),
(9790, 256, 1, 101, 6, -1, 36, 1, 24, 25, 9788, 107, 335, 16712190, 16712188, 16712188, 16712188, 1, 1, 1, 1, 'Armorsmith', 'Бронник', 'Бронник'),
(10657, 256, 1, 101, 6, -1, 36, 1, 24, 25, 10656, 107, 346, 16712190, 16712188, 16712188, 16712188, 1, 1, 1, 1, 'Dragonscale Leatherworking', 'Кожевничество: чешуя дракона', 'Кожевничество: чешуя дракона'),
(10659, 256, 1, 101, 6, -1, 36, 1, 24, 25, 10658, 107, 346, 16712190, 16712188, 16712188, 16712188, 1, 1, 1, 1, 'Elemental Leatherworking', 'Кожевничество: сила стихий', 'Кожевничество: сила стихий'),
(10661, 256, 1, 101, 6, -1, 36, 1, 24, 25, 10660, 107, 346, 16712190, 16712188, 16712188, 16712188, 1, 1, 1, 1, 'Tribal Leatherworking', 'Кожевничество: традиции предков', 'Кожевничество: традиции предков');

-- Кузнец молотов, топоров и мечей: разговор вместо сценария ядра, исключавшего вторую специализацию
UPDATE `creature_template` SET `ScriptName` = '', `AIName` = 'SmartAI' WHERE `entry` IN (11191, 11192, 11193);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (6089, 6090, 6091) AND `OptionID` = 0;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcFlag`) VALUES
(6090, 0, 0, 'Please teach me how to become a Hammersmith, Lilith', 0, 1, 1),
(6089, 0, 0, 'Please teach me how to become an Axesmith, Kilram', 0, 1, 1),
(6091, 0, 0, 'Please teach me how to become a Swordsmith, Seril', 0, 1, 1);
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` IN (6089, 6090, 6091) AND `OptionID` = 0 AND `Locale` = 'ruRU';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES
(6090, 0, 'ruRU', 'Лилит, обучите меня ремеслу «Мастер школы Молота»'),
(6089, 0, 'ruRU', 'Килрам, обучите меня ремеслу «Мастер школы топора»'),
(6091, 0, 'ruRU', 'Серил, обучите меня ремеслу «Мастер ковки клинков»');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (6089, 6090, 6091) AND `SourceEntry` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 6090, 0, 0, 0, 25, 0, 9787, 0, 0, 0, 0, 0, '', 'Lilith the Lithe - Weaponsmith is known'),
(15, 6090, 0, 0, 0, 25, 0, 17040, 0, 0, 1, 0, 0, '', 'Lilith the Lithe - specialization is not known'),
(15, 6090, 0, 0, 0, 27, 0, 50, 3, 0, 0, 0, 0, '', 'Lilith the Lithe - level 50 or higher'),
(15, 6089, 0, 0, 0, 25, 0, 9787, 0, 0, 0, 0, 0, '', 'Kilram - Weaponsmith is known'),
(15, 6089, 0, 0, 0, 25, 0, 17041, 0, 0, 1, 0, 0, '', 'Kilram - specialization is not known'),
(15, 6089, 0, 0, 0, 27, 0, 50, 3, 0, 0, 0, 0, '', 'Kilram - level 50 or higher'),
(15, 6091, 0, 0, 0, 25, 0, 9787, 0, 0, 0, 0, 0, '', 'Seril Scourgebane - Weaponsmith is known'),
(15, 6091, 0, 0, 0, 25, 0, 17039, 0, 0, 1, 0, 0, '', 'Seril Scourgebane - specialization is not known'),
(15, 6091, 0, 0, 0, 27, 0, 50, 3, 0, 0, 0, 0, '', 'Seril Scourgebane - level 50 or higher');
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (11191, 11192, 11193);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(11191, 0, 0, 1, 62, 0, 100, 0, 6090, 0, 134, 39099, 2, 7, 'Lilith the Lithe - On Gossip Option 0 Selected - Invoker Cast 39099'),
(11191, 0, 1, 0, 61, 0, 100, 0, 0, 0, 72, 0, 0, 7, 'Lilith the Lithe - On Gossip Option 0 Selected - Close Gossip'),
(11192, 0, 0, 1, 62, 0, 100, 0, 6089, 0, 134, 39098, 2, 7, 'Kilram - On Gossip Option 0 Selected - Invoker Cast 39098'),
(11192, 0, 1, 0, 61, 0, 100, 0, 0, 0, 72, 0, 0, 7, 'Kilram - On Gossip Option 0 Selected - Close Gossip'),
(11193, 0, 0, 1, 62, 0, 100, 0, 6091, 0, 134, 39097, 2, 7, 'Seril Scourgebane - On Gossip Option 0 Selected - Invoker Cast 39097'),
(11193, 0, 1, 0, 61, 0, 100, 0, 0, 0, 72, 0, 0, 7, 'Seril Scourgebane - On Gossip Option 0 Selected - Close Gossip');

-- Вводные задания специализаций алхимика не исключают друг друга.
UPDATE `quest_template_addon` SET `ExclusiveGroup` = 0 WHERE `ID` IN (10905, 10906, 10907);
