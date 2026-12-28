"""Cut the approved ARIS view sheets into puppet layers. Placeholder work only (ARIS-2D-001)."""
import cv2, numpy as np
from PIL import Image

TEAL, TEAL_D, NAVY, NAVY_D = (32,146,138), (16,98,108), (54,58,94), (36,38,78)
ORANGE, ORANGE_D, BROWN, BROWN_D, TAN = (255,140,40), (206,94,32), (146,92,48), (104,58,34), (228,182,104)
CREAM, MINT = (244,230,204), (146,212,200)
INK, INK_T, INK_N = (58,20,14), (10,42,44), (18,18,44)
S = 4  # antialiasing factor for painted shapes

def load(path):
    rgb = np.array(Image.open(path).convert('RGB')).astype(np.float32)
    h, w = rgb.shape[:2]
    bg = np.median(np.concatenate([rgb[:30].reshape(-1,3), rgb[-30:].reshape(-1,3)]), 0)
    dist = np.abs(rgb - bg).max(2)
    n, lab, st, _ = cv2.connectedComponentsWithStats((dist < 13).astype(np.uint8), connectivity=4)
    keep = np.zeros(n, bool)
    for i in range(1, n):
        x, y, bw, bh, a = st[i]
        keep[i] = a > 2000 or (a > 60 and y > 540 and y < 900)
    back = keep[lab]
    # antialiased rim: pixels next to the background are a mix of ink and background
    rim = cv2.dilate(back.astype(np.uint8), np.ones((3,3)), iterations=2).astype(bool) & ~back
    a = np.ones((h, w), np.float32); a[back] = 0
    a[rim] = np.clip(dist[rim] / 150.0, 0, 1)
    out = rgb.copy()
    m = rim & (a > 0.05)
    out[m] = np.clip((rgb[m] - bg * (1 - a[m][:, None])) / a[m][:, None], 0, 255)
    out[back] = 0
    return np.dstack([out, a * 255])

def poly_mask(shape, pts):
    m = np.zeros((shape[0]*2, shape[1]*2), np.uint8)
    cv2.fillPoly(m, [np.round(np.array(pts, float)*2).astype(np.int32)], 255, cv2.LINE_AA)
    return cv2.resize(m, (shape[1], shape[0]), interpolation=cv2.INTER_AREA).astype(np.float32)/255

def cut(img, *polys):
    m = np.max([poly_mask(img.shape, p) for p in polys], 0)
    o = img.copy(); o[..., 3] *= m
    return o

def warm_only(img):
    """Drop leftovers of the teal jacket and blue trousers from a scarf or satchel layer."""
    o = img.copy(); r, g, b = o[..., 0], o[..., 1], o[..., 2]
    bad = ((g > r-4) | (b > r-2)) & (o[..., 3] > 0)
    o[..., 3] *= 1 - cv2.dilate(bad.astype(np.uint8), np.ones((3, 3)))
    n, lab, st, _ = cv2.connectedComponentsWithStats((o[..., 3] > 40).astype(np.uint8))
    if n > 1: o[..., 3] *= cv2.dilate((lab == 1+np.argmax(st[1:, 4])).astype(np.uint8), np.ones((3, 3)))
    return o

def erase(img, *polys):
    m = np.max([poly_mask(img.shape, p) for p in polys], 0)
    o = img.copy(); o[..., 3] *= 1 - m
    return o

def curve(pts, n=14):
    """Smooth open curve through the points (Catmull-Rom)."""
    p = np.array([pts[0]] + list(pts) + [pts[-1]], float); out = []
    for i in range(1, len(p)-2):
        for t in np.linspace(0, 1, n, endpoint=False):
            a, b, c, d = p[i-1:i+3]
            out.append(.5*(2*b+(c-a)*t+(2*a-5*b+4*c-d)*t*t+(3*b-a-3*c+d)*t**3))
    out.append(p[-2]); return np.array(out)

def blank(img): return np.zeros_like(img)

def paint(img, pts, color, line=None, width=4, closed=True):
    h, w = img.shape[:2]
    q = np.round(np.array(pts, float)*S*16).astype(np.int32)
    m = np.zeros((h*S, w*S), np.uint8)
    if color is not None:
        cv2.fillPoly(m, [q], 255, cv2.LINE_AA, 4)
        img = over(img, layer(img, m, color))
    if line is not None:
        m = np.zeros((h*S, w*S), np.uint8)
        cv2.polylines(m, [q], closed, 255, int(width*S), cv2.LINE_AA, 4)
        img = over(img, layer(img, m, line))
    return img

