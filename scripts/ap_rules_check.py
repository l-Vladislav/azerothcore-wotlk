"""Проверка рецептов и эскизов верстака по .claude/advanced-professions/RULES.md.

Только чтение. Запуск в контейнере панели:
  docker exec -i ac-admin-panel python - [--cards 285-295 305] [--rule 6.1] [--all] [--selftest] < scripts/ap_rules_check.py

Без --cards проверяется PTR, с --cards - таблицы карточек доски. --selftest портит
данные в памяти и проверяет, что каждое правило срабатывает.
Код выхода 1, если есть нарушения, кроме исключений и ожидающих применения.
"""

import argparse
import collections
import itertools
import math
import os
import re
import sys

import pymysql

SKILL = [(8, 0), (14, 25), (20, 50), (25, 75), (35, 100), (43, 125), (50, 150), (999, 175)]
GEM_WINDOW = {1: (1, 20), 2: (21, 35), 4: (36, 50), 6: (51, 90)}
MULT = {
    'Меч': 1,
    'Кинжал': 1,
    'Топор': 1,
    'Булава': 1,
    'Кастеты': 1,
    'Двуручный меч': 2,
    'Двуручный топор': 2,
    'Двуручный молот': 2,
    'Древковое': 2,
    'Щит': 1.5,
    'Наручи': 1.5,
    'Плащ': 1.5,
    'Наплечники': 2,
    'Пояс': 2,
    'Сапоги': 2,
    'Перчатки': 2,
    'Нагрудник': 2.5,
    'Поножи': 2.5,
    'Шлем': 3,
    'Ружье': 1,
    'Лук': 1,
    'Арбалет': 1,
    'Очки': 3,
    'Посох': 2,
    'Жезл': 1,
    'Сфера': 1,
}
NO_SOCKETS = ('Инструменты', 'Выделка', 'Кожаные изделия', 'Тканевые изделия',
              'Плавка', 'Прядение', 'Субстанции', 'Инженерные детали', 'Патроны и взрывчатка', 'Устройства',
              'Питомцы и фейерверки', 'Прицелы и аксессуары', 'Масла', 'Зелья', 'Эликсиры и настои',
              'Превращения', 'Масла и реагенты')
ARMOR = ('Щит', 'Наручи', 'Плащ', 'Наплечники', 'Пояс', 'Сапоги', 'Перчатки', 'Нагрудник', 'Поножи', 'Шлем')
# Слоты одежды и щит (14): InventoryType предмета. Рубашка (4) основой с гнёздами не бывает.
CLOTHES = (1, 3, 5, 6, 7, 8, 9, 10, 14, 16, 20)
TWO_HANDED = ('Двуручный меч', 'Двуручный топор', 'Двуручный молот')
METAL = 1
LEATHER = 3
CLOTH = 4
ARMORSMITH, LEATHERWORKER, TAILOR, ENGINEER, ENCHANTER = 2, 3, 4, 9, 6
ALCHEMIST, OILS = 5, 19
# Изделий рецепта в пачке, по цене которой продаётся чертёж Алхимии.
ALCHEMY_BATCH = 5
# Материалы Наложения чар: пыль, субстанции, осколки, древесина и ilvl основ, с которых они идут.
DUST = {10940: (1, 25), 11083: (26, 35), 11137: (36, 45), 11176: (46, 50), 16204: (51, 99)}
ESSENCE = (10938, 10939, 10998, 11082, 11134, 11135, 11174, 11175, 16202, 16203)
SHARDS = (11177, 11178, 14343, 14344)
ENCHANT_WOOD = (4470, 11291)
WOOD = 4470
# Слитков в инженерной детали.
PART_INGOTS = {4359: 1, 4361: 2, 4363: 3, 4371: 2, 4375: 2, 4387: 2, 4389: 2, 10558: 1, 10559: 3, 10560: 1, 10561: 3,
               15994: 3, 16000: 6}
# Слитков на одноручную основу Инженерного дела: верхний ilvl, допустимое число.
ENGINEER_GRID = ((5, (6,)), (10, (6, 7, 8)), (22, (8, 9, 10)), (50, (8,)), (999, (9, 10)))
# Инженерные детали на месте катализатора (6.7): окно ilvl и предметы игрового инженерного дела.
PART_CATALYSTS = {4389: ('Гирохронатом', 36, 50), 10560: ('Нестабильное пусковое устройство', 36, 50)}
ENGINEER_ITEMS = (7189, 10518, 10721, 10724)
# Слитков на одноручную основу: медь, бронза, железо, сталь, мифрил, торий.
INGOTS = {2840: (6, 8), 2841: (8, 10), 3575: (8,), 3859: (8,), 3860: (8,), 12359: (10,)}
# Кожа Кожевничества: тонкая, жесткая, толстая, плотная, грубая.
HIDES = {2318: (6, 8), 2319: (8,), 4234: (8,), 4304: (8,), 8170: (10,)}
# Рулоны Портняжного дела: лен, шерсть, шелк, магическая и руническая ткань.
# Наименьшая цена покупки чертежа Инженерного дела по навыку рецепта, меди.
BLUEPRINT_MIN = {0: 5, 25: 50, 50: 150, 75: 250, 100: 500, 125: 1250, 150: 2500, 175: 3500}
BOLTS = (2996, 2997, 4305, 4339, 14048)
CLASSIC = (60, 92, 23800)
RAID_FLUX = 18567
# Стихийный плавень: статы камней.
FLUX = {185003: (5, 6), 185004: (4,), 185005: (7,), 185006: (3,)}
RAID_MAPS = (249, 309, 409, 469, 509, 531, 533)
STATS = {'ловкость': 3, 'сила': 4, 'интеллект': 5, 'дух': 6, 'выносливость': 7}
RES = ('holy_res', 'fire_res', 'nature_res', 'frost_res', 'shadow_res', 'arcane_res')
TITLES = {
    '1.1': 'навык основы',
    '1.2': 'качество основы',
    '1.3': 'основа добычи не для синего или эпического',
    '1.4': 'основа добычи вне подземелья и рейда',
    '1.5': 'число слитков, кожи или рулонов основы',
    '1.6': 'одежда или щит без гнёзд либо не в разделе своего слота',
    '1.7': 'собственные статы ковочной основы',
    '2.1': 'окно материала',
    '2.2': 'камень вне окна основы',
    '3.1': 'множитель типа',
    '4.2': 'предмет только с эффектом из одинаковых камней',
    '5.1': 'именной - товар торговца или награда',
    '5.2': 'ilvl предмета ниже основы',
    '5.3': 'число вставок',
    '5.4': 'стат ниже суммы вставок',
    '5.5': 'стат изменён больше чем на 4',
    '5.6': 'предмет не из классики',
    '5.7': 'предмет не на старшей основе',
    '6.1': 'катализатор ниже лестницы',
    '6.2': 'превышение больше 4 × множитель до ilvl 50',
    '6.3': 'синий на ковочной основе без катализатора',
    '6.4': 'катализатор вне окна основы',
    '6.5': 'рейдовый эскиз без «Плавня стихий»',
    '6.6': 'синий только с эффектом без стихийного плавня',
    '6.7': 'инженерная деталь в эскизе не инженерного предмета',
    '7.1': 'повтор набора',
    '7.2': 'предмет с катализатором не сильнее двойника',
    '8.1': 'не три эскиза на оригинал',
    '8.2': 'предмет с эскизом остался в добыче',
    '8.3': 'книги оригинала с разным шансом или не все',
    '9.1': 'нет книги',
    '9.2': 'качество книги',
    '9.3': 'цена книги',
    '0': 'строка карточки не разобрана',
}
# Правило принято: данные на PTR приводит к нему карточка либо владелец оставил их как есть.
PENDING = {
    ('4.2', 1): '#309, оружие не меняется',
    ('5.7', 1): '#309, оружие не меняется',
    ('6.3', 1): '#309, оружие не меняется',
    ('6.6', 1): '#309, оружие не меняется',
}
# (правило, entry изделия или обозначение основы в карточке): основание.
EXCEPTIONS = {
    ('1.7', 184141): '#309, «Ториевый клинок», оружие не меняется',
    ('6.2', 2877): '#252, снижение остановлено на 4',
    ('1.5', 'Щ6'): '#309, с 6 слитками набор совпал бы с основой Щ5',
    ('1.5', 184758): '#309, с 6 слитками набор совпал бы с основой Щ5',
    ('1.4', 180031): '#82, решение владельца',
    ('1.4', 180088): '#107, мировой босс',
    ('1.4', 180296): '#168, мировой босс',
    ('1.4', 180297): '#168, мировой босс',
    ('5.5', 23761): '#400, статы очков 90 % от исходных',
    ('5.6', 24222): '#267, эскиз заведён до решения об охвате',
    ('5.6', 30071): '#267, эскиз заведён до решения об охвате',
    ('5.6', 30072): '#267, эскиз заведён до решения об охвате',
    ('5.6', 30073): '#267, эскиз заведён до решения об охвате',
    ('5.6', 33791): '#267, эскиз заведён до решения об охвате',
    ('5.3', 12779): '#180, зелёный предмет с тремя вставками',
    ('6.6', 19967): '#414, призываемый рейдовый босс, набор по 6.5',
    ('5.6', 43515): '#409, предмет начертания, решение владельца',
    ('5.6', 43654): '#409, предмет начертания, решение владельца',
    ('5.6', 43655): '#409, предмет начертания, решение владельца',
    ('5.6', 43656): '#409, предмет начертания, решение владельца',
    ('5.6', 43657): '#409, предмет начертания, решение владельца',
    ('5.6', 43660): '#409, предмет начертания, решение владельца',
    ('5.6', 43661): '#409, предмет начертания, решение владельца',
    ('5.6', 43663): '#409, предмет начертания, решение владельца',
    ('5.6', 43664): '#409, предмет начертания, решение владельца',
    ('5.6', 43666): '#409, предмет начертания, решение владельца',
    ('5.6', 43667): '#409, предмет начертания, решение владельца',
    ('8.1', 15288): '#396, в игре один действующий суффикс',
    ('8.1', 13254): '#299, в игре два варианта свойств',
    ('8.1', 20652): '#355, эскиз на каждый вариант свойств',
    ('8.1', 20653): '#295, эскиз на каждый вариант свойств',
    ('8.1', 20655): '#355, эскиз на каждый вариант свойств',
    ('8.1', 20662): '#295, эскиз на каждый вариант свойств',
    ('8.1', 20664): '#355, эскиз на каждый вариант свойств',
    ('8.1', 20671): '#295, эскиз на каждый вариант свойств',
    ('8.1', 20674): '#355, эскиз на каждый вариант свойств',
    ('8.1', 20683): '#295, эскиз на каждый вариант свойств',
    ('8.1', 20686): '#355, эскиз на каждый вариант свойств',
    ('8.1', 20687): '#295, эскиз на каждый вариант свойств',
    ('8.1', 20690): '#355, эскиз на каждый вариант свойств',
}

