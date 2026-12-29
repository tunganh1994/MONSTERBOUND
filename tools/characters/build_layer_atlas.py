"""Cut a character's layer sheet into one atlas and a rig file for LayeredFigure.
Needs numpy, scipy and opencv-python-headless. The layout file says where each part is
on the sheet and where it goes on the figure; see layouts/.
usage: build_layer_atlas.py LAYOUT SHEET OUT_DIR"""
import json, os, runpy, sys
import cv2
import numpy as np
from scipy import ndimage

LAYOUT, SHEET, OUT = sys.argv[1:4]
layout = runpy.run_path(LAYOUT)
NAME, X, PARTS = layout['NAME'], layout['X'], layout['PARTS']
PAD = 8                     # keeps neighbours apart in the smaller mipmaps
INK = layout.get('INK', 16) # how far from paper a pixel must be to belong to a drawing
FACE = 14                   # the same for the thin face lines


def cut(p, sheet, paper):
    """The figure inside the box, with a real alpha channel."""
    x0, y0, x1, y1 = p['box']
    rgb = sheet[y0:y1, x0:x1]
    if p.get('own_paper'): paper = np.median(np.r_[rgb[0], rgb[-1]], 0)
    diff = np.abs(rgb-paper).max(2)
    thin = p.get('thin')
    label, _ = ndimage.label(diff < (FACE if thin else INK))
    outside = set(np.unique(np.r_[label[0], label[-1], label[:, 0], label[:, -1]]))-{0}
    mask = ~np.isin(label, list(outside))
    label, n = ndimage.label(mask)
    size = ndimage.sum(mask, label, range(1, n+1))
    mask = np.isin(label, 1+np.where(size > 6)[0]) if thin else label == 1+np.argmax(size)
    ys, xs = np.where(mask)
    if not thin and not p.get('open') and (xs.min() == 0 or ys.min() == 0 or xs.max() == x1-x0-1 or ys.max() == y1-y0-1):
        raise SystemExit(f'cut off by its box: {p["box"]}')
    if p.get('holes'):  # paper seen through a loop
        inner, n = ndimage.label(mask & (diff < INK))
        size = ndimage.sum(mask, inner, range(1, n+1))
        mask &= ~np.isin(inner, 1+np.where(size > 40)[0])
    alpha, out = mask.astype(float), rgb.copy()
    # the outermost pixels are ink mixed with paper: separate the two
    rim = mask & ~ndimage.binary_erosion(mask, iterations=2)
    alpha[rim] = np.clip(diff[rim]/190, 0, 1)
    fix = rim & (alpha > .05) & (not thin)
    out[fix] = np.clip((rgb[fix]-paper*(1-alpha[fix][:, None]))/alpha[fix][:, None], 0, 255)
    if p.get('clear'):  # paper seen through the lenses
        alpha *= 1-np.clip((out.min(2)/255-.55)/.15, 0, 1)
    # invisible pixels take the colour of their neighbour, or filtering would show a pale seam
    near = ndimage.distance_transform_edt(alpha < .05, return_distances=False, return_indices=True)
    out = out[near[0], near[1]]
    box = np.s_[ys.min():ys.max()+1, xs.min():xs.max()+1]
    return np.dstack([out, alpha*255])[box]


def main():
    sheet = cv2.imread(SHEET).astype(float)
    paper = np.median(sheet[np.s_[layout['PAPER'][1]:layout['PAPER'][3], layout['PAPER'][0]:layout['PAPER'][2]]].reshape(-1, 3), 0)
    images = {k: cut(p, sheet, paper) for k, p in PARTS.items()}
    width, x, y, row, where = 1024, PAD, PAD, 0, {}
    for k in sorted(images, key=lambda k: -images[k].shape[0]):
        h, w = images[k].shape[:2]
        if x+w+PAD > width: x, y, row = PAD, y+row+PAD, 0
        where[k] = (x, y, w, h); x += w+PAD; row = max(row, h)
    height = -(-(y+row+PAD)//4)*4
    atlas = np.zeros((height, width, 4))
    for k, (x, y, w, h) in where.items():
        # spread the border colour into the padding, still invisible
        grown = cv2.copyMakeBorder(images[k], PAD//2, PAD//2, PAD//2, PAD//2, cv2.BORDER_REPLICATE)
        grown[:PAD//2, :, 3] = grown[-(PAD//2):, :, 3] = 0; grown[:, :PAD//2, 3] = grown[:, -(PAD//2):, 3] = 0
        atlas[y-PAD//2:y+h+PAD//2, x-PAD//2:x+w+PAD//2] = grown
    parts = []
    for k, p in PARTS.items():
        x, y, w, h = where[k]
        centre = [p['x'], p['top']+h*p['sy']/2]
        parts.append(dict(name=k, region=[x, y, w, h], centre=[round(v, 2) for v in centre], scale=[p['sx'], p['sy']],
                          rotation=p.get('rot', 0), pivot=list(p.get('piv', centre)), flip=p.get('flip', False),
                          follow=p.get('follow', ''), sway=p.get('sway', 0), swing=p.get('swing', 0), tint=p.get('tint', 1),
                          slot=p.get('slot', ''), shown=p.get('shown', 'slot' not in p)))
        parts[-1]['pivot'] = [round(v, 2) for v in parts[-1]['pivot']]
    top = min(p['centre'][1]-p['region'][3]*p['scale'][1]/2 for p in parts)
    base = max(p['centre'][1]+p['region'][3]*p['scale'][1]/2 for p in parts if p['name'].startswith(('leg', 'boot')))
    rig = dict(schema_version=1, atlas=f'{NAME}_layers.png', origin_x=X, baseline_y=round(base, 2), figure_px=round(base-top, 2), parts=parts)
    os.makedirs(OUT, exist_ok=True)
    cv2.imwrite(f'{OUT}/{NAME}_layers.png', np.clip(atlas+.5, 0, 255).astype('uint8'))
    with open(f'{OUT}/{NAME}_rig.json', 'w', newline='\n') as f:
        f.write('{\n' + ',\n'.join(f' {json.dumps(k)}: {json.dumps(v)}' for k, v in rig.items() if k != 'parts')
                + ',\n "parts": [\n' + ',\n'.join('  '+json.dumps(p) for p in parts) + '\n ]\n}\n')
    print('atlas', atlas.shape[1], 'x', atlas.shape[0], 'figure', rig['figure_px'])


main()
