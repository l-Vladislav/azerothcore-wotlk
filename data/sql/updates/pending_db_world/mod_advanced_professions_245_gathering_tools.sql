-- mod-advanced-professions: инструменты добычи и их ступени (#436).
-- Уровень персонажа задает RequiredLevel предмета. Предмет бывает инструментом двух навыков.
-- skill_id: 182 Травничество, 186 Горное дело, 393 Снятие шкур.
CREATE TABLE IF NOT EXISTS `ap_gathering_tool` (
  `entry` int unsigned NOT NULL COMMENT 'Предмет-инструмент (item_template.entry)',
  `skill_id` smallint unsigned NOT NULL COMMENT 'Игровой навык: 182, 186 или 393',
  `tier` tinyint unsigned NOT NULL COMMENT 'Ступень 1-5',
  PRIMARY KEY (`entry`, `skill_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='mod-advanced-professions: инструменты добычи';

INSERT IGNORE INTO `ap_gathering_tool` (`entry`, `skill_id`, `tier`) VALUES
(2901, 186, 1),  -- Шахтерская кирка
(778, 186, 1),   -- Кобольдская кирка
(40892, 186, 1), -- Кирка-молот
(40893, 186, 1), -- Заостренная кирка
(40893, 393, 1),
(1959, 186, 2),  -- Кирка холодного железа
(756, 186, 3),   -- Туннельная кирка
(9465, 186, 5),  -- Кайло 5000
(40772, 186, 5), -- Гномский армейский нож
(40772, 393, 5),
(7005, 393, 1),  -- Нож для снятия шкур
(12709, 393, 5), -- Свежеватель Пипа
(19901, 393, 5); -- Зулианский тесак
