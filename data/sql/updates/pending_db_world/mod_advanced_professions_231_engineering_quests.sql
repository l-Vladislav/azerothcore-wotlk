-- Задания инженера: уровень вместо навыка, чертёж вместо обучения игровому рецепту, изучение рецептов в разговоре убрано (#406)
UPDATE `quest_template_addon` SET `RequiredSkillID` = 0, `RequiredSkillPoints` = 0
WHERE `ID` IN (1559, 3526, 3629, 3630, 3632, 3633, 3634, 3635, 3637, 3638, 3639, 3640, 3641, 3642, 3643, 3644, 3645, 3646, 3647, 4181, 8798) AND `RequiredSkillID` IN (0, 202);

-- Минимальный уровень
UPDATE `quest_template` SET `MinLevel` = 27 WHERE `ID` = 1559;
UPDATE `quest_template` SET `MinLevel` = 40 WHERE `ID` IN (3526, 3629, 3630, 3632, 3633, 3634, 3635, 3637, 3638, 3639, 3640, 3641, 3642, 3643, 3644, 3645, 3646, 3647, 4181);
UPDATE `quest_template` SET `MinLevel` = 52 WHERE `ID` = 8798;

-- Чертёж вместо обучения игровому рецепту
UPDATE `quest_template` SET `RewardDisplaySpell` = 0, `RewardSpell` = 0, `RewardItem1` = 190537, `RewardAmount1` = 1 WHERE `ID` = 8798;

-- Тексты: специализации не исключают друг друга
UPDATE `quest_template` SET `QuestDescription` = REPLACE(REPLACE(REPLACE(`QuestDescription`,
  'Remember - membership is permanent and prevents joining the other discipline, so make sure this is what you want before finishing his task.', 'Remember - joining one discipline does not prevent you from joining the other.'),
  'Remember - membership is permanent and prevents joining the other discipline, so make sure you are sure before finishing his task!', 'Remember - joining one discipline does not prevent you from joining the other!'),
  'Remember - membership is permanent and prevents joining the other discipline, so make sure you are sure before finishing his task.', 'Remember - joining one discipline does not prevent you from joining the other.')
WHERE `ID` IN (3526, 3629, 3630, 3632, 3633, 3634, 3635, 3637, 4181);
UPDATE `quest_template_locale` SET `Details` = REPLACE(REPLACE(`Details`,
  'Инженерам-умельцам приходится выбирать между двумя школами инженерного дела: гномской и гоблинской.', 'Инженерам-умельцам открыты две школы инженерного дела: гномская и гоблинская.'),
  'Помни: сделав выбор единожды, ты не сможешь передумать. Поэтому хорошо подумай, прежде чем браться за задание Никса.', 'Помни: выбор одной школы не мешает изучить и другую.')
WHERE `ID` IN (3526, 3633) AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Details` = REPLACE(`Details`,
  'Помни – выбор твой не подлежит пересмотру, сменить дисциплину ты не сможешь; так что прежде, чем выполнить задание, что даст тебе Никс, убедись, что ты хочешь именно этого.', 'Помни – выбор одной дисциплины не мешает изучить и другую.')
WHERE `ID` IN (3629, 4181) AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Details` = REPLACE(`Details`,
  'Помни – выбор твой не подлежит пересмотру, и изучить другую дисциплину ты не сможешь, так что удостоверься в своем выборе, прежде чем выполнять его задание!', 'Помни – выбор одной дисциплины не мешает изучить и другую!')
WHERE `ID` = 3630 AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Details` = REPLACE(`Details`,
  'Помните: если выберете гномское инженерное дело, то это с концами, другим направлением вы заниматься не сможете, так что подумайте хорошенько, прежде чем выполнить его поручение!', 'Помните: гномское инженерное дело не мешает заниматься и другим направлением!')
WHERE `ID` = 3632 AND `locale` = 'ruRU';
UPDATE `quest_template_locale` SET `Details` = REPLACE(REPLACE(REPLACE(`Details`,
  'Помни: выбрав гномское инженерное дело, ты не сможешь заниматься другим направлением, так что подумай хорошенько, прежде чем выполнить поручение Замыкальца!', 'Помни: гномское инженерное дело не мешает заниматься и другим направлением!'),
  'Помни: выбрав гномское инженерное дело, ты не сможешь заниматься инженерным делом другой школы, так что подумай хорошенько, прежде чем выполнить поручение Карлса!', 'Помни: гномское инженерное дело не мешает изучить и другую школу!'),
  'Помни: выбрав гномское инженерное дело, ты не сможешь заниматься инженерным делом другой школы, так что подумай хорошенько прежде, чем выполнить поручение Карлса!', 'Помни: гномское инженерное дело не мешает изучить и другую школу!')
WHERE `ID` IN (3634, 3635, 3637) AND `locale` = 'ruRU';

-- Тексты: чертежи продаются без членского билета
UPDATE `quest_template` SET `QuestDescription` = REPLACE(`QuestDescription`, 'an official gnomish engineer with access to all the schematics!', 'an official gnomish engineer!') WHERE `ID` IN (3641, 3643);
UPDATE `quest_request_items` SET `CompletionText` = 'Once I receive your crafted engineering items for my review, I will recognize you as a genuine goblin engineer!' WHERE `ID` = 3639;
UPDATE `quest_request_items` SET `CompletionText` = 'Once I receive your crafted engineering items for my review, I will recognize you as a genuine gnome engineer!' WHERE `ID` IN (3641, 3643);
UPDATE `quest_request_items_locale` SET `CompletionText` = 'Как только я получу на рассмотрение твои инженерные изделия, я признаю тебя настоящим гоблинским инженером!' WHERE `ID` = 3639 AND `locale` = 'ruRU';
UPDATE `quest_request_items_locale` SET `CompletionText` = 'Как только я получу на рассмотрение ваши инженерные изделия, я признаю вас настоящим гномским инженером!' WHERE `ID` IN (3641, 3643) AND `locale` = 'ruRU';
UPDATE `quest_offer_reward` SET `RewardText` = 'Excellent work! From now on you are a goblin engineer.$B$BBlueprints are sold to anyone, and no membership card is needed to buy them.$B$BOnce a goblin engineer, always a goblin engineer. Nothing prevents you from studying gnome engineering as well.' WHERE `ID` = 3639;
UPDATE `quest_offer_reward` SET `RewardText` = 'Excellent work! From now on you are a gnome engineer.$B$BBlueprints are sold to anyone, and no membership card is needed to buy them.$B$BOnce a gnome engineer, always a gnome engineer. Nothing prevents you from studying goblin engineering as well.' WHERE `ID` IN (3641, 3643);
UPDATE `quest_offer_reward_locale` SET `RewardText` = 'Отличная работа! Отныне ты гоблинский инженер.$B$BЧертежи продаются всем, членский билет для покупки не нужен.$B$BЕсли уж стал гоблинским инженером, то это навсегда. Гномское инженерное дело тоже можно изучить.' WHERE `ID` = 3639 AND `locale` = 'ruRU';
UPDATE `quest_offer_reward_locale` SET `RewardText` = 'Отличная работа! Отныне ты гномский инженер.$B$BЧертежи продаются всем, членский билет для покупки не нужен.$B$BЕсли уж стал гномским инженером, то это навсегда. Гоблинское инженерное дело тоже можно изучить.' WHERE `ID` IN (3641, 3643) AND `locale` = 'ruRU';
UPDATE `quest_offer_reward` SET `RewardText` = 'Since you''re a practitioner of Goblin engineering and are in good standing, I am able to renew a lapsed membership card for the fee of two gold pieces.$B$BThe card only confirms your membership: blueprints are sold without it. It will last for two weeks of activity.' WHERE `ID` IN (3644, 3646);
UPDATE `quest_offer_reward` SET `RewardText` = 'Since you''re a practitioner of Gnomish engineering and are in good standing, I am able to renew a lapsed membership card for the fee of two gold pieces.$B$BThe card only confirms your membership: blueprints are sold without it. It will last for two weeks of activity.' WHERE `ID` IN (3645, 3647);
UPDATE `quest_offer_reward_locale` SET `RewardText` = 'Поскольку ты занимаешься гоблинским инженерным делом и у всех на хорошем счету, я могу восстановить просроченный членский билет за два золотых.$B$BБилет только подтверждает твое членство: чертежи продаются и без него. Он будет действителен две недели.' WHERE `ID` IN (3644, 3646) AND `locale` = 'ruRU';
UPDATE `quest_offer_reward_locale` SET `RewardText` = 'Поскольку ты занимаешься гномским инженерным делом и у всех на хорошем счету, я могу восстановить просроченный членский билет за два золотых.$B$BБилет только подтверждает твое членство: чертежи продаются и без него. Он будет действителен две недели.' WHERE `ID` IN (3645, 3647) AND `locale` = 'ruRU';

-- Разговор «Цап Телепортыш» (14742), «Джорди Ла Форж» (14743) и «Схема: полевой ремонтный робот 74A» (179552) рецепту игры не обучают
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (5749, 6092, 6094) AND `OptionID` = 0;
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` IN (5749, 6092, 6094) AND `OptionID` = 0;
DELETE FROM `gossip_menu` WHERE (`MenuID` = 5749 AND `TextID` IN (6929, 6931, 6932)) OR (`MenuID` = 6092 AND `TextID` = 10366) OR (`MenuID` = 6094 AND `TextID` = 7253) OR `MenuID` = 6095;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` IN (14, 15) AND `SourceGroup` IN (5749, 6092, 6094);
DELETE FROM `smart_scripts` WHERE (`source_type` = 0 AND `entryorguid` IN (14742, 14743)) OR (`source_type` = 1 AND `entryorguid` = 179552);
UPDATE `creature_template` SET `AIName` = '' WHERE `entry` IN (14742, 14743);
UPDATE `gameobject_template` SET `AIName` = '' WHERE `entry` = 179552;

-- Матричные перфографы 3005-B (142475) и 3005-D (142696) выдают только перфокарты
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (1047, 1050) AND `OptionID` = 1;
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` IN (1047, 1050) AND `OptionID` = 1;
DELETE FROM `gossip_menu` WHERE (`MenuID` IN (1047, 1050) AND `TextID` = 1655) OR `MenuID` IN (1051, 1054);
DELETE FROM `conditions` WHERE (`SourceTypeOrReferenceId` = 14 AND `SourceGroup` IN (1047, 1050) AND (`SourceEntry` = 1655 OR `ConditionValue1` = 9327))
  OR (`SourceTypeOrReferenceId` = 14 AND `SourceGroup` IN (1051, 1054))
  OR (`SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (1047, 1050) AND `SourceEntry` = 1)
  OR (`SourceTypeOrReferenceId` = 22 AND `SourceGroup` = 2 AND `SourceEntry` IN (142475, 142696) AND `SourceId` = 1);
DELETE FROM `smart_scripts` WHERE `source_type` = 1 AND `entryorguid` IN (142475, 142696) AND `id` = 1;

-- «Вазарио Цепесмаз» (8738) продаёт чертежи без членского билета
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'Greetings! If you are here for engineering blueprints, take a look at my goods. No membership card is needed.' WHERE `ID` = 2133;
DELETE FROM `npc_text_locale` WHERE `ID` = 2133 AND `Locale` = 'ruRU';
INSERT INTO `npc_text_locale` (`ID`, `Locale`, `Text0_0`) VALUES
(2133, 'ruRU', 'Здравствуйте! Если вам нужны инженерные чертежи, посмотрите мои товары. Членский билет не требуется.');
