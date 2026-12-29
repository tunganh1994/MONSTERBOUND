"""Layout of the CHAR-002 front sheet v01."""
NAME = 'vance'
PAPER = (900, 560, 1400, 640)  # an empty place on the sheet
X = 300  # middle of the figure on the drawing board, in pixels

# part: box on the sheet, position of centre x and top y, scale x and y, then options
# rot: degrees, piv: turning point, sway: share of the wind, tint: brightness, slot: only one of a slot shows
def part(box, x, top, sx, sy=None, **o): return dict(box=box, x=X+x, top=top, sx=sx, sy=sy or sx, **o)
BODY, HEAD = dict(follow='body'), dict(follow='head')
EYES, BROWS, MOUTH = (dict(HEAD, slot=s, thin=True) for s in ('eyes', 'brows', 'mouth'))
RIGHT = dict(BODY, slot='hand_r', piv=(X-98, 484)); LEFT = dict(BODY, piv=(X+98, 484))
PARTS = {  # back to front; l and r are the professor's own sides
    'cape_back': part((1076, 105, 1265, 296), 0, 372, 1.95, 1.64, piv=(X, 372), sway=.4, tint=.74, **BODY),
    'hair_back': part((396, 122, 552, 314), 0, 222, 1.42, piv=(X, 280), sway=.6, **HEAD),
    'hair_side_r': part((817, 125, 912, 288), -108, 236, 1.24, piv=(X-80, 250), sway=1, **HEAD),
    'hair_side_l': part((724, 125, 815, 288), 108, 236, 1.24, piv=(X+80, 250), sway=1, **HEAD),
    'leg_r': part((580, 530, 674, 673), -48, 540, 1.24),
    'leg_l': part((434, 530, 530, 673), 48, 540, 1.24),
    'torso': part((538, 326, 718, 494), 0, 372, 1.26, **BODY),
    'coat_r': part((874, 336, 982, 494), -88, 440, 1.24, flip=True, rot=6, piv=(X-70, 440), sway=.5, **BODY),
    'coat_l': part((724, 336, 822, 494), 88, 440, 1.24, flip=True, rot=-6, piv=(X+70, 440), sway=.5, **BODY),
    'hand_r_relaxed': part((130, 800, 228, 914), -106, 478, .92, rot=8, shown=True, **RIGHT),
    'hand_r_open': part((238, 806, 354, 914), -110, 470, .92, rot=16, **RIGHT),
    'hand_r_point': part((358, 800, 466, 914), -108, 472, .92, rot=8, **RIGHT),
    'hand_l': part((20, 800, 122, 914), 106, 478, .92, rot=-8, **LEFT),
    'cape_shoulder_r': part((1384, 118, 1524, 286), -94, 370, 1, rot=4, piv=(X-50, 370), sway=.3, **BODY),
    'cape_shoulder_l': part((1262, 118, 1384, 288), 92, 372, 1, rot=-2, piv=(X+50, 370), sway=.3, **BODY),
    'lantern': part((734, 542, 815, 674), -58, 494, .72, piv=(X-58, 498), swing=1, **BODY),
    'collar': part((420, 364, 537, 460), 0, 372, 1.12, **BODY),
    'head': part((915, 122, 1080, 281), 0, 184, 1.36, **HEAD),
    'mouth_smile': part((900, 936, 968, 964), 0, 336, .95, shown=True, **MOUTH),
    'mouth_closed': part((1030, 940, 1080, 956), 0, 340, .95, **MOUTH),
    'mouth_open_small': part((1160, 932, 1202, 964), 0, 333, .95, **MOUTH),
    'mouth_open_wide': part((1286, 922, 1352, 962), 0, 329, .95, **MOUTH),
    'mouth_round': part((1438, 928, 1472, 960), 0, 332, .95, **MOUTH),
    'eyes_open': part((890, 772, 1025, 814), 0, 281, 1.12, shown=True, **EYES),
    'eyes_half': part((1060, 770, 1185, 814), 0, 277, 1.12, **EYES),
    'eyes_closed': part((1222, 770, 1350, 812), 0, 283, 1.12, **EYES),
    'brows_neutral': part((900, 860, 1022, 886), 0, 256, 1.1, shown=True, **BROWS),
    'brows_raised': part((1062, 856, 1190, 882), 0, 253, 1.1, **BROWS),
    'glasses': part((1386, 780, 1528, 842), 0, 273, 1.04, thin=True, clear=True, **HEAD),
    'hair_front': part((546, 125, 727, 285), 0, 152, 1.58, 1.36, **HEAD),
}