Sketch = collections.namedtuple(
    'Sketch', 'ref entry name orig base ilvl type prof drop raid quality item_ilvl gems cat stats edits effect sub'
)


def norm(s):
    return (s or '').replace('ё', 'е').replace('Ё', 'Е').strip().lower()


def tier(name):
    n = norm(name)
    return 3 if 'плавень' in n else 2 if 'молот' in n else 1


class Data:
    def __init__(self):
        env = os.environ
        self.con = pymysql.connect(
            host=env['ADMIN_DB_HOST'],
            port=int(env.get('ADMIN_DB_PORT') or 3306),
            user=env['ADMIN_DB_USER'],
            password=env['ADMIN_DB_PASS'],
            database='acore_world_ptr',
            charset='utf8mb4',
            cursorclass=pymysql.cursors.DictCursor,
        )
        self.mats = self.q('SELECT * FROM ap_material')
        self.types = {r['id']: r for r in self.q('SELECT * FROM ap_item_type')}
        names = {
            r['ID']: r['Name']
            for r in self.q(
                "SELECT l.ID, l.Name FROM item_template_locale l JOIN (SELECT DISTINCT entry FROM ap_material) m "
                "ON m.entry = l.ID WHERE l.locale = 'ruRU'"
            )
        }
        self.gem, self.cat = {}, {}
        self.by_name = {}
        for m in self.mats:
            name = m['name_ru'] or names.get(m['entry'], '')
            if m['role'] == 'insert':
                self.gem[m['entry']] = (m['stat_type'], m['stat_value'])
            elif m['role'] == 'catalyst':
                if m['entry'] not in self.cat or m['name_ru']:
                    self.cat[m['entry']] = (name, m['ilvl_min'], m['ilvl_max'])
            else:
                continue
            for n in (m['name_ru'], names.get(m['entry'])):
                if n:
                    self.by_name[norm(n)] = m['entry']
        for entry, row in PART_CATALYSTS.items():
            self.cat.setdefault(entry, row)
            self.by_name.setdefault(norm(row[0]), entry)

    def q(self, sql, args=None):
        with self.con.cursor() as cur:
            cur.execute(sql, args)
            return cur.fetchall()

    def items(self, source):
        """Строки item_template по подзапросу с колонкой e."""
        rows = {
            r['entry']: r
            for r in self.q(
                f'SELECT i.* FROM item_template i JOIN (SELECT DISTINCT e FROM ({source}) y) x ON x.e = i.entry'
            )
        }
        for r in self.q(
            f"SELECT l.ID, l.Name FROM item_template_locale l JOIN (SELECT DISTINCT e FROM ({source}) y) x "
            "ON x.e = l.ID WHERE l.locale = 'ruRU'"
        ):
            if r['ID'] in rows:
                rows[r['ID']]['ru'] = r['Name']
        return rows


def ingots_ok(slot, metal, count, grids=INGOTS):
    grid = grids.get(metal)
    if grid is None:
        return False
    if slot in TWO_HANDED:
        return count in {round(n * 1.3) for n in grid}
    if slot in MULT and slot in ARMOR:
        return count in {math.ceil(n * MULT[slot] / 2) for n in grid}
    return count in grid


def bolts_ok(slot, bolt, count, ilvl):
    grid = 6 if ilvl <= 9 else 8 if ilvl <= 50 else 10
    return bolt in BOLTS and slot in MULT and count == math.ceil(grid * MULT[slot] / 4)


def main_ok(prof, slot, main, count, ilvl):
    if prof == TAILOR:
        return bolts_ok(slot, main, count, ilvl)
    return ingots_ok(slot, main, count, HIDES if prof == LEATHERWORKER else INGOTS)


def engineer_ok(slot, parts, ilvl):
    """parts - пары (предмет, число) всех ячеек основы."""
    grid = next(g for top, g in ENGINEER_GRID if ilvl <= top)
    metal = sum(PART_INGOTS.get(e, 1 if e in INGOTS else 0) * n for e, n in parts)
    wood = sum(n for e, n in parts if e == WOOD)
    hide = sum(n for e, n in parts if e in HIDES)
    if slot == 'Лук':
        return wood == metal and wood + metal in grid
    if slot == 'Очки':
        return hide > 0 and metal > 0 and metal + hide in range(
            math.ceil(min(grid) * MULT[slot] / 2), math.ceil(max(grid) * MULT[slot] / 2) + 1
        )
    return metal in grid


def enchanter_ok(slot, parts, ilvl):
    """parts - пары (предмет, число) всех ячеек основы."""
    two = slot == 'Посох'
    grid = 2 if ilvl <= 9 else 3 if ilvl <= 35 else 4 if ilvl <= 50 else 5
    total = lambda group: sum(n for e, n in parts if e in group)
    dust = [e for e, _ in parts if e in DUST]
    return (
        len(dust) == 1
        and DUST[dust[0]][0] <= ilvl <= DUST[dust[0]][1]
        and total(DUST) == (math.ceil(grid * 1.5) if two else grid)
        and total(ESSENCE) == (2 if two else 1)
        and total(SHARDS) == (1 if ilvl >= 36 else 0)
        and total(ENCHANT_WOOD) == 1
        and total(HIDES) == (1 if two else 0)
    )


