# -*- coding: utf-8 -*-
"""Чертежи кожаных и тканевых изделий для листа верстака.

    python item_kit.py <папка items>

Папка items: leather/*.jpeg и tailor/*.jpeg на фоне #FF00FF, tools.png без фона.
Результат - item-<код типа>.blp в textures аддона; уголки листа берутся из
item-chest.blp.
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy import ndimage

from tga2blp import write_blp

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'modules', 'mod-advanced-professions',
                   'ClientAddon', 'AdvProfUI', 'textures')
SIZE = (1024, 512)
# Место рисунка на листе: ниже стоят ячейки материалов.
SPOT = (90, 50, 934, 356)
CORNERS = ((90, 46, 160, 112), (864, 46, 934, 112),
           (90, 396, 160, 462), (864, 396, 934, 462))
SLOTS = {'chest': 'Chest', 'waist': 'belt', 'legs': 'pants', 'feet': 'boots',
         'wrists': 'bracers', 'hands': 'Gloves', 'head': 'Helm',
         'shoulders': 'Shoulder', 'back': 'Cloak'}
FOLDERS = {'leather': 'leather', 'cloth': 'tailor'}
RENAMED = {('tailor', 'belt'): 'Gemini_Generated_Image_dbebbd88046065fe',
           ('leather', 'Cloak'): 'cloack'}


def cut(path):
    """Рисунок без фона: доля розового уходит в прозрачность, цвет очищается."""
    a = np.asarray(Image.open(path).convert('RGB')).astype(np.float32)
    pink = np.minimum(a[..., 0], a[..., 2]) - a[..., 1]
    alpha = np.clip(1 - (pink - 12) / 225, 0, 1)
    alpha[alpha < 0.06] = 0
    back = np.array([255, 0, 255], np.float32)
    rgb = (a - (1 - alpha[..., None]) * back) / np.maximum(alpha, 0.05)[..., None]
    grey = rgb @ np.array([0.3, 0.59, 0.11], np.float32)
    sepia = np.clip(grey[..., None] * np.array([1.13, 0.98, 0.80]), 0, 255)
    solid = ndimage.binary_erosion(alpha > 0.97, iterations=2)[..., None]
    rgb = np.where(solid, rgb, sepia)
    rows, cols = np.nonzero(alpha > 0.3)
    img = Image.fromarray(np.dstack([np.clip(rgb, 0, 255), alpha * 255])
                          .astype(np.uint8), 'RGBA')
    return img.crop((cols.min(), rows.min(), cols.max() + 1, rows.max() + 1))


def scaled(img, k):
    return img.convert('RGBa').resize(
        (round(img.width * k), round(img.height * k)), Image.LANCZOS).convert('RGBA')


def goods(path):
    """Набор мастера без уголков листа: они занимают углы рисунка."""
    a = np.array(Image.open(path).convert('RGBA'))
    h, w = a.shape[:2]
    for rows in (slice(0, 110), slice(h - 110, h)):
        for cols in (slice(0, 110), slice(w - 110, w)):
            a[rows, cols, 3] = 0
    rows, cols = np.nonzero(a[..., 3] > 60)
    return Image.fromarray(a).crop((cols.min(), rows.min(),
                                    cols.max() + 1, rows.max() + 1))


def sheet(corners):
    page = Image.new('RGBA', SIZE)
    for box in CORNERS:
        page.paste(corners.crop(box), box[:2])
    return page


def main(folder):
    corners = Image.open(os.path.join(OUT, 'item-chest.blp')).convert('RGBA')
    x0, y0, x1, y1 = SPOT
    for code, name in FOLDERS.items():
        for slot, src in SLOTS.items():
            path = os.path.join(folder, name, RENAMED.get((name, src), src) + '.jpeg')
            if not os.path.exists(path):
                print('нет рисунка: %s_%s' % (code, slot))
                continue
            img = cut(path)
            img = scaled(img, min((x1 - x0) / img.width, (y1 - y0) / img.height))
            page = sheet(corners)
            page.alpha_composite(img, ((x0 + x1 - img.width) // 2,
                                       (y0 + y1 - img.height) // 2))
            write_blp(page, os.path.join(OUT, 'item-%s_%s.blp' % (code, slot)))
        img = goods(os.path.join(folder, name, 'tools.png'))
        img = scaled(img, (y1 - y0) / img.height)
        page = sheet(corners)
        page.alpha_composite(img, ((SIZE[0] - img.width) // 2, y0))
        write_blp(page, os.path.join(OUT, 'item-%s_goods.blp' % code))


if __name__ == '__main__':
    main(sys.argv[1])