def layer(img, m, color):
    a = cv2.resize(m, (img.shape[1], img.shape[0]), interpolation=cv2.INTER_AREA).astype(np.float32)
    o = np.zeros_like(img); o[..., :3] = color; o[..., 3] = a
    return o

def over(dst, src):
    a = src[..., 3:]/255; b = dst[..., 3:]/255
    o = a + b*(1-a)
    c = np.where(o > 0, (src[..., :3]*a + dst[..., :3]*b*(1-a))/np.maximum(o, 1e-6), 0)
    return np.dstack([c, o*255])

def flip(img, axis_x):
    """Mirror around the vertical line x = axis_x."""
    M = np.float32([[-1, 0, 2*axis_x], [0, 1, 0]])
    p = img.copy(); p[..., :3] *= p[..., 3:]/255
    p = cv2.warpAffine(p, M, (img.shape[1], img.shape[0]))
    p[..., :3] = np.where(p[..., 3:] > 0, p[..., :3]*255/np.maximum(p[..., 3:], 1e-3), 0)
    return p

def tint(img, k, hue=(1, 1, 1.06)):
    o = img.copy(); o[..., :3] = np.clip(o[..., :3]*k*np.array(hue), 0, 255); return o

def split_head(img, line, ring, hair=None, jaw=None):
    """Separate the head from the scarf ring, so that they can be resized independently."""
    head = cut(img, [(100, -50), (100, line[0][1])] + line + [(700, line[-1][1]), (700, -50)])
    r, g, b = head[..., 0], head[..., 1], head[..., 2]
    scarf = (r > 140) & (b < 80) & (g > 50) & (g < 175) & (np.arange(head.shape[0])[:, None] > 338)
    head[..., 3] *= 1 - cv2.dilate(scarf.astype(np.uint8), np.ones((2, 2)))
    if hair: head = over(paint(blank(img), hair, (33, 38, 86), INK_N, 4), head)
    if jaw: head = paint(head, curve(jaw), None, INK, 3.5, closed=False)
    return head, cut(img, ring)