def primary(o):
    s = collections.Counter()
    for i in range(1, 11):
        if 3 <= o[f'stat_type{i}'] <= 7:
            s[o[f'stat_type{i}']] += o[f'stat_value{i}']
    return +s


def armor(prof, o):
    """Вид доспеха: у Кожевничества лестницы основ кожи и кольчуги разные."""
    return o['subclass'] if prof == LEATHERWORKER else 0


def has_effect(o):
    return (
        any(o[f'spellid_{i}'] > 0 for i in range(1, 6))
        or any(o[r] for r in RES)
        or any(o[f'stat_value{i}'] and o[f'stat_type{i}'] not in (0, 3, 4, 5, 6, 7) for i in range(1, 11))
        or o['class'] == 2
        and o['armor'] > 0
        or not primary(o)
    )


class Report:
    def __init__(self):
        self.rows = collections.defaultdict(list)
        self.manual = collections.defaultdict(list)

    def add(self, rule, prof, entry, text):
        self.rows[rule].append((prof, entry, text))


def free_set(d, s, senior, key, taken):
    """Есть ли на старшей основе свободный набор для предмета с теми же статами."""
    mult = MULT[s.type]
    value = next(v for v, (lo, hi) in GEM_WINDOW.items() if lo <= senior <= hi)
    gems = {stat: g for g, (stat, v) in d.gem.items() if v == value}
    cats = {tier(name): c for c, (name, lo, hi) in d.cat.items() if (lo or 0) <= senior <= (hi or 999)
            and c not in PART_CATALYSTS}
    power = sum(s.stats.values())
    for n in range(1, (3 if s.quality >= 3 and senior >= 36 else 2) + 1):
        for combo in itertools.combinations_with_replacement(sorted(s.stats), n):
            total = collections.Counter()
            for stat in combo:
                total[stat] += math.floor(value * mult + 1e-6)
            over = {k: s.stats[k] - total[k] for k in s.stats}
            if min(over.values()) < 0:
                continue
            excess = sum(over.values())
            need = 0 if max(over.values()) <= mult else 1 if excess <= 2 * mult else 2
            if s.quality >= 3:
                need = max(need, 1)
            pattern = tuple(sorted(gems[stat] for stat in combo))
            held = {t: taken.get((*key, pattern, c)) for t, c in [(0, 0), *cats.items()]}
            for t in range(need, 3):
                if t in held and not held[t] and all(
                    not o or o.effect or (k < t) == (sum(o.stats.values()) < power) and sum(o.stats.values()) != power
                    for k, o in held.items() if k != t
                ):
                    return True
    return False


def check_sketches(d, rep, sketches, forge=None):
    forge = forge or {}
    taken = {(s.prof, s.type, s.sub, s.ilvl, tuple(sorted(s.gems)), s.cat): s for s in sketches if not s.drop}

    def displaced(s, senior):
        """Шаг 4 раздела 7: на старшей основе свободного набора нет, эскиз стоит на соседней младшей."""
        lower = max((x for x in forge.get((s.prof, s.type, s.sub), ()) if x < senior), default=0)
        if s.ilvl != lower:
            return False
        key = s.prof, s.type, s.sub, senior
        if s.effect:
            return (*key, tuple(sorted(s.gems)), s.cat) in taken
        return not free_set(d, s, senior, key, taken)

    seen = collections.defaultdict(list)
    twins = collections.defaultdict(list)
    per_orig = collections.defaultdict(list)
    for s in sketches:
        mult, b = MULT[s.type], min(s.ilvl, 90)
        where = f'{s.ref} «{s.name}» ({s.entry}), {s.type}, основа ilvl {s.ilvl}'

        def bad(rule, text):
            rep.add(rule, s.prof, s.entry, f'{where}: {text}')

        total = collections.Counter()
        for g in s.gems:
            stat, value = d.gem[g]
            total[stat] += math.floor(value * mult + 1e-6)
        wrong = sorted(
            {d.gem[g][1] for g in s.gems if not GEM_WINDOW[d.gem[g][1]][0] <= b <= GEM_WINDOW[d.gem[g][1]][1]}
        )
        if wrong:
            bad('2.2', 'камни ' + ', '.join(f'+{v}' for v in wrong))
        if s.item_ilvl < b:
            bad('5.2', f'ilvl предмета {s.item_ilvl}')
        senior = max((x for x in forge.get((s.prof, s.type, s.sub), ()) if x <= s.item_ilvl), default=s.ilvl)
        if not s.drop and senior > s.ilvl and not displaced(s, senior):
            bad('5.7', f'ilvl предмета {s.item_ilvl}, есть основа ilvl {senior}')
        if s.effect and not s.stats and len(s.gems) > 1 and len(set(s.gems)) == 1:
            bad('4.2', f'{len(s.gems)} одинаковых')
        limit = 3 if s.drop or s.quality >= 3 and s.ilvl >= 36 else 2
        if not 1 <= len(s.gems) <= limit or s.quality >= 4 and (len(s.gems) < 3 or not s.cat):
            bad('5.3', f'вставок {len(s.gems)}, качество {s.quality}, катализатор {"есть" if s.cat else "нет"}')
        for text in s.edits:
            bad('5.5', text)

        over = {k: s.stats[k] - total[k] for k in set(s.stats) | set(total)}
        excess = sum(v for v in over.values() if v > 0)
        have = tier(d.cat[s.cat][0]) if s.cat else 0
        part = s.cat in PART_CATALYSTS
        if part and s.entry not in ENGINEER_ITEMS:
            bad('6.7', d.cat[s.cat][0])
        if not s.effect:
            if min(over.values(), default=0) < 0:
                bad('5.4', f'статы {dict(s.stats)}, вставки {dict(total)}')
            need = (
                0
                if all(v <= mult for v in over.values())
                else 1 if excess <= 2 * mult else 2 if excess <= 4 * mult else 3
            )
            if need == 3 and b <= 50:
                bad('6.2', f'превышение {excess}, предел {4 * mult:g}')
                need = 2
            if s.drop and need == 1:
                need = 0
            if have < need and not part:
                bad('6.1', f'превышение {excess}, ступень {have} вместо {need}')
        if s.quality >= 3 and not s.drop and not s.cat:
            bad('6.3', 'катализатора нет')
        if s.cat and not (d.cat[s.cat][1] or 0) <= b <= (d.cat[s.cat][2] or 999):
            bad('6.4', d.cat[s.cat][0])
        if s.raid and s.cat != RAID_FLUX:
            bad('6.5', d.cat[s.cat][0] if s.cat else 'катализатора нет')
        if s.quality == 3 and s.effect and not s.stats and b > 50 and not s.raid:
            if not set(FLUX.get(s.cat, ())) & set(total):
                bad('6.6', d.cat[s.cat][0] if s.cat else 'катализатора нет')

        pattern = tuple(sorted(s.gems))
        seen[s.base, pattern, s.cat].append(s)
        if not part:
            twins[s.base, pattern].append((have, s))
        if s.orig:
            per_orig[s.orig].append(s)

    for group in seen.values():
        if len(group) > 1:
            rep.add('7.1', group[0].prof, group[0].entry, ' = '.join(f'{s.ref} «{s.name}» ({s.entry})' for s in group))
    for group in twins.values():
        plain = [(t, s) for t, s in group if not s.effect]
        for t1, a in plain:
            for t2, c in plain:
                if t1 < t2 and sum(c.stats.values()) <= sum(a.stats.values()):
                    rep.add(
                        '7.2',
                        c.prof,
                        c.entry,
                        f'{c.ref} «{c.name}» ({c.entry}) {sum(c.stats.values())} не сильнее '
                        f'{a.ref} «{a.name}» ({a.entry}) {sum(a.stats.values())}',
                    )
    for (orig, name), group in per_orig.items():
        suffixes = {s.name for s in group}
        if len(group) != 3 or len(suffixes) != 3:
            rep.add(
                '8.1', group[0].prof, orig, f'«{name}» ({orig}): эскизов {len(group)}, разных суффиксов {len(suffixes)}'
            )


