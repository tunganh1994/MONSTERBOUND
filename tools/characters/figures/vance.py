"""CHAR-002, front sheet v01. All positions are pixels on the sheet: x to the right, y down."""
import numpy as np
NAME = 'vance'
PAPER = (900, 560, 1400, 640)   # an empty place
MASTER = (10, 125, 377, 700)    # box around the assembled figure
X = 205                         # middle of the feet
SKIN = (254, 230, 204)
RIM = [((96, 48, 20), 3.6), ((196, 124, 32), 1.8)]  # colours and widths of the glasses, from the figure


def oval(x, y, rx, ry): a = np.linspace(0, 2*np.pi, 40); return [(x+rx*np.cos(t), y+ry*np.sin(t)) for t in a]


# cover: what is painted over with skin; area: what the overlay replaces; parts: box, centre x, top y, scale
SLOTS = {
    'eyes': dict(area=(130, 238, 272, 292), cover=[oval(167.5, 262, 23, 22), oval(238.5, 261, 20.5, 21),
                 [(139, 249), (150, 242), (170, 242), (186, 247), (188, 262), (150, 262), (150, 268), (144, 262)],
                 [(217, 262), (222, 246), (240, 240), (256, 242), (266, 248), (260, 254), (257, 266), (250, 262)]],
                 rims=[(167.5, 262.5, 25, 24.5, 175, 345), (238.5, 261.5, 23, 23, 190, 365)],
                 parts=dict(eyes_half=((1060, 780, 1185, 814), 201, 247, .95), eyes_closed=((1222, 784, 1350, 812), 201, 257, .95))),
    'mouth': dict(area=(176, 288, 231, 312), cover=[[(180, 292), (227, 292), (227, 306), (180, 306)]],
                  parts=dict(mouth_closed=((1030, 940, 1080, 956), 203, 294, .75), mouth_open_small=((1160, 932, 1202, 964), 203, 288, .68),
                             mouth_open_wide=((1286, 922, 1352, 962), 203, 286, .6), mouth_round=((1438, 928, 1472, 960), 203, 288, .65))),
}
# what moves, and how soft its border is
MOVE = dict(
    head=[[(60, 100), (340, 100), (345, 250), (290, 310), (205, 332), (120, 310), (60, 260)]],
    cloth=[[(0, 330), (50, 280), (90, 340), (60, 440), (0, 420)], [(330, 280), (384, 300), (384, 400), (345, 390)],
           [(0, 560), (75, 540), (90, 670), (0, 670)], [(384, 560), (320, 540), (310, 670), (384, 670)]],
    prop=[[(125, 465), (168, 465), (172, 570), (112, 570)]],
    hand=[[(222, 330), (345, 330), (350, 490), (260, 490), (222, 440)]])
SOFT = dict(head=14, cloth=16, prop=7, hand=14)
PROP_PIVOT = (149, 466)
