# -*- coding: utf-8 -*-
"""Справочник подписей добычи: GatherData.lua аддона AdvProfUI.

    python gather_data.py <Lock.dbc>

Имена жил и трав, инструменты и их уровень берутся из acore_world_ptr через
контейнер панели, требования - из Lock.dbc. Границы ступеней совпадают с
AdvancedProfessionsGathering.cpp.
"""
import json
import os
import struct
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'modules', 'mod-advanced-professions',
                   'ClientAddon', 'AdvProfUI', 'GatherData.lua')
HERBS, MINING, SKINNING = 182, 186, 393
LOCK_TYPES = {2: HERBS, 3: MINING}
BOUNDS = {HERBS: (100, 170, 230, 270), MINING: (125, 175, 230, 255)}
QUERY = '''
import json, sys
sys.path.insert(0, '/app')
from app.db import query
W = 'acore_world_ptr.'
nodes = query(f"SELECT DISTINCT g.Data0 `lock`, COALESCE(l.name, g.name) name "
              f"FROM {W}gameobject_template g JOIN {W}gameobject s ON s.id = g.entry "
              f"LEFT JOIN {W}gameobject_template_locale l ON l.entry = g.entry "
              f"AND l.locale = 'ruRU' WHERE g.type = 3")
tools = query(f"SELECT t.entry, t.skill_id skill, t.tier, i.RequiredLevel level "
              f"FROM {W}ap_gathering_tool t JOIN {W}item_template i ON i.entry = t.entry "
              f"ORDER BY t.skill_id, t.tier, t.entry")
print(json.dumps([[dict(r) for r in nodes], [dict(r) for r in tools]]))
'''


def locks(path):
    """Замки с единственным условием - навыком трав или руды."""
    data = open(path, 'rb').read()
    count, _, size, _ = struct.unpack('<4I', data[4:20])
    out = {}
    for i in range(count):
        row = struct.unpack_from('<25i', data, 20 + i * size)
        cases = [(row[1 + k], row[9 + k], row[17 + k]) for k in range(8) if row[1 + k]]
        if len(cases) == 1 and cases[0][0] == 2 and cases[0][1] in LOCK_TYPES:
            out[row[0]] = (LOCK_TYPES[cases[0][1]], cases[0][2])
    return out


def main(path):
    known = locks(path)
    raw = subprocess.run(['docker', 'exec', '-i', 'ac-admin-panel', 'python', '-'],
                         input=QUERY.encode(), capture_output=True, check=True).stdout
    nodes, tools = json.loads(raw)
    found = {}
    for node in nodes:
        if node['lock'] not in known:
            continue
        skill, need = known[node['lock']]
        tier = 1 + sum(need >= bound for bound in BOUNDS[skill])
        key = (skill, node['name'])
        if found.setdefault(key, tier) != tier:
            print('разные ступени: %s' % node['name'])
            found[key] = min(found[key], tier)
    lines = ['-- Создано gather_data.py, вручную не править.',
             'AdvProfGather = {', '    nodes = {']
    for (skill, name), tier in sorted(found.items(), key=lambda x: (x[0][0], x[1], x[0][1])):
        lines.append('        ["%s"] = { %d, %d },' % (name.replace('"', '\\"'), skill, tier))
    lines += ['    },', '    -- предмет, навык, ступень, уровень персонажа', '    tools = {']
    for t in tools:
        lines.append('        { %d, %d, %d, %d },' % (t['entry'], t['skill'], t['tier'], t['level']))
    lines += ['    },', '}', '']
    with open(OUT, 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(lines))
    print('имен %d, инструментов %d' % (len(found), len(tools)))


if __name__ == '__main__':
    main(sys.argv[1])