def ptr_sketches(d, rep):
    recipes = {r['id']: r for r in d.q('SELECT * FROM ap_recipe WHERE enabled = 1')}
    synergies = d.q('SELECT * FROM ap_synergy WHERE enabled = 1')
    results = collections.defaultdict(list)
    output = {}
    for r in d.q('SELECT recipe_id, result_entry, count FROM ap_recipe_result'):
        results[r['recipe_id']].append(r['result_entry'])
        output[r['recipe_id']] = r['count']
    items = d.items(
        'SELECT result_entry e FROM ap_synergy UNION SELECT result_entry FROM ap_recipe_result '
        'UNION SELECT teach_item FROM ap_synergy UNION SELECT teach_item FROM ap_recipe'
    )
    game = {
        r['entry']: r
        for r in d.q(
            'SELECT o.* FROM acore_world.item_template o JOIN (SELECT DISTINCT result_entry FROM ap_synergy) s '
            'ON s.result_entry = o.entry'
        )
    }
    originals = collections.defaultdict(list)
    for r in d.q(
        "SELECT o.entry, o.name, o.class, o.subclass, o.InventoryType, o.ItemLevel, l.Name ru FROM item_template o "
        "LEFT JOIN item_template_locale l ON l.ID = o.entry AND l.locale = 'ruRU' "
        'WHERE o.entry < 100000 AND o.class IN (2, 4) AND (o.RandomProperty > 0 OR o.RandomSuffix > 0)'
    ):
        originals[r['name'], r['class'], r['subclass'], r['ItemLevel']].append((r['entry'], r['ru'] or r['name']))
    raid = {
        r['e']
        for r in d.q(
            'SELECT DISTINCT l.Item e FROM creature c JOIN creature_template t ON t.entry = c.id '
            'JOIN creature_loot_template l ON l.Entry = t.lootid '
            f"WHERE l.Reference = 0 AND c.map IN ({','.join(map(str, RAID_MAPS))})"
        )
    }

    # Разделы 1-3.
    for m in d.mats:
        if m['role'] == 'insert' and (m['ilvl_min'], m['ilvl_max']) != GEM_WINDOW[m['stat_value']]:
            rep.add(
                '2.1',
                m['profession_id'],
                m['entry'],
                f"профессия {m['profession_id']}, материал {m['entry']} "
                f"+{m['stat_value']}: {m['ilvl_min']}-{m['ilvl_max']}",
            )
    for t in d.types.values():
        if t['name_ru'] not in NO_SOCKETS and float(t['insert_mult']) != MULT.get(t['name_ru']):
            rep.add('3.1', t['profession_id'], t['id'], f"{t['name_ru']}: {t['insert_mult']}")

    metal = collections.defaultdict(list)
    for r in d.q(
        'SELECT x.recipe_id, x.part_idx, x.item_entry, x.count FROM ap_recipe_item x '
        'JOIN ap_recipe r ON r.id = x.recipe_id '
        'JOIN ap_type_part p ON p.type_id = r.type_id AND p.idx = x.part_idx '
        'JOIN ap_item_type t ON t.id = r.type_id '
        f'WHERE p.part_kind_id = CASE t.profession_id WHEN {LEATHERWORKER} THEN {LEATHER} '
        f'WHEN {TAILOR} THEN {CLOTH} WHEN {ENGINEER} THEN p.part_kind_id '
        f'WHEN {ENCHANTER} THEN p.part_kind_id ELSE {METAL} END '
        'ORDER BY x.recipe_id, x.part_idx'
    ):
        metal[r['recipe_id']].append((r['item_entry'], r['count']))
    ilvl, forge = {}, collections.defaultdict(set)
    for r in recipes.values():
        t = d.types[r['type_id']]
        res = [items[e] for e in results[r['id']] if e in items]
        if not res:
            continue
        b = ilvl[r['id']] = min(o['ItemLevel'] for o in res)
        where = f"основа {r['id']} «{r['name_ru']}», ilvl {b}"
        if r['acquire'] != 'forge':
            continue
        worn = res[0]['class'] == 4 and res[0]['InventoryType'] in CLOTHES
        if worn and (not r['slots_enabled'] or t['name_ru'] in NO_SOCKETS):
            rep.add('1.6', t['profession_id'], r['id'], f"{where}: {t['name_ru']}")
        if r['slots_enabled'] and any(
            any(o[f'stat_value{i}'] for i in range(1, 11))
            or any(o[f'spellid_{i}'] > 0 for i in range(1, 6))
            or any(o[x] for x in RES)
            or o['RandomProperty']
            or o['RandomSuffix']
            for o in res
        ):
            rep.add('1.7', t['profession_id'], r['id'], where)
        if t['name_ru'] not in NO_SOCKETS:
            forge[t['profession_id'], t['name_ru'], armor(t['profession_id'], res[0])].add(b)
            parts = metal[r['id']]
            main = parts[0][0] if parts else 0
            count = parts[0][1] if parts and t['name_ru'] in ARMOR else sum(n for e, n in parts if e == main)
            if t['profession_id'] == ENGINEER:
                if not engineer_ok(t['name_ru'], parts, b):
                    rep.add('1.5', ENGINEER, r['id'], f'{where}: {parts}')
            elif t['profession_id'] == ENCHANTER:
                if not enchanter_ok(t['name_ru'], parts, b):
                    rep.add('1.5', ENCHANTER, r['id'], f'{where}: {parts}')
            elif not main_ok(t['profession_id'], t['name_ru'], main, count, b):
                rep.add('1.5', t['profession_id'], r['id'], f'{where}: материал {main} ×{count}')
            skill = next(v for top, v in SKILL if b <= top)
            if r['req_skill'] != skill:
                rep.add('1.1', t['profession_id'], r['id'], f"{where}: навык {r['req_skill']} вместо {skill}")
            quality = (1, 3 if b >= 36 else 2)
            if (r['quality_min'], r['quality_max']) != quality:
                rep.add('1.2', t['profession_id'], r['id'], f"{where}: {r['quality_min']}-{r['quality_max']}")
        cheapest = min(res, key=lambda o: o['Quality'])
        price = None
        if t['profession_id'] in (ALCHEMIST, ENGINEER, ENCHANTER, OILS):
            made = output[r['id']] * (ALCHEMY_BATCH if t['profession_id'] == ALCHEMIST else 1)
            price = max(BLUEPRINT_MIN.get(r['req_skill'], 0), cheapest['SellPrice'] * made)
        check_book(rep, items, t['profession_id'], r['teach_item'], cheapest, where, price)

    out, books = [], collections.defaultdict(set)
    for s in synergies:
        r = recipes.get(s['recipe_id'])
        if not r or r['id'] not in ilvl:
            continue
        t, o = d.types[r['type_id']], items[s['result_entry']]
        drop = r['acquire'] == 'drop'
        name = o.get('ru') or o['name']
        where = f"эскиз {s['id']} «{name}» ({o['entry']})"
        if drop and o['Quality'] < 3:
            rep.add('1.3', t['profession_id'], o['entry'], where)
        check_book(rep, items, t['profession_id'], s['teach_item'], o, where)
        if o['entry'] < 100000 and (
            o['RequiredLevel'] > CLASSIC[0] or o['ItemLevel'] > CLASSIC[1] or o['entry'] >= CLASSIC[2]
        ):
            rep.add(
                '5.6', t['profession_id'], o['entry'], f"{where}: уровень {o['RequiredLevel']}, ilvl {o['ItemLevel']}"
            )
        orig = None
        if o['entry'] >= 100000 and ' of ' in o['name']:
            for m in re.finditer(' of ', o['name']):
                found = originals.get((o['name'][: m.start()], o['class'], o['subclass'], o['ItemLevel']))
                if found:
                    orig = found[0]
            if orig:
                books[orig].add(s['teach_item'])
        edits = []
        if o['entry'] in game:
            old, new = primary(game[o['entry']]), primary(o)
            edits = [f'стат {k}: {old[k]} → {new[k]}' for k in set(old) | set(new) if abs(old[k] - new[k]) > 4]
        out.append(
            Sketch(
                f"эскиз {s['id']}",
                o['entry'],
                name,
                orig if t['profession_id'] != 1 else None,
                r['id'],
                ilvl[r['id']],
                t['name_ru'],
                t['profession_id'],
                drop,
                drop and any(e in raid for e in results[r['id']]),
                o['Quality'],
                o['ItemLevel'],
                [int(x) for x in s['pattern'].split(',') if int(x)],
                s['catalyst_entry'],
                primary(o),
                edits,
                has_effect(o),
                armor(t['profession_id'], o),
            )
        )

    named = {s.entry: s for s in out if s.entry < 100000}
    source = {s.orig[0]: s for s in out if s.orig}
    for table in ('creature', 'reference', 'gameobject', 'item', 'pickpocketing', 'fishing'):
        for r in d.q(
            f'SELECT DISTINCT l.Item e FROM {table}_loot_template l '
            'JOIN item_template i ON i.entry = l.Item WHERE l.Reference = 0 AND i.class IN (2, 4)'
        ):
            s = named.get(r['e']) or source.get(r['e'])
            if s:
                rep.add('8.2', s.prof, r['e'], f"{table}: предмет {r['e']}, {s.ref} «{s.name}»")
    sold = {r['item']: 'торговец' for r in d.q('SELECT DISTINCT item FROM npc_vendor')}
    reward = [f'RewardItem{i}' for i in range(1, 5)] + [f'RewardChoiceItemID{i}' for i in range(1, 7)]
    for r in d.q(f"SELECT {','.join(reward)} FROM quest_template"):
        sold.update({e: 'награда за задание' for e in r.values() if e})
    for e, s in named.items():
        if e in sold:
            rep.add('5.1', s.prof, e, f'{s.ref} «{s.name}» ({e}): {sold[e]}')
    check_chances(d, rep, books)
    check_sources(d, rep, recipes, results)
    return out, forge


