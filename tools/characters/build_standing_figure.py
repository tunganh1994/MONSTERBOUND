"""Prepare a person who stands and talks (StandingFigure) from one sheet: the assembled drawing
stays whole, only the eyelids and the mouth are laid over it. Needs numpy, scipy and
opencv-python-headless. The figure file says what lies where on the sheet; see figures/.
usage: build_standing_figure.py FIGURE SHEET OUT_DIR"""
import json, os, runpy, sys
import cv2
import numpy as np
from scipy import ndimage

F = runpy.run_path(sys.argv[1]); SHEET, OUT = sys.argv[2:4]
PAD = 8                     # keeps neighbours apart in the smaller mipmaps
CELL = 20                   # size of one cell of the bending grid, in pixels
CHANNELS = ('head', 'cloth', 'prop', 'hand')


def cutout(rgb, paper, ink, whole=False):
    """Alpha of the drawing in front of the paper; whole keeps only the largest piece."""
    diff = np.abs(rgb-paper).max(2)
    label, _ = ndimage.label(diff < ink)
    edge = set(np.unique(np.r_[label[0], label[-1], label[:, 0], label[:, -1]]))-{0}
    mask = ~np.isin(label, list(edge))
    label, n = ndimage.label(mask)
    size = ndimage.sum(mask, label, range(1, n+1))
    mask = label == 1+np.argmax(size) if whole else np.isin(label, 1+np.where(size > 6)[0])
    alpha, out = mask.astype(float), rgb.copy()
    rim = mask & ~ndimage.binary_erosion(mask, iterations=2)     # ink mixed with paper: separate the two
    alpha[rim] = np.clip(diff[rim]/190, 0, 1)
    if whole:
        fix = rim & (alpha > .05)
        out[fix] = np.clip((rgb[fix]-paper*(1-alpha[fix][:, None]))/alpha[fix][:, None], 0, 255)
        near = ndimage.distance_transform_edt(alpha < .05, return_distances=False, return_indices=True)
        out = out[near[0], near[1]]                              # no pale seam when the picture is filtered
    return out, alpha


def lay(canvas, piece, alpha, centre_x, top, scale):
    h, w = alpha.shape
    m = np.array([[scale, 0, centre_x-w*scale/2], [0, scale, top]])
    size = canvas.shape[1::-1]
    a = cv2.warpAffine(alpha, m, size, flags=cv2.INTER_LINEAR)[..., None]
    p = cv2.warpAffine(piece*alpha[..., None], m, size, flags=cv2.INTER_LINEAR)
    canvas[:] = canvas*(1-a)+p


def shape_mask(size, shapes, soft):
    mask = np.zeros(size, np.uint8)
    for s in shapes: cv2.fillPoly(mask, [np.array(s, np.int32)], 255, cv2.LINE_AA)
    return cv2.GaussianBlur(mask.astype(float)/255, (0, 0), soft)


