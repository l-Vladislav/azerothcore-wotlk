-- Плащи Кожевника
-- Поправка стата именного предмета: в добыче плащей с эскизом нет, книги добавлять некуда.
UPDATE `item_template` SET `stat_value2` = 6 WHERE `entry` = 8216 AND `stat_type2` = 6 AND `stat_value2` = 5;