def check_chances(d, rep, books):
    """8.3: книги одного оригинала стоят в добыче вместе и с равным шансом.

    Строка добычи держит книгу либо таблицу ссылок книги с номером «книга × 10».
    """
    owner = {b: o for o, group in books.items() for b in group if b}
    for table in ('creature', 'reference', 'gameobject', 'item', 'pickpocketing', 'fishing'):
        rows = collections.defaultdict(list)
        for r in d.q(
            f'SELECT Entry, Item, Reference, Chance FROM {table}_loot_template '
            'WHERE Item BETWEEN 190000 AND 199999 OR Reference BETWEEN 1900000 AND 1999999 '
            'OR Item BETWEEN 210000 AND 219999 OR Reference BETWEEN 2100000 AND 2199999'
        ):
            book = r['Reference'] // 10 if r['Reference'] else r['Item']
            own = 1900000 <= r['Entry'] <= 1999999 or 2100000 <= r['Entry'] <= 2199999
            if book in owner and not (table == 'reference' and own):
                rows[r['Entry'], owner[book]].append((book, float(r['Chance'])))
        for (entry, orig), group in rows.items():
            times = collections.Counter(b for b, _ in group)
            chances = [c for _, c in group]
            if (
                set(times) != books[orig]
                or len(set(times.values())) > 1
                or max(chances) - min(chances) > max(chances) * 0.02
            ):
                rep.add(
                    '8.3',
                    0,
                    orig[0],
                    f'{table} {entry}: «{orig[1]}» ({orig[0]}), книг {len(times)} из {len(books[orig])}, '
                    f'шанс {min(chances):g}-{max(chances):g}',
                )


def check_sources(d, rep, recipes, results):
    """1.4: сломанная основа падает на карте подземелья или рейда."""
    broken = {e: r for r in recipes.values() if r['acquire'] == 'drop' for e in results[r['id']]}
    if not broken:
        return
    ids = ','.join(map(str, broken))
    dungeons = {r['map'] for r in d.q('SELECT map FROM instance_template')}
    refs = collections.defaultdict(set)
    for r in d.q(f'SELECT Entry, Item FROM reference_loot_template WHERE Reference = 0 AND Item IN ({ids})'):
        refs[r['Entry']].add(r['Item'])
    for _ in range(3):
        if refs:
            for r in d.q(
                f"SELECT Entry, Reference FROM reference_loot_template WHERE Reference IN ({','.join(map(str, refs))})"
            ):
                refs[r['Entry']] |= refs[r['Reference']]
    maps, dropped = collections.defaultdict(set), set()
    for table, spawns in (
        ('creature', 'SELECT DISTINCT t.lootid loot, c.map FROM creature c JOIN creature_template t ON t.entry = c.id'),
        (
            'gameobject',
            'SELECT DISTINCT t.Data1 loot, g.map FROM gameobject g '
            'JOIN gameobject_template t ON t.entry = g.id WHERE t.type = 3',
        ),
    ):
        where = collections.defaultdict(set)
        for r in d.q(spawns):
            where[r['loot']].add(r['map'])
        for r in d.q(
            f'SELECT Entry, Item, Reference FROM {table}_loot_template '
            f"WHERE Item IN ({ids}) OR Reference IN ({','.join(map(str, refs)) or 0})"
        ):
            for e in refs[r['Reference']] if r['Reference'] else {r['Item']}:
                dropped.add(e)
                maps[e] |= where[r['Entry']]
    for e, r in broken.items():
        prof = d.types[r['type_id']]['profession_id']
        if maps[e] and not maps[e] & dungeons:
            rep.add('1.4', prof, e, f"«{r['name_ru']}» ({e}): карты {sorted(maps[e])}")
        elif not maps[e]:
            rep.manual['1.4'].append(
                f"«{r['name_ru']}» ({e}): " + ('источник призывается' if e in dropped else 'источника нет')
            )


