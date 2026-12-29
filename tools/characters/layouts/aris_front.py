"""Layout of the CHAR-001 front sheet v01."""
NAME = 'aris'
PAPER = (1300, 340, 1500, 375)  # an empty place on the sheet
X = 225  # middle of the figure on the drawing board, in pixels

# part: box on the sheet, position of centre x and top y, scale x and y, then options
# rot: degrees, piv: turning point, sway: share of the wind, tint: brightness, slot: only one of a slot shows
def part(box, x, top, sx, sy=None, **o): return dict(box=box, x=X+x, top=top, sx=sx, sy=sy or sx, **o)
BODY, HEAD = dict(follow='body'), dict(follow='head')
EYES, BROWS, MOUTH = (dict(HEAD, slot=s, thin=True) for s in ('eyes', 'brows', 'mouth'))
PARTS = {  # back to front; l and r are Aris's own sides
    'scarf_tail_a': part((1206, 176, 1364, 312), -114, 345, .9, piv=(X-50, 385), sway=2.5, **BODY),
    'scarf_tail_b': part((1376, 192, 1508, 310), -115, 408, .95, piv=(X-55, 420), sway=3, **BODY),
    'hair_back': part((434, 128, 644, 322), -8, 148, 1.34, 1.14, piv=(X, 280), sway=.4, **HEAD),
    'thigh_r': part((876, 594, 976, 756), -38, 535, 1.12, 1, follow='leg_r'),
    'thigh_l': part((454, 596, 552, 756), 42, 535, 1.12, 1, follow='leg_l'),
    'boot_r': part((1148, 618, 1268, 758), -62, 669, .95, flip=True, follow='leg_r'),
    'boot_l': part((698, 618, 824, 758), 78, 669, .95, follow='leg_l'),
    'forearm_r': part((1312, 388, 1440, 546), -95, 432, 1, flip=True, piv=(X-72, 440), follow='arm_r'),
    'forearm_l': part((904, 386, 1034, 546), 95, 432, 1, piv=(X+72, 440), follow='arm_l'),
    'torso': part((458, 362, 680, 541), 3, 390, 1, **BODY),
    'satchel': part((1320, 554, 1496, 760), -43, 452, .75, rot=-10, holes=True, piv=(X-20, 480), swing=.5, **BODY),
    'scarf_ring': part((1042, 204, 1188, 294), 2, 366, .98, .84, **BODY),
    'head': part((860, 140, 1034, 306), 0, 191, 1.22, **HEAD),
    'mouth_smile': part((980, 896, 1076, 932), 4, 352, .53, shown=True, **MOUTH),
    'mouth_open_small': part((1172, 890, 1244, 942), 4, 347, .5, **MOUTH),
    'mouth_open_wide': part((1346, 886, 1460, 952), 4, 345, .42, **MOUTH),
    'eyes_open': part((44, 880, 236, 958), 1, 284, .71, shown=True, **EYES),
    'eyes_half': part((268, 880, 450, 958), 1, 284, .71, **EYES),
    'eyes_closed': part((486, 880, 662, 946), 1, 284, .71, **EYES),
    'brows_neutral': part((718, 890, 904, 926), 0, 266, .62, shown=True, **BROWS),
    'hair_front': part((644, 130, 858, 314), -10, 128, 1.17, sway=.3, piv=(X, 160), **HEAD),
}
