-- «Продление членского билета» (3644-3647) не выдаётся и не принимается (#407)
DELETE FROM `creature_queststarter` WHERE `quest` IN (3644, 3645, 3646, 3647);
DELETE FROM `creature_questender` WHERE `quest` IN (3644, 3645, 3646, 3647);

-- «Вазарио Цепесмаз»: других заданий нет
UPDATE `creature_template` SET `npcflag` = `npcflag` & ~2 WHERE `entry` = 8738;