def check_book(rep, items, prof, book, product, where, buy=None):
    b = items.get(book)
    if not b:
        rep.add('9.1', prof, product['entry'], where)
        return
    if b['Quality'] != product['Quality']:
        rep.add('9.2', prof, product['entry'], f"{where}: книга {b['Quality']}, изделие {product['Quality']}")
    # Рецепт субстанции учит обоим направлениям, цена - по первому: их покупают, но не продают.
    if book in ESSENCE_BOOKS:
        price = ESSENCE_BOOKS[book]
    else:
        price = max(1, (buy or product['SellPrice']) // 4)
    if buy and b['BuyPrice'] != buy:
        rep.add('9.3', prof, product['entry'], f"{where}: цена покупки {b['BuyPrice']} вместо {buy}")
    if b['SellPrice'] != price:
        rep.add('9.3', prof, product['entry'], f"{where}: {b['SellPrice']} вместо {price}")


# Книга субстанции: цена продажи - 1/16 цены покупки большой субстанции (#388).
ESSENCE_BOOKS = {190446: 150, 190447: 562, 190448: 1875, 190449: 3750, 190450: 7500, 190451: 7500, 190452: 7500}

SLOT_CARD = {
    285: 'Шлем',
    286: 'Наплечники',
    287: 'Нагрудник',
    288: 'Пояс',
    289: 'Поножи',
    290: 'Сапоги',
    291: 'Наручи',
    292: 'Перчатки',
    298: 'Щит',
    299: 'Щит',
    300: 'Щит',
    301: 'Щит',
}
PREFIX = {
    'Шл': 'Шлем',
    'Нп': 'Наплечники',
    'Нг': 'Нагрудник',
    'Пс': 'Пояс',
    'Пн': 'Поножи',
    'Сп': 'Сапоги',
    'Нр': 'Наручи',
    'Пр': 'Перчатки',
    'Пл': 'Плащ',
}
RAID_CARDS = (294, 301)
# Карточки Кожевничества, номер: слот и вид доспеха (1 - ткань, 2 - кожа, 3 - кольчуга).
LEATHER_CARD = {
    317: ('Нагрудник', 2),
    318: ('Шлем', 2),
    319: ('Наплечники', 2),
    320: ('Пояс', 2),
    321: ('Поножи', 2),
    322: ('Сапоги', 2),
    323: ('Наручи', 2),
    324: ('Перчатки', 2),
    325: ('Шлем', 2),
    326: ('Наплечники', 2),
    327: ('Нагрудник', 2),
    328: ('Пояс', 2),
    329: ('Поножи', 2),
    330: ('Сапоги', 2),
    331: ('Наручи', 2),
    332: ('Перчатки', 2),
    333: ('Шлем', 3),
    334: ('Наплечники', 3),
    335: ('Нагрудник', 3),
    336: ('Пояс', 3),
    337: ('Поножи', 3),
    338: ('Сапоги', 3),
    339: ('Наручи', 3),
    340: ('Перчатки', 3),
    349: ('Плащ', 1),
}
LEATHER_DUNGEON = (341, 343)
LEATHER_RAID = (342, 344)
LEATHER_SET = (350,)
# Карточки Портняжного дела, номер: слот; None - слот стоит в колонке «Основа».
TAILOR_CARD = {
    355: None,
    360: 'Шлем',
    361: 'Наплечники',
    362: 'Нагрудник',
    363: 'Пояс',
    364: 'Поножи',
    365: 'Сапоги',
    366: 'Наручи',
    367: 'Перчатки',
    368: 'Шлем',
    369: 'Наплечники',
    370: 'Нагрудник',
    371: 'Пояс',
    372: 'Поножи',
    373: 'Сапоги',
    374: 'Наручи',
    375: 'Перчатки',
    376: 'Нагрудник',
    377: 'Плащ',
    378: 'Плащ',
    379: 'Плащ',
    380: 'Плащ',
}
TAILOR_DUNGEON = (381, 382)
TAILOR_RAID = (383, 384)
SLOT_CARD.update({n: slot for n, (slot, _) in LEATHER_CARD.items()})
SLOT_CARD.update(TAILOR_CARD)
RAID_CARDS += LEATHER_RAID + TAILOR_RAID
DROP_CARDS = (293, 294, 300, 301) + LEATHER_DUNGEON + LEATHER_RAID + TAILOR_DUNGEON + TAILOR_RAID
# Карточки Инженерного дела.
ENGINEER_CARD = {395: 'Ружье', 396: 'Лук', 397: 'Арбалет', 400: 'Очки'}
ENGINEER_DROP = (398,)
ENGINEER_GOODS = (392, 393, 394)
# Карточки Наложения чар.
ENCHANTER_CARD = {410: 'Посох', 411: 'Жезл', 412: 'Сфера', 413: 'Сфера'}
ENCHANTER_DROP = (414,)
ENCHANTER_GOODS = (415,)
SLOT_CARD.update(ENGINEER_CARD)
SLOT_CARD.update(ENCHANTER_CARD)
DROP_CARDS += ENGINEER_DROP + ENCHANTER_DROP
STAT_RE = r'(ловкость|сила|интеллект|дух|выносливость)'


def card_sketches(d, rep, ids):
    sys.path.insert(0, '/app')
    from app import board

    bases = {
        norm(r['name_ru']): r
        for r in d.q("SELECT r.id, r.name_ru, r.type_id FROM ap_recipe r WHERE r.acquire = 'forge' AND r.enabled = 1")
    }
    forge = collections.defaultdict(set)
    for r in d.q(
        "SELECT r.type_id, MIN(i.ItemLevel) l, MIN(i.subclass) subclass FROM ap_recipe r "
        "JOIN ap_recipe_result x ON x.recipe_id = r.id "
        "JOIN item_template i ON i.entry = x.result_entry WHERE r.acquire = 'forge' AND r.enabled = 1 "
        'GROUP BY r.id, r.type_id'
    ):
        t = d.types[r['type_id']]
        forge[t['profession_id'], t['name_ru'], armor(t['profession_id'], r)].add(r['l'])
    rows, goods, bases_seen = [], collections.defaultdict(list), collections.defaultdict(list)
    for n in ids:
        base = hdr = None
        for line in board.get_card(n)['body'].split('\n'):
            m = re.match(r'### (\S+) \(ilvl (\d+)\)', line)
            if m:
                base = (m[1], int(m[2]))
            elif line.startswith('### '):
                base = None
            if not line.startswith('|'):
                hdr = None
                continue
            cells = [x.strip() for x in line.strip('|').split('|')]
            if hdr is None:
                hdr = cells
            elif not set(line) <= set('|- ') and 'Вставки' in hdr and 'Статы' in hdr:
                rows.append((n, base, dict(zip(hdr, cells)), line))
            elif not set(line) <= set('|- ') and 'Навык' in hdr and n in ENGINEER_GOODS + ENCHANTER_GOODS:
                c = dict(zip(hdr, cells))
                prof = ENCHANTER if n in ENCHANTER_GOODS else ENGINEER
                skill = next(v for top, v in SKILL if int(c['ilvl']) <= top)
                if int(c['ilvl']) > 1 and int(c['Навык']) != skill:
                    rep.add('1.1', prof, 0, f"#{n} {c['Изделие']}, ilvl {c['ilvl']}: {c['Навык']} вместо {skill}")
                cset = frozenset(re.findall(r'\((\d+)\) ×(\d+)', line))
                goods[n, cset].append(c['Изделие'])
            elif not set(line) <= set('|- ') and 'Навык' in hdr and n in SLOT_CARD:
                c = dict(zip(hdr, cells))
                slot = SLOT_CARD[n] or re.sub(r' \(.*\)$', '', c['Основа'])
                b, where = int(c['ilvl']), f"#{n} основа {c['Основа']}, ilvl {c['ilvl']}"
                prof = card_prof(d, n, slot)
                forge[prof, slot, LEATHER_CARD.get(n, (slot, 0))[1]].add(b)
                skill = next(v for top, v in SKILL if b <= top)
                if int(c['Навык']) != skill:
                    rep.add('1.1', prof, 0, f"{where}: навык {c['Навык']} вместо {skill}")
                if prof == ENGINEER:
                    parts = [(int(e), int(k)) for e, k in re.findall(r'\((\d+)\) ×(\d+)', line)]
                    if not engineer_ok(slot, parts, b):
                        rep.add('1.5', prof, c['Основа'], f'{where}: {parts}')
                    continue
                if prof == ENCHANTER:
                    parts = [(int(e), int(k)) for e, k in re.findall(r'\((\d+)\) ×(\d+)', line)]
                    if not enchanter_ok(slot, parts, b):
                        rep.add('1.5', prof, c['Основа'], f'{where}: {parts}')
                    price = int(c['Цена чертежа, меди'])
                    if price < BLUEPRINT_MIN[skill]:
                        rep.add('9.3', prof, c['Основа'], f'{where}: {price} меньше {BLUEPRINT_MIN[skill]}')
                    bases_seen[prof, slot, frozenset(parts)].append(f"#{n} {c['Основа']}")
                    continue
                column = {LEATHERWORKER: 'Кожа', TAILOR: 'Ткань'}.get(prof, 'Металл')
                main = c.get(column) or c.get('Кайма', '')
                m = re.search(r'\((\d+)\) ×(\d+)', main)
                if not m or not main_ok(prof, slot, int(m[1]), int(m[2]), b):
                    rep.add('1.5', prof, c['Основа'], f'{where}: {main}')
    for (prof, *_), names in bases_seen.items():
        if len(names) > 1:
            rep.add('7.1', prof, 0, 'состав основы: ' + ' = '.join(names))
    for (n, _), names in goods.items():
        if len(names) > 1:
            rep.add('7.1', ENCHANTER if n in ENCHANTER_GOODS else ENGINEER, 0, f"#{n}: {' = '.join(names)}")
    ids_found = {int(m[1]) for *_, line in rows if (m := re.search(r'\((\d+)\)', line))}
    items = d.items(' UNION '.join(f'SELECT {e} e' for e in ids_found)) if ids_found else {}
    out = []
    for n, base, c, line in rows:
        try:
            entry, found = int(re.search(r'\((\d+)\)', line)[1]), None
            o, drop = items[entry], n in DROP_CARDS
            slot = SLOT_CARD.get(n) or c.get('Слот') or c.get('Тип')
            if drop:
                key, ilvl = ('добыча', entry), int(c['ilvl'])
            elif 'Основа, ilvl' in c:
                name, lvl = c['Основа, ilvl'].rsplit(',', 1)
                name, ilvl = name.strip('«» '), int(lvl)
                if name[:2] in PREFIX and name[2:].isdigit():
                    key, slot = name, PREFIX[name[:2]]
                else:
                    found = bases[norm(name)]
                    key, slot = found['id'], d.types[found['type_id']]['name_ru']
            else:
                key, ilvl = base
            gems = []
            for part in c['Вставки'].split(' + '):
                m = re.match(r'(.+?)(?: ×(\d))?$', part)
                gems += [d.by_name[norm(m[1])]] * int(m[2] or 1)
            cat = 0 if c['Катализатор'] == '-' else d.by_name[norm(c['Катализатор'])]
            stats = collections.Counter()
            for m in re.finditer(STAT_RE + r' \+(\d+)', c['Статы']):
                stats[STATS[m[1]]] += int(m[2])
            edits = []
            for m in re.finditer(STAT_RE + r' (\d+) → (\d+)', c.get('Правка', c.get('Правка статов', ''))):
                if stats[STATS[m[1]]] == int(m[2]):
                    stats[STATS[m[1]]] = int(m[3])
                if abs(int(m[2]) - int(m[3])) > 4:
                    edits.append(m[0])
            copy = c.get('Копия')
            name = re.sub(r'\s*\(\d+\)$', '', copy or '').replace('копия ', '').strip('«» ') or o.get('ru') or o['name']
            random = o['RandomProperty'] or o['RandomSuffix']
            rest = re.sub(STAT_RE + r' \+\d+', '', c['Статы']).strip(' ,-')
            prof = d.types[found['type_id']]['profession_id'] if found else card_prof(d, n, slot)
            out.append(
                Sketch(
                    f'#{n}',
                    entry,
                    name,
                    (entry, o.get('ru') or o['name']) if random else None,
                    key,
                    ilvl,
                    slot,
                    prof,
                    drop,
                    n in RAID_CARDS or c.get('Где') == 'рейд',
                    o['Quality'],
                    o['ItemLevel'],
                    gems,
                    cat,
                    stats,
                    edits,
                    bool(rest) or not stats,
                    armor(prof, o),
                )
            )
        except (KeyError, TypeError, ValueError) as e:
            rep.add('0', 0, 0, f'#{n}: {type(e).__name__} {e}: {line[:140]}')
    return out, forge


def card_prof(d, card, type_name):
    if card in LEATHER_CARD or card in LEATHER_DUNGEON + LEATHER_RAID + LEATHER_SET:
        return LEATHERWORKER
    if card in TAILOR_CARD or card in TAILOR_DUNGEON + TAILOR_RAID:
        return TAILOR
    if card in ENGINEER_CARD or card in ENGINEER_DROP:
        return ENGINEER
    if card in ENCHANTER_CARD or card in ENCHANTER_DROP:
        return ENCHANTER
    return next((1 for t in d.types.values() if t['name_ru'] == type_name and t['profession_id'] == 1), ARMORSMITH)


def selftest(d):
    """Портит данные в памяти: каждое правило обязано сработать."""
    clean = Report()
    sketches, _ = ptr_sketches(d, clean)
    game = next(s for s in sketches if s.entry < 100000 and not s.effect)
    copy = next(s for s in sketches if s.orig)
    base = game._replace(
        type='Меч',
        prof=1,
        drop=False,
        raid=False,
        quality=2,
        ilvl=46,
        item_ilvl=48,
        orig=None,
        gems=[3864],
        cat=0,
        stats=collections.Counter({4: 4}),
        edits=[],
        effect=False,
        sub=0,
    )
    first = Report()
    check_sketches(d, first, [base])
    result = {'исправный эскиз': not any(first.rows.values())}

    def sketch(rule, *group, forge=None):
        r = Report()
        check_sketches(d, r, group, forge)
        result[rule] = result.get(rule, True) and bool(r.rows[rule])

    power = lambda n: collections.Counter({4: n})
    sketch('2.2', base._replace(gems=[7910]))
    sketch('4.2', base._replace(gems=[3864, 3864], effect=True, stats=collections.Counter()))
    sketch('5.2', base._replace(item_ilvl=40))
    sketch('5.3', base._replace(gems=[3864] * 3))
    sketch('5.3', base._replace(quality=4, gems=[3864] * 3))
    sketch('5.3', base._replace(quality=3, ilvl=30, gems=[1206] * 3, cat=3478))
    sketch('5.4', base._replace(stats=power(3)))
    sketch('5.5', base._replace(edits=['сила 1 → 9']))
    sketch('5.7', base._replace(ilvl=36), forge={(1, 'Меч', 0): {36, 46}})
    lower = base._replace(ref='младшая', ilvl=36, base=-1)
    filled = [base, base._replace(stats=power(5), cat=3486), base._replace(stats=power(6), cat=180482)]
    for group, allowed in ((filled, True), (filled[2:], False)):
        r = Report()
        check_sketches(d, r, [lower, *group], {(1, 'Меч', 0): {36, 46}})
        result[f'5.7, соседняя младшая основа, {len(group)}'] = bool(r.rows['5.7']) != allowed
    sketch('6.1', base._replace(stats=power(6)))
    sketch('6.1', base._replace(stats=power(8), cat=3486))
    sketch('6.2', base._replace(stats=power(9), cat=180482))
    sketch('6.3', base._replace(quality=3))
    sketch('6.4', base._replace(cat=3470))
    sketch('6.5', base._replace(raid=True, cat=3486))
    flux = base._replace(quality=3, effect=True, stats=collections.Counter(), ilvl=51, item_ilvl=51, gems=[7910])
    sketch('6.6', flux._replace(cat=7966))
    sketch('6.6', flux._replace(cat=185005))
    r = Report()
    check_sketches(d, r, [flux._replace(cat=185004)])
    result['6.6, исправный эскиз'] = not any(r.rows.values())
    r = Report()
    boots = base._replace(entry=7189, stats=power(20), ilvl=40, item_ilvl=45, cat=10560)
    check_sketches(d, r, [boots])
    result['6.7, исправный эскиз'] = not any(r.rows[x] for x in ('6.1', '6.3', '6.4', '6.7'))
    sketch('6.7', base._replace(cat=10560))
    sketch('6.4', boots._replace(ilvl=30))
    sketch('7.1', base, base)
    sketch('7.2', base, base._replace(cat=3486))
    sketch('8.1', base._replace(orig=(1, 'оригинал')))

    cache = {}

    class Broken(Data):
        def __init__(self, tag, change):
            self.tag, self.change = tag, change
            super().__init__()

        def q(self, sql, args=None):
            key = sql, repr(args)
            if key not in cache:
                cache[key] = super().q(sql, args)
            r = [dict(x) for x in cache[key]]
            if self.tag in sql:
                self.change(r)
            return r

    def table(rule, tag, change):
        r = Report()
        out, _ = ptr_sketches(Broken(tag, change), r)
        if rule == '5.5':
            ok = any(s.edits for s in out)
        else:
            ok = len(r.rows[rule]) > len(clean.rows[rule])
        result[rule] = result.get(rule, True) and ok

    def every(**values):
        return lambda rows: [x.update(values) for x in rows]

    def raise_stat(rows):
        for x in rows:
            if x['entry'] == game.entry:
                x[next(f'stat_value{i}' for i in range(1, 11) if 3 <= x[f'stat_type{i}'] <= 7)] += 5

    def book(**values):
        return lambda rows: [
            x.update(values)
            for x in rows
            if 190000 <= x['entry'] <= 199999 or 210000 <= x['entry'] <= 219999
        ]

    table('1.1', 'FROM ap_recipe WHERE', every(req_skill=1))
    table('1.2', 'FROM ap_recipe WHERE', every(quality_max=4))
    table('1.3', 'SELECT i.*', every(Quality=2))
    table(
        '1.4',
        'FROM creature c JOIN creature_template t ON t.entry = c.id',
        lambda rows: [x.update(map=0) for x in rows if 'map' in x],
    )
    table('1.5', 'x.part_idx', every(count=1))
    table('1.6', 'FROM ap_recipe WHERE', every(slots_enabled=0))
    table('1.7', 'SELECT i.*', every(stat_value1=5))
    good = (('Шлем', 30, 6), ('Нагрудник', 51, 7), ('Наручи', 9, 3), ('Плащ', 5, 3), ('Пояс', 10, 4), ('Пояс', 50, 4))
    result['1.5, рулоны'] = all(
        bolts_ok(slot, 2996, n, ilvl) and not any(bolts_ok(slot, 2996, n + x, ilvl) for x in (-1, 1))
        for slot, ilvl, n in good
    ) and not bolts_ok('Шлем', 2318, 6, 30)
    good = (
        ('Ружье', 5, ((4361, 2), (4359, 2), (4399, 1))),
        ('Лук', 36, ((4470, 4), (4291, 1), (3859, 4))),
        ('Арбалет', 51, ((4400, 1), (12359, 7), (15994, 1), (14341, 1))),
        ('Очки', 40, ((10561, 1), (10558, 3), (4234, 6))),
    )
    result['1.5, Инженерное дело'] = all(
        engineer_ok(slot, parts, ilvl) and not engineer_ok(slot, [(e, 1) for e, _ in parts], ilvl)
        for slot, ilvl, parts in good
    )
    good = (
        ('Посох', 5, ((4470, 1), (2318, 1), (10940, 3), (10938, 2))),
        ('Посох', 51, ((11291, 1), (8170, 1), (16204, 8), (16203, 2), (14344, 1))),
        ('Жезл', 30, ((11291, 1), (11083, 3), (11082, 1))),
        ('Сфера', 36, ((11291, 1), (11137, 4), (11135, 1), (11177, 1))),
    )
    result['1.5, Наложение чар'] = all(
        enchanter_ok(slot, parts, ilvl)
        and not any(
            enchanter_ok(slot, [(e, n + (i == j)) for j, (e, n) in enumerate(parts)], ilvl) for i in range(len(parts))
        )
        for slot, ilvl, parts in good
    )
    cloak = {t['profession_id']: t['id'] for t in d.types.values() if t['name_ru'] == 'Плащ'}

    def retype(rows):
        for x in rows:
            if x['type_id'] == cloak[LEATHERWORKER]:
                x['type_id'] = cloak[TAILOR]

    r = Report()
    ptr_sketches(Broken('FROM ap_recipe WHERE', retype), r)
    result['1.5, основа Портного с кожей'] = any(prof == TAILOR for prof, *_ in r.rows['1.5'])
    table('2.1', 'SELECT * FROM ap_material', every(ilvl_max=35))
    table('3.1', 'SELECT * FROM ap_item_type', every(insert_mult=4))
    table('5.1', 'npc_vendor', lambda rows: rows.append({'item': game.entry}))
    table('5.1', 'quest_template', lambda rows: rows[0].update(RewardItem1=game.entry))
    table('5.5', 'acore_world.item_template', raise_stat)
    table('5.6', 'SELECT i.*', every(RequiredLevel=70))
    table('8.2', 'creature_loot_template l JOIN item', lambda rows: rows.append({'e': game.entry}))
    table('8.2', 'creature_loot_template l JOIN item', lambda rows: rows.append({'e': copy.orig[0]}))
    table('8.3', 'Chance FROM reference_loot', lambda rows: [x.update(Chance=x['Item'] % 7 + 1) for x in rows])
    table('8.3', 'Chance FROM gameobject_loot', lambda rows: rows.__delitem__(slice(0, None, 5)))
    table('9.1', 'FROM ap_synergy WHERE', lambda rows: rows[0].update(teach_item=0))
    table('9.2', 'SELECT i.*', book(Quality=1))
    table('9.3', 'SELECT i.*', book(SellPrice=0))
    r = Report()
    ptr_sketches(Broken('SELECT i.*', book(BuyPrice=1)), r)
    result['9.3, чертежи'] = {prof for prof, *_ in r.rows['9.3']} == {ALCHEMIST, ENGINEER, ENCHANTER, OILS}
    result.update({rule: False for rule in TITLES if rule != '0' and rule not in result})
    bad = [rule for rule, ok in result.items() if not ok]
    print(
        f"Самопроверка: правил {len(TITLES) - 1}, " + (f"не сработали: {', '.join(bad)}" if bad else 'все срабатывают')
    )
    return not bad


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--cards', nargs='+', help='номера карточек или диапазоны')
    p.add_argument('--rule', help='показать одно правило')
    p.add_argument('--all', action='store_true', help='показать все строки')
    p.add_argument('--selftest', action='store_true', help='проверить сами проверки')
    a = p.parse_args()
    d, rep = Data(), Report()
    if a.selftest:
        sys.exit(0 if selftest(d) else 1)
    if a.cards:
        ids = [i for x in a.cards for i in range(int(x.split('-')[0]), int(x.split('-')[-1]) + 1)]
        sketches, forge = card_sketches(d, rep, ids)
    else:
        sketches, forge = ptr_sketches(d, rep)
    check_sketches(d, rep, sketches, forge)

    print(f"{'Карточки' if a.cards else 'PTR'}: эскизов {len(sketches)}")
    failed = 0
    checked = [r for r in TITLES if not a.rule or r == a.rule]
    if a.cards:
        checked = [
            r
            for r in checked
            if r not in ('1.2', '1.3', '1.4', '1.6', '1.7', '2.1', '3.1', '5.1', '5.6', '8.2', '8.3') and r[0] != '9'
        ]
    for rule in checked:
        groups = collections.defaultdict(list)
        for prof, entry, text in rep.rows[rule]:
            if (rule, entry) in EXCEPTIONS:
                groups[f'исключение, {EXCEPTIONS[rule, entry]}'].append(text)
            elif not a.cards and (rule, prof) in PENDING:
                groups[PENDING[rule, prof] if ',' in PENDING[rule, prof] else f'ждёт {PENDING[rule, prof]}'].append(
                    text
                )
            else:
                groups['НАРУШЕНИЕ'].append(text)
        failed += len(groups.get('НАРУШЕНИЕ', []))
        if not groups:
            if rule != '0':
                print(f'{rule} {TITLES[rule]}: соблюдается')
        for kind, texts in sorted(groups.items()):
            print(f'{rule} {TITLES[rule]}: {kind} - {len(texts)}')
            show = texts if a.all else texts[:5] if kind == 'НАРУШЕНИЕ' else []
            for x in show:
                print('    ' + x)
            if show and len(show) < len(texts):
                print(f'    … ещё {len(texts) - len(show)}')
        if rep.manual[rule]:
            print(f'{rule} {TITLES[rule]}: проверить вручную - {len(rep.manual[rule])}')
            for x in rep.manual[rule] if a.all else []:
                print('    ' + x)
    print(f'Нарушений: {failed}')
    sys.exit(1 if failed else 0)


main()
