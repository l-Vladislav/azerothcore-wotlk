-- Игровые инструменты добычи: ступень по уровню предмета, требуемый уровень (#439)
-- Ступени: до 15 / 16-25 / 26-35 / 36-45 / от 46. Категория 165 - кирка, 166 - нож.
-- Предметы 1000000 и выше (дроп надетого) с категорией ножа инструментами не являются.
INSERT INTO `ap_gathering_tool` (`entry`, `skill_id`, `tier`)
SELECT `entry`, IF(`TotemCategory` = 165, 186, 393),
       CASE WHEN `ItemLevel` <= 15 THEN 1 WHEN `ItemLevel` <= 25 THEN 2 WHEN `ItemLevel` <= 35 THEN 3
            WHEN `ItemLevel` <= 45 THEN 4 ELSE 5 END
FROM `item_template`
WHERE `class` = 2 AND `TotemCategory` IN (165, 166) AND `entry` < 1000000
  AND `entry` NOT BETWEEN 185012 AND 185024
ON DUPLICATE KEY UPDATE `tier` = VALUES(`tier`);

-- «Месть горняка» и именные версии
UPDATE `item_template` SET `RequiredLevel` = 15 WHERE `entry` IN (1893, 308291, 308292);
-- «Верная кирка Бранна» и именные версии, «Камнеломная кирка», «Гномский армейский нож»
UPDATE `item_template` SET `RequiredLevel` = 45 WHERE `entry` IN (20723, 338181, 338182, 30855, 40772);