# ---------------------------------------------------------------- FRONT
def front(path, path34):
    im = load(path); P = {}
    ring = [(300,-50),(560,-50),(560,300),(502,352),(502,366),(523,396),(522,406),(515,411),(485,431),(450,451),
            (417,459),(380,453),(350,434),(322,414),(309,405),(311,392),(318,380),(331,374),(329,352),(270,330),(200,300),(200,-50)]
    top = lambda q: [(300, 345), (560, 345)] + q
    P['head'], P['ring'] = split_head(im, [(339,343),(357,364),(366,361),(371,360),(387,367),(401,372),(416,375),(431,372),(445,367),(460,362),(474,364),(489,343)],
                                      top([(560,350),(502,352)] + ring[4:-3]))
    im34 = load(path34)
    P['head_idle'], P['ring_idle'] = split_head(im34,
        [(342,338),(353,360),(363,351),(377,367),(383,358),(398,364),(415,370),(445,375),(463,369),(481,359),(505,337),(512,318)],
        top([(503,350),(503,366),(501,386),(518,405),(514,416),(498,434),(471,452),(445,460),(412,453),(384,438),(345,415),(327,409),(311,412),(308,402),(316,390),(333,377),(331,362)]))
    P['tail_a'] = cut(im, [(150,340),(300,340),(332,362),(332,385),(300,412),(262,418),(150,420)])
    P['tail_a'] = over(paint(blank(im), [(290,374),(335,366),(335,400),(290,410)], ORANGE_D), P['tail_a'])
    lower = cut(im, [(150,430),(240,420),(272,412),(300,405),(300,412),(284,428),(268,462),(252,492),(230,560),(150,560)])
    stub = paint(blank(im), curve([(250,428),(285,404),(330,385)]).tolist()+curve([(335,410),(300,445),(255,494),(238,470)]).tolist(), ORANGE_D, INK, 3)
    P['tail_b'] = over(stub, lower)
    # arms: his left arm (image right) is complete, the other one is its mirror image
    arm = cut(im, [(528,412),(560,400),(800,400),(800,800),(560,800),(560,640),(545,600),(527,556),(523,548),(520,520),(518,498),(524,470),(531,440)])
    P['arm_r'] = arm
    P['arm_l'] = flip(arm, 415.5)
    # jacket + shirt + strap
    side_r = [(415,380),(520,405),(531,440),(524,470),(519,498),(521,548),(526,570),(535,600),(560,680),(560,725),(415,725)]
    base = paint(blank(im), [(318,400),(512,400),(536,440),(526,520),(305,520),(296,440)], TEAL)
    right = cut(im, side_r)
    legs_gap = [(352,634),(481,634),(483,722),(352,722)]
    left = cut(im, [(415,380),(310,405),(300,440),(308,470),(313,498),(311,548),(303,575),(285,640),(270,725),(415,725)])
    bagmask = [(255,610),(303,560),(300,628),(322,632),(336,652),(338,725),(255,725)]
    left_fill = cut(flip(right, 415.5), [(255,600),(352,600),(352,725),(255,725)])
    left_fill = erase(left_fill, [(330,560),(352,560),(352,640)])
    left = erase(left, bagmask)
    t = over(over(base, left_fill), over(right, left))
    P['torso'] = erase(t, legs_gap)
    # legs with the trousers and the belt, split in the middle
    lr = cut(im, [(415,634),(481,634),(483,716),(530,712),(560,690),(600,900),(600,985),(572,992),(566,1004),(500,1009),(468,1002),(440,990),(430,800),(415,755)])
    lr = over(paint(blank(im), [(470,640),(536,640),(536,730),(470,730)], NAVY), lr)
    ll = cut(im, [(416,634),(350,634),(350,716),(326,716),(318,782),(289,784),(240,900),(240,985),(258,992),(264,1004),(330,1009),(363,1002),(390,990),(400,800),(416,755)])
    P['leg_r'] = lr
    P['leg_l'] = over(cut(flip(lr, 415.5), [(270,630),(352,630),(352,830),(270,830)]), ll)
    P['foot_r'] = cut(im, [(440,975),(462,990),(480,1003),(518,1008),(555,1002),(570,986),(700,975),(700,1248),(440,1248)])
    P['foot_l'] = cut(im, [(390,975),(369,990),(351,1003),(313,1008),(276,1002),(261,986),(130,975),(130,1248),(390,1248)])
    bag = cut(im, [(254,634),(270,630),(292,632),(315,637),(323,646),(336,660),(331,695),(323,740),(313,772),(306,780),(294,785),(265,778),(222,756),(215,742),(219,715),(224,697),(236,655)])
    strap = paint(blank(im), [(266,632),(330,500),(345,515),(290,634)], BROWN_D, INK, 3)
    P['strap_back'] = strap
    P['bag'] = warm_only(bag)
    P['tail_a'], P['tail_b'] = warm_only(P['tail_a']), warm_only(P['tail_b'])
    return P

# ---------------------------------------------------------------- BACK
def back(path):
    im = load(path); P = {}
    P['head'], P['ring'] = split_head(im, [(343,343),(349,351),(362,347),(416,340),(470,347),(484,351),(490,343)],
        [(331,345),(502,345),(502,366),(497,374),(475,380),(464,395),(470,398),(478,393),(490,404),(499,415),
         (485,424),(450,440),(417,447),(385,442),(350,428),(334,415),(309,408),(311,392),(318,380),(331,374)],
        hair=[(345,325),(353,364),(370,353),(385,368),(402,356),(416,370),(431,356),(447,368),(462,353),(479,364),(487,325)])
    P['tail_a'] = cut(im, [(463,394),(470,378),(500,370),(530,350),(560,320),(700,320),(700,418),(600,405),(560,418),(510,402),(478,392)])
    P['tail_b'] = cut(im, [(474,394),(486,389),(515,402),(562,417),(615,428),(700,450),(700,560),(600,560),(620,508),(585,492),(540,472),(515,446),(498,418)])
    arm = cut(im, [(302,412),(270,400),(30,400),(30,800),(270,800),(270,650),(286,600),(304,556),(308,548),(311,520),(313,498),(307,470),(300,440)])
    P['arm_l'] = arm; P['arm_r'] = flip(arm, 415.5)
    base = paint(blank(im), [(318,400),(512,400),(536,440),(526,520),(305,520),(296,440)], TEAL)
    left = cut(im, [(416,380),(310,405),(300,440),(308,470),(313,498),(310,548),(303,575),(285,640),(270,690),(278,708),(416,726)])
    right = cut(im, [(415,380),(520,412),(531,440),(524,470),(519,498),(521,548),(526,570),(545,640),(560,690),(552,708),(415,726)])
    bagmask = [(479,652),(498,650),(510,630),(560,600),(600,600),(600,740),(479,740)]
    tailmask = [(478,390),(505,418),(520,445),(560,500),(560,380)]
    r2 = cut(flip(left, 415.5), [(490,560),(600,560),(600,740),(490,740)], [(505,410),(560,380),(560,520),(516,520)])
    P['torso'] = over(over(base, r2), over(left, erase(right, bagmask, tailmask)))
    ll = cut(im, [(416,712),(290,706),(240,900),(240,985),(258,992),(264,1004),(330,1009),(363,1002),(390,990),(400,800),(416,755)])
    ll = over(paint(blank(im), [(296,660),(416,660),(416,730),(296,730)], NAVY), ll)
    P['leg_l'] = ll; P['leg_r'] = flip(ll, 415.5)
    P['foot_l'] = cut(im, [(390,975),(369,990),(351,1003),(313,1008),(276,1002),(261,986),(130,975),(130,1248),(390,1248)])
    P['foot_r'] = cut(im, [(440,975),(462,990),(480,1003),(518,1008),(555,1002),(570,986),(700,975),(700,1248),(440,1248)])
    P['bag'] = cut(im, [(495,661),(511,639),(538,633),(566,630),(589,640),(608,692),(617,745),(602,766),(577,777),(550,785),(526,783),(518,777),(508,745),(501,700)])
    P['strap_back'] = paint(blank(im), [(565,634),(500,490),(486,505),(541,634)], BROWN_D, INK, 3)
    for k in ('bag', 'tail_a', 'tail_b'): P[k] = warm_only(P[k])
    return P

