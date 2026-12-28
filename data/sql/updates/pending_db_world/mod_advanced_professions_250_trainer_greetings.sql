-- Приветствия бывших учителей профессий: торговля вместо обучения (#446)
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'So ye want to be a Blacksmith eh? Grab an apron, a hammer and one of my blueprints, $glad:lass;, and let''s see what ye can make.', `text0_1` = 'So ye want to be a Blacksmith eh? Grab an apron, a hammer and one of my blueprints, $glad:lass;, and let''s see what ye can make.' WHERE `ID` = 1118;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'What is it you seek at my forge? Do you perhaps seek the secrets of steel? The mysteries of the forge? They are all in my blueprints, Grunt!', `text0_1` = 'What is it you seek at my forge? Do you perhaps seek the secrets of steel? The mysteries of the forge? They are all in my blueprints, Grunt!' WHERE `ID` = 1606;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'You have the look of a $gman:woman; who seeks the forge and the hammer. My blueprints can guide you down that path, once you have listened to the call of the spirits.', `text0_1` = 'You have the look of a $gman:woman; who seeks the forge and the hammer. My blueprints can guide you down that path, once you have listened to the call of the spirits.' WHERE `ID` = 1615;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'Welcome back to the Great Forge, $N. Ye come to visit an old Dwarf or do ye need another blueprint?', `text0_1` = 'Welcome back to the Great Forge, $N. Ye come to visit an old Dwarf or do ye need another blueprint?' WHERE `ID` = 1633;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'Ye''ve got a little skill on ye. Enough to make use of my blueprints, I wager. Have a look, shall we?', `text0_1` = 'Ye''ve got a little skill on ye. Enough to make use of my blueprints, I wager. Have a look, shall we?' WHERE `ID` = 3399;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'I''m sorry, $N, but I have no time for idle talk. If it is recipes you need, look through my goods.', `text0_1` = 'I''m sorry, $N, but I have no time for idle talk. If it is recipes you need, look through my goods.' WHERE `ID` = 5051;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'If you''re interested in sewing with leather, you''ve certainly come to the right place. Faldron and Telonis are true artists, and their patterns are here.', `text0_1` = 'If you''re interested in sewing with leather, you''ve certainly come to the right place. Faldron and Telonis are true artists, and their patterns are here.' WHERE `ID` = 5273;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'I would be happy to help you with your craft. Take a look at my patterns.', `text0_1` = 'I would be happy to help you with your craft. Take a look at my patterns.' WHERE `ID` = 5421;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'I have outfitted kings. With my patterns, you can too.', `text0_1` = 'I have outfitted kings. With my patterns, you can too.' WHERE `ID` = 5571;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'Do you need blacksmithing blueprints or is there something else you wish to tell me?', `text0_1` = 'Do you need blacksmithing blueprints or is there something else you wish to tell me?' WHERE `ID` = 8576;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'Good day, $c. If you need blueprints for the smith''s art, you''ve come to the right place.', `text0_1` = 'Good day, $c. If you need blueprints for the smith''s art, you''ve come to the right place.' WHERE `ID` = 9084;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'I sell herb gathering tools and their blueprints. Interested?', `text0_1` = 'I sell herb gathering tools and their blueprints. Interested?' WHERE `ID` = 9385;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'I sell skinning tools and their blueprints. Interested?', `text0_1` = 'I sell skinning tools and their blueprints. Interested?' WHERE `ID` = 9599;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'Let''s get to business, $N. I''ll show you my blueprints, but keep up.', `text0_1` = 'Let''s get to business, $N. I''ll show you my blueprints, but keep up.' WHERE `ID` = 10872;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'Welcome to Keelen''s Trustworthy Tailoring. I think you''ll find my shop will suit your needs. If you need patterns, you need only ask.', `text0_1` = 'Welcome to Keelen''s Trustworthy Tailoring. I think you''ll find my shop will suit your needs. If you need patterns, you need only ask.' WHERE `ID` = 10886;
UPDATE `npc_text` SET `BroadcastTextID0` = 0, `text0_0` = 'Come, come. If you''ve properly prepared your leather for once, my patterns will help you fashion serviceable items.', `text0_1` = 'Come, come. If you''ve properly prepared your leather for once, my patterns will help you fashion serviceable items.' WHERE `ID` = 11049;

-- Прежние тексты общие с учителями Запределья и Нордскола, поэтому у торговцев свои.
DELETE FROM `npc_text` WHERE `ID` IN (724101, 724102, 724103, 724104);
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `BroadcastTextID0`, `Probability0`) VALUES
(724101, 'I sell mining tools and their blueprints. Interested?', 'I sell mining tools and their blueprints. Interested?', 0, 1),
(724102, 'I sell alchemy recipes. Interested?', 'I sell alchemy recipes. Interested?', 0, 1),
(724103, 'I sell engineering blueprints. Interested?', 'I sell engineering blueprints. Interested?', 0, 1),
(724104, 'I sell tailoring patterns. Interested?', 'I sell tailoring patterns. Interested?', 0, 1);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (7690) AND `TextID` IN (9384, 724101);
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (7690, 724101);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (8863) AND `TextID` IN (10649, 724102);
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (8863, 724102);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (8867) AND `TextID` IN (10650, 724103);
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (8867, 724103);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (8519, 8868) AND `TextID` IN (10652, 724104);
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (8519, 724104), (8868, 724104);

