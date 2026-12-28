# -*- coding: utf-8 -*-
"""Текстуры окна Bench.lua (выделка, плавка, прядение, распыление, варка).

    python bench_kit.py <папка bench>

Папка bench: generated/*.jpeg (фон #FF00FF, свечение - на чёрном) и
generated/alchemy - картинки лаборатории. Результат - bench-*.blp в textures
аддона и BenchAtlas.lua с координатами мелких деталей.

    python bench_kit.py <папка bench> laboratory

собирает только лабораторию.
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
# Лаборатория: табличка рамы с гнёздами ниже проёма трафарета до PLATE; SOCKET -
# первое гнездо с полем под свечение, HOLE - его просвет внутри этой области.
LAB_PLATE = 197
LAB_SPLIT = 597
LAB_PANEL = (619, 83, 1156, 751)
LAB_TINT = (1.32, 0.86, 0.60)
LAB_SOCKET = (127, 92, 223, 188)
LAB_HOLE = (24, 24, 72, 73)
# Стол в точках атласа шапки: ширина, низ ниже края рамы, запас над аркой.
LAB_TABLE = (409, 9, 80)
# Пятна света на стене: центр в точках атласа, полуоси, цвет.
LAB_GLOWS = [((195, 160), (95, 85), (70, 210, 80)),
             ((400, 160), (95, 85), (255, 150, 50))]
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


def laboratory(sheets):
    folder = os.path.join(sheets, 'alchemy')

    def sheet(name):
        return os.path.join(folder, name)

    frame = np.asarray(keyed(sheet('Frame_3.jpeg'))).copy()
    stencil = np.asarray(keyed(sheet('Frame.jpeg')))[..., 3]
    ys, xs = np.mgrid[0:frame.shape[0], 0:frame.shape[1]]
    plate = (xs < LAB_SPLIT) & (ys < LAB_PLATE)
    inside = (xs > 70) & (xs < 1178) & (ys > 60) & (ys < 772) & ~plate
    frame[..., 3] = np.where(inside, np.minimum(frame[..., 3], stencil),
                             frame[..., 3])
    page = Image.new('RGBA', (1024, 1024))
    page.paste(fit(Image.fromarray(frame, 'RGBA'), FRAME_BOX,
                   (FRAME_W, FRAME_H)), (2, 2))
    save(page, 'frame-laboratory')
    plain = Image.open(sheet('Frame_3.jpeg')).convert('RGBA')
    save(fit(plain, LAB_PANEL, (512, 512)), 'panel-laboratory')
    save(arch(LAB_TINT), 'arch-laboratory')
    sockets(plain, Image.open(sheet('Frame_3_active.jpeg')).convert('RGBA'))
    table(sheet('bench_model.png'))
    steam()


def sockets(plain, active):
    """Ободок гнезда поверх значка: обычный и выбранный."""
    size = LAB_SOCKET[2] - LAB_SOCKET[0]
    ys, xs = np.mgrid[0:size, 0:size]
    x0, y0, x1, y1 = LAB_HOLE
    depth = np.minimum.reduce([xs - x0, ys - y0, x1 - 1 - xs, y1 - 1 - ys])
    edge = np.clip(np.minimum.reduce([xs, ys, size - 1 - xs, size - 1 - ys])
                   / 12, 0, 1)
    off = np.asarray(plain.crop(LAB_SOCKET)).astype(np.float32)
    on = np.asarray(active.crop(LAB_SOCKET)).astype(np.float32)
    body = depth > -9
    halo = ndimage.gaussian_filter(body.astype(np.float32), 5) * 0.7 * edge
    on[~body, :3] = (255, 176, 64)
    page = Image.new('RGBA', (256, 128))
    for i, (art, rim) in enumerate(((off, depth > -9), (on, np.where(body, 1, halo)))):
        cut = art.copy()
        shadow = np.clip(1 - depth / 7, 0, 1) ** 1.6 * 0.85
        cut[..., 3] = np.where(depth >= 0, shadow, rim) * 255
        cut[depth >= 0, :3] *= 0.4
        img = Image.fromarray(np.clip(cut, 0, 255).astype(np.uint8), 'RGBA')
        page.paste(fit(img, (0, 0, size, size), (128, 128)), (i * 128, 0))
    save(page, 'sockets')


def table(path):
    from skin_kit import HEAD_SIZE, head_floor
    model = Image.open(path).convert('RGBA')
    width, sink, rise = LAB_TABLE
    floor, center, wall = head_floor()
    height = round(model.height * width / model.width)
    img = fit(model, (0, 0, *model.size), (width, height))
    bottom = HEAD_SIZE[1] + rise
    page = Image.new('RGBA', (HEAD_SIZE[0], bottom))
    page.paste(img, (round(center - width / 2),
                     round(floor + rise + sink - height)))
    atlas = Image.new('RGBA', (1024, 512))
    atlas.paste(page, (0, 0))
    write_blp(atlas, os.path.join(OUT, 'station-laboratory.blp'))

    ys, xs = np.mgrid[0:HEAD_SIZE[1], 0:HEAD_SIZE[0]]
    light = np.zeros((HEAD_SIZE[1], HEAD_SIZE[0], 3), np.float32)
    for (cx, cy), (rx, ry), color in LAB_GLOWS:
        spot = np.exp(-((xs - cx) / rx) ** 2 - ((ys - cy) / ry) ** 2)
        light += spot[..., None] * np.array(color, np.float32) * 0.28
    top = np.maximum(light.max(axis=2), 1)
    out = np.dstack([light / top[..., None] * 255, np.clip(top, 0, 255) * wall])
    atlas = Image.new('RGBA', (1024, 512))
    atlas.paste(Image.fromarray(np.clip(out, 0, 255).astype(np.uint8), 'RGBA'),
                (0, 0))
    write_blp(atlas, os.path.join(OUT, 'station-laboratory-glow.blp'))
    print('station-laboratory: пол %.1f, центр %.1f' % (floor, center))


def steam():
    """Четыре клуба пара 128x128; цвет задаёт аддон."""
    rng = np.random.default_rng(418)
    page = Image.new('RGBA', (256, 256), (255, 255, 255, 0))
    ys, xs = np.mgrid[0:128, 0:128] / 63.5 - 1
    for i in range(4):
        noise = sum(ndimage.gaussian_filter(rng.standard_normal((128, 128)), s,
                                            mode='wrap') * s for s in (8, 14, 22))
        noise = (noise - noise.min()) / np.ptp(noise)
        reach = np.sqrt(xs ** 2 + ys ** 2) + (0.5 - noise) * 0.9
        alpha = np.clip(1 - reach, 0, 1) ** 1.2 * np.clip(
            (1 - np.maximum(np.abs(xs), np.abs(ys))) * 6, 0, 1)
        alpha = alpha / alpha.max() * (0.55 + 0.45 * noise) * 230
        puff = np.dstack([np.full((128, 128, 3), 255.0), alpha])
        page.paste(Image.fromarray(puff.astype(np.uint8), 'RGBA'),
                   (i % 2 * 128, i // 2 * 128))
    save(page, 'steam')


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
    laboratory(sheets)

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
    if sys.argv[2:] == ['laboratory']:
        laboratory(os.path.join(sys.argv[1], 'generated'))
    else:
        main(sys.argv[1])
