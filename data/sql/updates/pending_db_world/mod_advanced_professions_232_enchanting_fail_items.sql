-- mod-advanced-professions: поделки неудачи Наложения чар (#409).
-- Серые предметы 150000-150003: их выдаёт неудачная ковка посоха, жезла, сферы и масла.

INSERT IGNORE INTO `item_template` (`entry`, `class`, `subclass`, `name`, `displayid`, `Quality`, `SellPrice`, `ItemLevel`, `stackable`, `Material`) VALUES
(150000, 15, 0, 'Ruined Staff', 20390, 0, 1, 1, 10, 1),
(150001, 15, 0, 'Ruined Wand', 18356, 0, 1, 1, 10, 1),
(150002, 15, 0, 'Ruined Orb', 28483, 0, 1, 1, 10, 1),
(150003, 15, 0, 'Ruined Oil', 9731, 0, 1, 1, 10, 1);

INSERT IGNORE INTO `item_template_locale` (`ID`, `locale`, `Name`, `Description`) VALUES
(150000, 'ruRU', 'Испорченный посох', ''),
(150001, 'ruRU', 'Испорченный жезл', ''),
(150002, 'ruRU', 'Испорченная сфера', ''),
(150003, 'ruRU', 'Испорченное масло', '');