def main():
    sheet = cv2.imread(SHEET).astype(float); size = sheet.shape[:2]
    x0, y0, x1, y1 = F['PAPER']; paper = np.median(sheet[y0:y1, x0:x1].reshape(-1, 3), 0)
    part = lambda box, ink=14: cutout(sheet[box[1]:box[3], box[0]:box[2]], paper, ink)
    x0, y0, x1, y1 = F['MASTER']
    # paper all around, so that the border of the figure never touches the edge
    rgb = np.dstack([np.pad(c, 4, constant_values=v) for c, v in zip(sheet[y0:y1, x0:x1].transpose(2, 0, 1), paper)]); x0 -= 4; y0 -= 4
    rgb, alpha = cutout(rgb, paper, 16, True)
    ys, xs = np.where(alpha > .5)
    box = [xs.min()+x0-2, ys.min()+y0-2, xs.max()+x0+3, ys.max()+y0+3]
    pieces = [dict(name='body', slot='', at=box, image=np.dstack([rgb, alpha*255])[box[1]-y0:box[3]-y0, box[0]-x0:box[2]-x0])]
    skin = np.array(F['SKIN'][::-1], float)
    for slot, s in F['SLOTS'].items():
        cover = shape_mask(size, s['cover'], .8)
        for name, (src, cx, top, scale) in s['parts'].items():
            face = sheet.copy(); m = cover[..., None]; face = face*(1-m)+skin*m
            lay(face, *part(src), cx, top, scale)
            for x, y, rx, ry, start, end in s.get('rims', []):   # glasses: draw the arc that the eyelid hid
                for colour, thick in F['RIM']:
                    line = np.zeros((size[0]*4, size[1]*4), np.uint8)
                    cv2.ellipse(line, (round(x*4), round(y*4)), (round(rx*4), round(ry*4)), 0, start, end, 255, round(thick*4), cv2.LINE_AA)
                    a = cv2.resize(line, size[::-1], interpolation=cv2.INTER_AREA)[..., None]/255
                    face = face*(1-a)+np.array(colour[::-1], float)*a
            l, t, r, b = s['area']
            soft = np.zeros((b-t, r-l)); soft[3:-3, 3:-3] = 1; soft = cv2.GaussianBlur(soft, (0, 0), 1)
            pieces.append(dict(name=name, slot=slot, at=s['area'], image=np.dstack([face[t:b, l:r], soft*255])))
    # atlas: the figure on the left, the overlays in a column beside it
    body = pieces[0]['image']; width = PAD*3+body.shape[1]+max(p['image'].shape[1] for p in pieces[1:])
    width = -(-width//4)*4; height = -(-(body.shape[0]+2*PAD)//4)*4
    atlas = np.zeros((height, width, 4)); y = PAD
    for i, p in enumerate(pieces):
        h, w = p['image'].shape[:2]; x = PAD if i == 0 else 2*PAD+body.shape[1]
        if i > 0: place = y; y += h+PAD
        else: place = PAD
        assert place+h <= height, 'the overlays do not fit beside the figure'
        grown = cv2.copyMakeBorder(p['image'], 4, 4, 4, 4, cv2.BORDER_REPLICATE); grown[:4, :, 3] = grown[-4:, :, 3] = grown[:, :4, 3] = grown[:, -4:, 3] = 0
        atlas[place-4:place+h+4, x-4:x+w+4] = grown; p['region'] = [x, place, w, h]
    weights = [shape_mask(size, F['MOVE'][c], F['SOFT'][c]) for c in CHANNELS]
    parts = []
    for p in pieces:
        l, t, r, b = [int(v) for v in p['at']]; nx, ny = max(1, round((r-l)/CELL)), max(1, round((b-t)/CELL))
        gx = np.clip(np.linspace(l, r, nx+1).round().astype(int), 0, size[1]-1); gy = np.clip(np.linspace(t, b, ny+1).round().astype(int), 0, size[0]-1)
        w = [[int(round(255*c[j, i])) for c in weights] for j in gy for i in gx]
        parts.append(dict(name=p['name'], slot=p['slot'], region=[int(v) for v in p['region']], at=[l, t, r-l, b-t], grid=[nx, ny], weights=sum(w, [])))
    rig = dict(schema_version=2, atlas=F['NAME']+'_figure.png', origin_x=F['X'], baseline_y=int(box[3])-3,
               figure_px=int(box[3]-box[1])-5, prop_pivot=F['PROP_PIVOT'], parts=parts)
    os.makedirs(OUT, exist_ok=True)
    cv2.imwrite(f'{OUT}/{F["NAME"]}_figure.png', np.clip(atlas+.5, 0, 255).astype('uint8'))
    with open(f'{OUT}/{F["NAME"]}_rig.json', 'w', newline='\n') as f:
        f.write('{\n'+',\n'.join(f' {json.dumps(k)}: {json.dumps(v)}' for k, v in rig.items() if k != 'parts')
                +',\n "parts": [\n'+',\n'.join('  '+json.dumps(p) for p in parts)+'\n ]\n}\n')
    print('atlas', atlas.shape[1], 'x', atlas.shape[0], 'figure', rig['figure_px'])


main()