DELETE FROM `npc_text_locale` WHERE `Locale` = 'ruRU' AND `ID` IN (1118, 1606, 1615, 1633, 3399, 5051, 5273, 5421, 5571, 8576, 9084, 9385, 9599, 10872, 10886, 11049, 724101, 724102, 724103, 724104);
INSERT INTO `npc_text_locale` (`ID`, `Locale`, `Text0_0`, `Text0_1`) VALUES
(1118, 'ruRU', 'Так, значит, хочешь быть кузнецом, а? Бери фартук, молот и один из моих чертежей, а там посмотрим, что у тебя выйдет.', 'Так, значит, хочешь быть кузнецом, а? Бери фартук, молот и один из моих чертежей, а там посмотрим, что у тебя выйдет.'),
(1606, 'ruRU', 'Что ты ищешь у моей кузницы? Хочешь узнать секреты стали? Загадки ковки? Все они в моих чертежах, рубака!', 'Что ты ищешь у моей кузницы? Хочешь узнать секреты стали? Загадки ковки? Все они в моих чертежах, рубака!'),
(1615, 'ruRU', 'Похоже, тебя влекут молот и наковальня. Мои чертежи поведут тебя этим путем, но только после того, как ты услышишь зов духов.', 'Похоже, тебя влекут молот и наковальня. Мои чертежи поведут тебя этим путем, но только после того, как ты услышишь зов духов.'),
(1633, 'ruRU', 'С возвращением в Великую Кузню, $n. Заходишь проведать старого дворфа или тебе нужен новый чертеж?', 'С возвращением в Великую Кузню, $n. Заходишь проведать старого дворфа или тебе нужен новый чертеж?'),
(3399, 'ruRU', 'Руки у тебя на месте. Пожалуй, мои чертежи тебе пригодятся. Давай посмотрим, что у меня есть, да?', 'Руки у тебя на месте. Пожалуй, мои чертежи тебе пригодятся. Давай посмотрим, что у меня есть, да?'),
(5051, 'ruRU', 'Простите, $n, но у меня нет времени на пустые разговоры. Если вам нужны рецепты, посмотрите мои товары.', 'Простите, $n, но у меня нет времени на пустые разговоры. Если вам нужны рецепты, посмотрите мои товары.'),
(5273, 'ruRU', 'Если тебе интересна работа с кожей, то ты по адресу. Фальдрон и Телонис - настоящие мастера, и их выкройки у нас есть.', 'Если тебе интересна работа с кожей, то ты по адресу. Фальдрон и Телонис - настоящие мастера, и их выкройки у нас есть.'),
(5421, 'ruRU', 'Буду рад помочь вам в вашем ремесле. Посмотрите мои выкройки.', 'Буду рад помочь вам в вашем ремесле. Посмотрите мои выкройки.'),
(5571, 'ruRU', 'Я одевал королей. С моими выкройками и ты так сможешь.', 'Я одевал королей. С моими выкройками и ты так сможешь.'),
(8576, 'ruRU', 'Тебе нужны кузнечные чертежи? Или, может быть, у тебя какое-то другое дело?', 'Тебе нужны кузнечные чертежи? Или, может быть, у тебя какое-то другое дело?'),
(9084, 'ruRU', 'Добрый день! Если вам нужны кузнечные чертежи, то вы пришли по адресу.', 'Добрый день! Если вам нужны кузнечные чертежи, то вы пришли по адресу.'),
(9385, 'ruRU', 'У меня есть инструменты для сбора трав и чертежи к ним. Интересуешься?', 'У меня есть инструменты для сбора трав и чертежи к ним. Интересуешься?'),
(9599, 'ruRU', 'У меня есть инструменты для снятия шкур и чертежи к ним. Интересуешься?', 'У меня есть инструменты для снятия шкур и чертежи к ним. Интересуешься?'),
(10872, 'ruRU', 'Перейдем к делу, $n. Я покажу тебе свои чертежи, только не отставай.', 'Перейдем к делу, $n. Я покажу тебе свои чертежи, только не отставай.'),
(10886, 'ruRU', 'Добро пожаловать в "Почтенное ателье Килена". Я думаю, мой магазин тебе подойдет. А если нужны выкройки - только скажи.', 'Добро пожаловать в "Почтенное ателье Килена". Я думаю, мой магазин тебе подойдет. А если нужны выкройки - только скажи.'),
(11049, 'ruRU', 'Проходи, проходи. Если кожа у тебя наконец подготовлена как следует, мои выкройки помогут сделать из нее годные вещи.', 'Проходи, проходи. Если кожа у тебя наконец подготовлена как следует, мои выкройки помогут сделать из нее годные вещи.'),
(724101, 'ruRU', 'У меня есть кирки и чертежи к ним. Вам это интересно?', 'У меня есть кирки и чертежи к ним. Вам это интересно?'),
(724102, 'ruRU', 'У меня есть рецепты алхимии. Интересуешься?', 'У меня есть рецепты алхимии. Интересуешься?'),
(724103, 'ruRU', 'У меня есть инженерные чертежи. Интересуетесь?', 'У меня есть инженерные чертежи. Интересуетесь?'),
(724104, 'ruRU', 'У меня есть выкройки для портных. Интересуешься?', 'У меня есть выкройки для портных. Интересуешься?');

-- Мастера портняжного дела направляли к Джорджио Болеро за дальнейшим обучением.
DELETE FROM `gossip_menu` WHERE `MenuID` = 8868 AND `TextID` = 11551;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 14 AND `SourceGroup` = 8868 AND `SourceEntry` = 11551;

-- «Сеймур»: приветствие торговца инструментами для снятия шкур
UPDATE `creature_template` SET `gossip_menu_id` = 7842 WHERE `entry` = 19180;
