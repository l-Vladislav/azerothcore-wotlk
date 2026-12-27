# -*- coding: utf-8 -*-
"""Текстуры окна Bench.lua (выделка, плавка, прядение, распыление).

    python bench_kit.py <папка bench>

Папка bench: generated/*.jpeg (фон #FF00FF, свечение - на чёрном). Результат -
bench-*.blp в textures аддона и BenchAtlas.lua с координатами мелких деталей.
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy import ndimage

from tga2blp import write_blp

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.join(HERE, '..', '..', 'modules', 'mod-advanced-professions',
                     'ClientAddon', 'AdvProfUI')
OUT = os.path.join(ADDON, 'textures')

# Рама и правая панель верстака; tint - цвет металла арки.
STATIONS = {
    'tanning': ('Wood_frame', 'Right_panel_leather', (112, 112, 670, 896),
                (0.92, 0.90, 0.88)),
    'forge': ('Stone_frame', 'Right_panel_metal', (86, 86, 723, 918),
              (0.86, 0.88, 0.90)),
    'spinning': ('Light_Wood_frame', 'Right_panel_blue_clock',
                 (112, 112, 671, 896), (1.45, 1.08, 0.62)),
    'disenchanting': ('Runes_frame', 'Right_panel_rune',
                      (180, 230, 534, 662), (0.88, 0.96, 1.06)),
}
# Панели, у которых взята одна середина: край затемняется.
SHADED = {'disenchanting'}
FRAME_BOX = (40, 28, 1208, 804)
FRAME_W, FRAME_H = 1020, 678

# имя: лист, область листа, размер в атласе
PARTS = {
    'bar': ('progress_bar', (108, 167, 1044, 284), (416, 52)),
    'bar-fill': ('progress_bar', (148, 624, 1004, 674), (416, 28)),
    'track': ('scrolls', (78, 42, 206, 715), (30, 158)),
    'thumb': ('scrolls', (286, 190, 450, 566), (30, 69)),
    'thumb-down': ('scrolls', (530, 190, 696, 566), (30, 69)),
    'up': ('scrolls', (776, 128, 982, 334), (36, 36)),
    'down': ('scrolls', (1060, 128, 1267, 334), (36, 36)),
    'up-down': ('scrolls', (776, 422, 982, 629), (36, 36)),
    'down-down': ('scrolls', (1060, 422, 1267, 629), (36, 36)),
    'line': ('separaters', (116, 561, 1035, 576), (480, 8)),
}
GLOWS = {
    'spark': ('Sparks', (499, 101, 652, 386), (48, 90)),
    'row': ('Sparks', (128, 524, 1018, 773), (480, 100)),
}
ATLAS = (1024, 256)


def keyed(path):
    """Лист без фона: край без розового, прозрачность по его доле."""
    a = np.asarray(Image.open(path).convert('RGB')).astype(np.float32)
    pink = np.minimum(a[..., 0], a[..., 2]) - a[..., 1]
    alpha = np.clip((150 - pink) / 110, 0, 1)
    solid = ndimage.binary_erosion(alpha > 0.98, iterations=1)
    edge = ~ndimage.binary_erosion(solid, iterations=4)
    spill = np.where(edge, np.maximum(pink, 0), 0)
    a[..., 0] -= spill
    a[..., 2] -= spill
    alpha = np.where(solid, 1, alpha * ndimage.uniform_filter(
        solid.astype(np.float32), 3))
    return Image.fromarray(np.dstack([np.clip(a, 0, 255), alpha * 255])
                           .astype(np.uint8), 'RGBA')


def glow(path):
    """Свечение на чёрном: яркость уходит в прозрачность (режим ADD)."""
    a = np.asarray(Image.open(path).convert('RGB')).astype(np.float32)
    top = np.clip(a.max(axis=2) - 6, 0, 249) / 249
    rgb = a / np.maximum(a.max(axis=2, keepdims=True), 1) * 255
    return Image.fromarray(np.dstack([rgb, top * 255]).astype(np.uint8), 'RGBA')


def fit(img, box, size):
    return img.crop(box).convert('RGBa').resize(size, Image.LANCZOS) \
        .convert('RGBA')


def hollow(img):
    """Рамка полосы с прозрачным просветом: заливка лежит под рамкой."""
    a = np.asarray(img).copy()
    ys, xs = np.mgrid[0:a.shape[0], 0:a.shape[1]]
    notch = 21 + 14 * np.clip(1 - np.abs(ys - 25) / 15, 0, 1)
    inside = (ys >= 10) & (ys <= 41) & (xs >= notch) \
        & (xs <= a.shape[1] - 1 - notch)
    a[..., 3] = np.where(inside, 0, a[..., 3])
    return Image.fromarray(a, 'RGBA')


def grey(img, flat):
    """Серая деталь на полную яркость: цвет ремесла задаёт аддон."""
    a = np.asarray(img).astype(np.float32)
    tone = a[..., :3].max(axis=2)
    if tone[a[..., 3] > 0].max() < 1:
        return img
    top = np.percentile(tone[a[..., 3] > 200], 90) if (a[..., 3] > 200).any() \
        else tone.max()
    if flat:
        column = tone.mean(axis=0, keepdims=True)
        tone = tone * column.mean() / ndimage.uniform_filter1d(column, 61, axis=1)
    a[..., :3] = np.clip(tone / top * 255, 0, 255)[..., None]
    return Image.fromarray(a.astype(np.uint8), 'RGBA')


def save(img, name):
    write_blp(img, os.path.join(OUT, 'bench-%s.blp' % name))
    print('bench-%s %dx%d' % (name, *img.size))


def shade(img):
    """Мягкое затемнение к краям."""
    a = np.asarray(img).astype(np.float32)
    ys, xs = np.mgrid[0:a.shape[0], 0:a.shape[1]]
    edge = np.minimum(np.minimum(xs, a.shape[1] - 1 - xs),
                      np.minimum(ys, a.shape[0] - 1 - ys))
    a[..., :3] *= (0.5 + 0.65 * np.clip(edge / 90, 0, 1) ** 0.6)[..., None]
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), 'RGBA')


def arch(tint):
    src = Image.open(os.path.join(OUT, 'ui-arch.blp')).convert('RGBA')
    a = np.asarray(src).astype(np.float32)
    grey = a[..., :3] @ np.array([0.3, 0.59, 0.11], np.float32)
    a[..., :3] = np.clip(grey[..., None] * np.array(tint) * 1.05, 0, 255)
    return Image.fromarray(a.astype(np.uint8), 'RGBA')


def main(folder):
    sheets = os.path.join(folder, 'generated')

    def sheet(name):
        return os.path.join(sheets, name + '.jpeg')

    for name, (frame, panel, box, tint) in STATIONS.items():
        page = Image.new('RGBA', (1024, 1024))
        page.paste(fit(keyed(sheet(frame)), FRAME_BOX, (FRAME_W, FRAME_H)),
                   (2, 2))
        save(page, 'frame-' + name)
        x, y, w, h = box
        img = Image.open(sheet(panel)).convert('RGBA')
        img = fit(img, (x, y, x + w, y + h), (512, 512))
        save(shade(img) if name in SHADED else img, 'panel-' + name)
        save(arch(tint), 'arch-' + name)
    save(fit(keyed(sheet('parchment_sheet')), (42, 44, 854, 1076), (512, 512)),
         'paper')

    pieces = {}
    for name, (src, box, size) in PARTS.items():
        pieces[name] = fit(keyed(sheet(src)), box, size)
    for name, (src, box, size) in GLOWS.items():
        pieces[name] = fit(glow(sheet(src)), box, size)
    pieces['bar'] = hollow(pieces['bar'])
    for name in ('bar-fill', 'spark', 'line'):
        pieces[name] = grey(pieces[name], name == 'bar-fill')

    page = Image.new('RGBA', ATLAS)
    x = y = shelf = 0
    coords = []
    for name, img in sorted(pieces.items(), key=lambda p: (-p[1].height, p[0])):
        if x + img.width + 4 > ATLAS[0]:
            x, y, shelf = 0, y + shelf, 0
        assert y + img.height + 4 <= ATLAS[1], name
        page.paste(img, (x + 2, y + 2))
        coords.append((name, x + 2, y + 2, *img.size))
        x += img.width + 4
        shelf = max(shelf, img.height + 4)
    save(page, 'kit')
    page.save(os.path.join(sys.argv[2], 'kit.png')) if len(sys.argv) > 2 else None

    with open(os.path.join(ADDON, 'BenchAtlas.lua'), 'w', encoding='utf-8',
              newline='\n') as out:
        out.write('-- Собирает .claude/advanced-professions/bench_kit.py.\n')
        out.write('AdvProfBenchAtlas = {\n')
        for row in sorted(coords):
            out.write('    ["%s"] = { %d, %d, %d, %d },\n' % row)
        out.write('}\n')


if __name__ == '__main__':
    main(sys.argv[1])