# ---------------------------------------------------------------- SIDE (facing right; near side is his right)
SLEEVE_EDGE = [(405,468),(407,500),(398,520),(390,565),(393,582),(386,594),(392,612),(391,627)]

def side(path):
    im = load(path); P = {}
    P['head'], P['ring'] = split_head(im, [(328,345),(352,337),(355,359),(363,352),(373,358),(380,347),(393,353),(398,330),(407,337),(422,353),(440,363),(455,369),(470,371),(490,371),(503,351)],
        [(332,345),(480,345),(500,362),(494,390),(489,412),(495,430),(488,446),(482,456),(470,460),(452,455),(433,443),
         (397,419),(375,410),(362,408),(345,411),(333,416),(327,426),(322,412),(321,398),(325,382),(338,380),(332,362)],
        jaw=[(399,321),(407,335),(422,351),(440,361),(454,366)])
    P['tail_a'] = over(paint(blank(im), [(300,386),(345,378),(345,404),(300,412)], ORANGE_D),
                       cut(im, [(150,340),(250,340),(300,380),(326,380),(324,398),(300,418),(262,428),(150,425)]))
    P['tail_b'] = over(paint(blank(im), [(305,412),(345,392),(345,440),(318,446)], ORANGE_D),
                       cut(im, [(150,452),(270,440),(300,418),(322,400),(328,426),(320,447),(306,478),(260,500),(255,560),(150,560)]))
    P['arm'] = cut(im, [(336,405),(362,404),(388,428),(398,450)] + SLEEVE_EDGE +
                       [(400,640),(400,652),(403,676),(398,686),(390,699),(400,707),(410,717),(418,738),(423,756),(422,767),(415,769),(405,757),(406,772),(409,799),(403,805),
                        (397,802),(394,807),(389,810),(382,805),(365,795),(350,783),(343,752),(341,716),(343,700),(325,694),(305,655),(311,640),(303,600),(300,560),(308,480),(318,440)])
    a = P['arm']; o = (a[...,0] > a[...,1]+50) & (np.arange(a.shape[0])[:,None] < 445) & (a[...,3] > 0)
    o = cv2.dilate(o.astype(np.uint8), np.ones((9,9))).astype(bool) & (np.arange(a.shape[0])[:,None] < 425) & (a[...,3] > 0)
    a[o, :3] = TEAL
    # jacket: painted back part, original front part
    outline = curve([(340,398),(326,440),(320,520),(325,600),(331,660),(333,690),(334,716)]).tolist()
    j = paint(blank(im), outline + [(476,718),(474,450),(420,398)], TEAL)
    j = paint(j, outline + [(352,716),(344,600),(340,520),(346,440),(356,398)], TEAL_D)
    j = paint(j, [(334,692),(476,692),(476,717),(334,717)], TAN, INK_T, 3.5)
    j = paint(j, outline, None, INK_T, 4.5, closed=False)
    keep = [(398,415),(398,450)] + [(x+3, y) for x, y in SLEEVE_EDGE] + [(398,640),(428,646),(432,652),(436,668),(434,690),(436,722),(540,730),(540,440),(480,440)]
    P['torso'] = over(j, erase(cut(im, keep), [(479,640),(511,640),(511,730),(478,730)], [(531,716),(505,712),(505,900),(700,900),(700,716)]))
    # his left hand of the drawing is replaced by the swinging far arm
    leg = cut(im, [(344,700),(436,718),(472,716),(478,662),(512,662),(512,735),(499,737),(476,752),(470,765),(452,850),(451,905),(434,945),(425,970),(432,996),(420,1010),
                   (378,1016),(330,1005),(310,985),(320,900),(338,870),(342,800)])
    fill = paint(blank(im), [(345,640),(476,640),(476,752),(464,800),(452,850),(345,850)], NAVY)
    fill = paint(fill, [(345,690),(372,690),(368,850),(345,850)], NAVY_D)
    fill = paint(fill, [(345,640),(344,800)], None, INK_N, 4, closed=False)
    fill = paint(fill, [(476,752),(468,775),(452,850)], None, INK_N, 3.5, closed=False)
    hide = [(255,630),(436,640),(436,718),(428,770),(420,790),(412,800),(390,812),(345,800),(255,800)]
    leg = over(fill, erase(leg, hide))
    leg = over(leg, cut(im, [(478,640),(512,634),(512,735),(499,737),(476,752)]))
    P['leg_patch'] = leg
    plain = paint(leg, [(348,857),(405,862),(440,843),(449,858),(448,905),(432,938),(420,946),(396,920),(348,910)], NAVY)
    plain = paint(plain, [(347,850),(364,850),(355,900),(350,925),(341,925),(341,890)], NAVY_D)
    plain = paint(plain, curve([(452,850),(452,905),(434,946)]).tolist(), None, INK_N, 4, closed=False)
    plain = paint(plain, [(395,890),(436,878),(420,906)], NAVY_D)
    P['leg_plain'] = plain
    P['foot'] = cut(im, [(300,985),(326,992),(332,1004),(378,1013),(418,1008),(424,1000),(432,1010),(430,1062),(436,1085),(452,1100),(480,1112),(496,1128),(501,1150),(502,1172),(470,1200),(300,1200)])
    bag = cut(im, [(255,790),(255,690),(278,640),(300,634),(340,638),(436,646),(436,700),(426,780),(416,792),(405,800),(345,800)])
    bag = erase(bag, [(311,640),(306,654),(322,694),(341,700),(341,775),(352,790),(350,803),(412,803),(411,770),(427,764),(414,720),(400,698),(402,640),(400,625)])
    under = paint(blank(im), curve([(300,640),(345,641),(400,645),(434,650)]).tolist()+[(430,700),(426,765)]+curve([(420,782),(405,792),(380,796),(340,795),(300,790)]).tolist(), BROWN, INK, 4)
    under = paint(under, curve([(300,770),(345,777),(395,776),(422,762)]).tolist()+curve([(418,781),(400,790),(345,793),(300,786)]).tolist(), BROWN_D)
    under = paint(under, curve([(318,718),(345,725),(400,722),(424,700)]).tolist(), None, INK, 3.5, closed=False)
    P['bag'] = over(under, bag)
    P['strap_back'] = paint(blank(im), [(283,640),(345,440),(362,446),(304,640)], BROWN_D, INK, 3)
    # left-facing version: the strap crosses to the far side, so clean it from the jacket front
    jl = paint(P['torso'], [(442,445),(486,445),(510,560),(516,640),(478,640),(474,560),(462,500)], CREAM)
    jl = paint(jl, [(494,560),(503,560),(515,612),(512,640),(486,640),(502,610)], (214,196,176))
    jl = paint(jl, [(395,430),(446,448),(462,520),(472,600),(476,690),(400,690),(400,600)], TEAL)
    jl = paint(jl, [(446,448),(458,452),(472,520),(480,600),(481,690),(470,690),(468,600),(460,520)], MINT, INK_T, 3)
    jl = paint(jl, [(334,692),(478,692),(476,717),(334,717)], TAN, INK_T, 3.5)
    jl = paint(jl, [(398,600),(428,570),(440,582),(410,614)], MINT, INK_T, 2.5)
    jl = paint(jl, curve([(396,412),(446,470),(484,520),(507,566)]).tolist()+curve([(503,528),(484,488),(456,446),(430,420)]).tolist(), BROWN, INK, 4)
    P['torso_left'] = jl
    return P
