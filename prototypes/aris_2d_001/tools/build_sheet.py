"""Pose the ARIS puppet and write the placeholder sprite sheet (ARIS-2D-001).
The approved sheets are about 4 heads tall. The Product Owner asked for the chubby figure of the
reference picture, so every part is resized first (about 2.5 heads); see chibi_front and chibi_side.
usage: build_sheet.py APPROVED_DIR OUT_DIR
The settings Z (size), SHARP and TRIM leave the poses unchanged; without them the first sheet comes out."""
import sys, os, json, math, cv2, numpy as np
from PIL import Image
from scipy.interpolate import griddata
import cut_parts as parts
from cut_parts import over, tint

Z = float(os.environ.get('Z', '1'))
SHARP = float(os.environ.get('SHARP', '0'))
CELL_W, CELL_H, BASE_Y, FIG_H = [int(v*Z) for v in (400, 480, 428, 390)]
SRC_FOOT, SRC_H = 1178.0, 1083.0
K, SS = FIG_H/SRC_H, 2
TRIM = os.environ.get('TRIM')               # 'half width,top' in final pixels: cut the empty border of every cell
PITCH = math.radians(float(os.environ.get('PITCH', '28')))
A_SIDE, A_VERT = 140.0, 125.0           # half step in source pixels; the foot travels 2A in 3 frames
GROUND = math.sin(PITCH)

def rot(v, deg):
    a = math.radians(deg); c, s = math.cos(a), math.sin(a)
    v = np.asarray(v, float); return np.stack([v[..., 0]*c - v[..., 1]*s, v[..., 0]*s + v[..., 1]*c], -1)

def render(canvas, img, fwd, cx):
    """Draw img through the forward mapping fwd (source pixels to posed source pixels)."""
    ys, xs = np.where(img[..., 3] > 0)
    x0, x1, y0, y1 = xs.min()-3, xs.max()+4, ys.min()-3, ys.max()+4
    gx, gy = np.meshgrid(np.linspace(x0, x1, max(4, (x1-x0)//9)), np.linspace(y0, y1, max(4, (y1-y0)//9)))
    src = np.stack([gx.ravel(), gy.ravel()], -1)
    dst = fwd(src)
    dst = np.stack([(dst[:, 0]-cx)*K + CELL_W/2, (dst[:, 1]-SRC_FOOT)*K + BASE_Y], -1)*SS
    H, W = CELL_H*SS, CELL_W*SS
    a, b = np.floor(dst.min(0)).astype(int), np.ceil(dst.max(0)).astype(int)
    a = np.maximum(a, 0); b = np.minimum(b, [W, H])
    qx, qy = np.meshgrid(np.arange(a[0], b[0])+.5, np.arange(a[1], b[1])+.5)
    m = griddata(dst, src, (qx, qy), method='linear', fill_value=-10).astype(np.float32)
    p = PRE[id(img)] if id(img) in PRE else PRE.setdefault(id(img), premul(img))
    o = cv2.remap(p, m[..., 0], m[..., 1], cv2.INTER_LINEAR, borderValue=0)
    r = canvas[a[1]:b[1], a[0]:b[0]]
    r[:] = o + r*(1-o[..., 3:])
PRE = {}

def premul(img):
    p = img.astype(np.float32)/255
    p[..., :3] *= p[..., 3:]
    return p if Z > 1 else cv2.GaussianBlur(p, (0, 0), .55)   # limits aliasing at the 0.77 working scale

def remesh(img, f):
    """Resize a part through the forward mapping f, on the same canvas."""
    ys, xs = np.where(img[..., 3] > 0)
    x0, x1, y0, y1 = xs.min()-3, xs.max()+4, ys.min()-3, ys.max()+4
    gx, gy = np.meshgrid(np.linspace(x0, x1, max(4, (x1-x0)//9)), np.linspace(y0, y1, max(4, (y1-y0)//9)))
    src = np.stack([gx.ravel(), gy.ravel()], -1).astype(float); dst = f(src)
    a, b = np.maximum(np.floor(dst.min(0)).astype(int), 0), np.ceil(dst.max(0)).astype(int)+1
    qx, qy = np.meshgrid(np.arange(a[0], b[0]), np.arange(a[1], b[1]))
    m = griddata(dst, src, (qx, qy), method='linear', fill_value=-10).astype(np.float32)
    p = img.astype(np.float32)/255; p[..., :3] *= p[..., 3:]
    o = cv2.remap(p, m[..., 0], m[..., 1], cv2.INTER_CUBIC, borderValue=0)
    out = np.zeros_like(img); h, w = img.shape[:2]; o = np.clip(o, 0, 1)[:h-a[1], :w-a[0]]
    out[a[1]:a[1]+o.shape[0], a[0]:a[0]+o.shape[1]] = np.dstack([np.where(o[..., 3:] > .004, o[..., :3]/np.maximum(o[..., 3:], 1e-4), 0), o[..., 3:]])*255
    return np.clip(out, 0, 255)

HEAD = 1.59                                    # height of the head; the cheeks get a little wider still
WIDE_HEAD = HEAD*1.04
def scaled(center, target, sx, sy=None):
    center, target = np.array(center, float), np.array(target, float)
    return lambda p: (p-center)*[sx, sy or sx]+target

def body_y(y): return np.where(y < 715, 562+(y-410)*.79, 803+(y-715)*.61)
def body(cx, sx): return lambda p: np.stack([cx+(p[:, 0]-cx)*sx, body_y(p[:, 1])], -1)
def shorten(S, start, lengths):
    """New joints of an arm: same directions, shorter bones."""
    T = [np.array(start, float)]
    for a, b, k in zip(S, S[1:], lengths): T.append(T[-1]+np.subtract(b, a)*k)
    return T

def smooth(t): t = np.clip(t, 0, 1); return t*t*(3-2*t)

def chain(S, T, r=26, widths=None):
    """Bend a limb: joints S move to T, blended smoothly over r pixels around each joint."""
    S, T = np.array(S, float), np.array(T, float); n = len(S)-1
    widths = widths or [1]*n
    def f(p):
        pos = []
        for i in range(n):
            u, L = S[i+1]-S[i], np.linalg.norm(S[i+1]-S[i]); u = u/L
            v, M = T[i+1]-T[i], np.linalg.norm(T[i+1]-T[i]); v = v/M
            d = p-S[i]; along = d@u; across = d@np.array([-u[1], u[0]])
            pos.append(T[i]+np.outer(along*M/L, v)+np.outer(across*widths[i], [-v[1], v[0]]))
        out = pos[0]
        for i in range(1, n):
            u = (S[i+1]-S[i])/np.linalg.norm(S[i+1]-S[i]) + (S[i]-S[i-1])/np.linalg.norm(S[i]-S[i-1])
            w = smooth(((p-S[i])@(u/np.linalg.norm(u)))/(2*r)+.5)[:, None]
            out = out*(1-w)+pos[i]*w
        return out
    return f

def rigid(pivot, deg=0, move=(0, 0), sx=1, sy=1):
    pivot = np.array(pivot, float)
    return lambda p: rot((p-pivot)*[sx, sy], deg)+pivot+np.array(move, float)

def tail(anchor, direction, deg, amp, phase, move, L=150):
    anchor = np.array(anchor, float); d = np.array(direction, float); d /= np.linalg.norm(d); nrm = np.array([-d[1], d[0]])
    def f(p):
        t = np.clip((p-anchor)@d/L, 0, 1.2)
        off = amp*t**1.3*np.sin(phase-2.6*t)
        return rot(p+np.outer(off, nrm)-anchor, deg)+anchor+np.array(move, float)
    return f

def knee(hip, ankle, a, b, side):
    hip, ankle = np.array(hip, float), np.array(ankle, float)
    d = np.linalg.norm(ankle-hip); k = max(1.0, d/(a+b)); a, b = a*k, b*k
    x = (a*a-b*b+d*d)/(2*d); h = math.sqrt(max(a*a-x*x, 0)); u = (ankle-hip)/d
    return hip+u*x+np.array([u[1], -u[0]])*h*side

# gait: z in half steps, foot pitch in degrees (toe up is negative), pivot, extra lift in source pixels
GAIT = [(1, -20, 'heel', 0), (1/3, 0, 'flat', 0), (-1/3, 0, 'flat', 0), (-1, 34, 'ball', 0), (-.22, 30, 'ankle', 32), (.72, -4, 'ankle', 25)]
BOB = [8, 0, -8, 8, 0, -8]

def new(): return np.zeros((CELL_H*SS, CELL_W*SS, 4), np.float32)
def done(c):
    # The reference picture has a heavy outer contour, so ink is added behind the finished figure.
    a = c[..., 3]; fat = cv2.GaussianBlur(cv2.dilate(a, cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (int(15*Z)|1, int(15*Z)|1))), (0, 0), 3*Z)
    fat = np.clip((fat-.5)*4+.5, 0, 1)                       # blur and sharpen: irons out the little bumps of the cut edges
    _, hole, stat, _ = cv2.connectedComponentsWithStats((fat < .5).astype(np.uint8))
    fat[(stat[:, cv2.CC_STAT_AREA] < 700*Z*Z)[hole]] = 1         # pinholes between the parts are inked shut
    # the outermost pixels of the parts are half transparent and pale: ink them too, or they show as a light seam
    core = cv2.GaussianBlur(cv2.erode((a > .98).astype(np.float32), np.ones((int(5*Z)|1,)*2)), (0, 0), 1.0*Z)
    c = c.copy(); c[..., :3] = c[..., :3]*core[..., None]+np.array([.075, .05, .085])*(a*(1-core))[..., None]
    c[..., :3] += np.array([.075, .05, .085])*(fat*(1-a))[..., None]; c[..., 3] = a+fat*(1-a)
    c = cv2.resize(c, (CELL_W, CELL_H), interpolation=cv2.INTER_AREA)
    if SHARP:                                                # colours only: the outline and the shape stay as they are
        c[..., :3] = np.clip(c[..., :3]+SHARP*(c[..., :3]-cv2.GaussianBlur(c[..., :3], (0, 0), 1.1*Z)), 0, c[..., 3:])
    rgb = np.where(c[..., 3:] > 0, c[..., :3]/np.maximum(c[..., 3:], 1e-6), 0)
    return (np.clip(np.dstack([rgb, c[..., 3]]), 0, 1)*255+.5).astype(np.uint8)

# ------------------------------------------------------------------ side
SX = 412
S_TOP, S_HIP, S_KNEE, S_ANK = (418, 744), (418, 817), (397, 912), (371, 1023)
ARM_SRC = [(362, 452), (350, 560), (365, 668), (380, 800)]
SH, EL, WR, TIP = [tuple(p) for p in shorten(ARM_SRC, (356, 594), (.72, .70, .74))]
SIDE_KNOT, SIDE_STRAP, SIDE_HIPS, SIDE_NECK = (323, 546), (429, 750), (415, 818), (412, 560)

def chibi_side(P):
    b = body(SX, 1.20); f = {k: b for k in ('torso', 'torso_left', 'leg_patch', 'leg_plain', 'strap_back')}
    f['head'] = scaled((402, 370), (415, 543), WIDE_HEAD, HEAD)
    f['ring'] = scaled((410, 365), (414, 512), 1.12, .84)
    f['foot'] = scaled((374, 1178), (371, 1178), 1.14)
    f['arm'] = chain(ARM_SRC, [SH, EL, WR, TIP], 22, [1.20, 1.18, 1.08])
    f['bag'] = scaled((428, 650), SIDE_STRAP, .76)
    for k, y in (('tail_a', 394), ('tail_b', 415)): f[k] = scaled((325, y), (SIDE_KNOT[0], SIDE_KNOT[1]+(y-394)*.8), 1.25)
    return {k: remesh(P[k], f[k]) for k in P}

def side_foot(i, dx, dy, walk):
    """Returns the ankle target and the foot mapping."""
    if not walk: return np.array(S_ANK)+[dx, dy], rigid(S_ANK, 0, (dx, dy))
    z, deg, piv, lift = GAIT[i]
    ref = {'heel': (323, 1172), 'ball': (458, 1176), 'flat': (371, 1176), 'ankle': S_ANK}[piv]
    move = (z*A_SIDE+dx, dy-lift)
    return rot(np.array(S_ANK, float)-ref, deg)+ref+move, rigid(ref, deg, move)

def side_arm(base, swing, bend, dx, dy):
    a = np.array(SH, float)+[dx, dy]
    e = a+rot(np.subtract(EL, SH), -swing); w = e+rot(np.subtract(WR, EL), -swing-bend); t = w+rot(np.subtract(TIP, WR), -swing-bend-4)
    return chain([SH, EL, WR, TIP], [a, e, w, t], 22)

def draw_side(P, i, n, walk, left):
    c = new(); ph = 2*math.pi*i/n; cx = SX
    bob = BOB[i] if walk else (0, -2, -3, -2)[i]
    lean = 3 if walk else 0
    up = lambda p, f=rigid(SIDE_HIPS, lean, (0, bob)): f(p)
    U = lambda q: up(np.array([q], float))[0]
    near_i, far_i = i, (i+3) % 6
    hip = np.array(S_HIP, float)+[0, bob if walk else 0]
    dsh = U(SH)-np.array(SH)
    if walk:
        s = math.cos(ph-.15)             # the near leg is in front at i = 0, so the near arm is behind
        near_arm, far_arm = (-24*s, 26-12*s), (24*s, 26+12*s)
    else:
        near_arm, far_arm = (2+1.2*math.sin(ph), 7), (4-1.2*math.sin(ph), 9)
    tails = 15 if walk else 7
    lift = 6 if walk else -2
    td = U(SIDE_KNOT)-np.array(SIDE_KNOT)
    for nm, an, d, am, off in (('tail_b', (323, 563), (-1, .55), tails, .9), ('tail_a', (323, 544), (-1, .05), tails*.8, 0)):
        render(c, P[nm], tail(an, d, lift, am, ph*(2 if walk else 1)-off, td, 185), cx)
    legs = ('leg_plain', 'leg_patch') if left else ('leg_patch', 'leg_plain')
    def bag():
        sw = 7*math.sin(ph*2-1.1) if walk else 1.2*math.sin(ph)
        m = U(SIDE_STRAP)-np.array(SIDE_STRAP) + [0, 3*math.sin(ph*2-.6) if walk else 0]
        return rigid(SIDE_STRAP, sw, m)
    if left:
        render(c, FAR['bag'], lambda p, f=bag(): f(p)+[-10, -6], cx)
    render(c, P['strap_back'], up, cx)
    render(c, FAR['arm'], side_arm(0, *far_arm, *(dsh+[30 if not walk else 20, -4])), cx)
    def leg(img, foot, idx, dx, dy):
        ank, fm = side_foot(idx, dx, dy, walk)
        h = hip+[dx*.25, dy*.2]
        L1, L2 = math.dist(S_HIP, S_KNEE), math.dist(S_KNEE, S_ANK)
        kn = knee(h, ank, L1, L2, 1) if walk else np.array(S_KNEE)+[dx*.6, dy*.6]
        top = np.array(S_TOP, float)
        render(c, img, chain([top, S_HIP, S_KNEE, S_ANK], [top+[dx*.25, bob], h, kn, ank], 44), cx)
        render(c, foot, fm, cx)
    leg(FAR[legs[1]], FAR['foot'], far_i, 6 if walk else 44, -18)
    leg(P[legs[0]], P['foot'], near_i, 0, 0)
    render(c, P['torso_left' if left else 'torso'], up, cx)
    if not left: render(c, P['bag'], bag(), cx)
    render(c, P['arm'], side_arm(0, *near_arm, *dsh), cx)
    hd = U(SIDE_NECK)-np.array(SIDE_NECK)
    render(c, P['ring'], up, cx)
    render(c, P['head'], rigid(SIDE_NECK, lean*.3, hd+[0, 1.5 if walk and i % 3 == 0 else 0]), cx)
    c = done(c)
    return c[:, ::-1].copy() if left else c

# ------------------------------------------------------------------ front and back
CX = 415.5
F_LEG = [(69, 752), (77, 821), (102, 910), (112, 1017)]          # distance from the middle, height
F_ARM_SRC = [(119, 450), (176, 548), (229, 655), (268, 755)]
F_ARM = [tuple(p) for p in shorten(F_ARM_SRC, (128, 590), (.72, .70, .74))]
KNOT, HIPS, NECK = (88, 562), (CX, 818), (CX, 570)

def chibi_front(P, is_back):
    b = body(CX, 1.17); s = 1 if is_back else -1                 # side of the satchel and of the scarf knot
    f = {k: b for k in ('torso', 'leg_l', 'leg_r', 'strap_back')}
    f['head'] = f['head_idle'] = scaled((CX, 372), (CX, 536), WIDE_HEAD, HEAD)
    f['ring'] = f['ring_idle'] = scaled((CX, 365), (CX, 512), 1.14, .84)
    for k, m in (('l', -1), ('r', 1)):
        f['foot_'+k] = scaled((CX+m*100, 1178), (CX+m*112, 1178), 1.14)
        f['arm_'+k] = chain([(CX+m*x, y) for x, y in F_ARM_SRC], [(CX+m*x, y) for x, y in F_ARM], 24, [1.20, 1.18, 1.08])
    f['bag'] = scaled((CX+s*93.5, 645), BAG[is_back], .76)
    for k in ('tail_a', 'tail_b'): f[k] = scaled((CX+s*(70 if is_back else 85), 392), (CX+s*KNOT[0], KNOT[1]), 1.25)
    return {k: remesh(P[k], f[k]) for k in P}
BAG = {False: (CX-112, 748), True: (CX+112, 750)}
def draw_front(P, i, n, walk, is_back):
    c = new(); ph = 2*math.pi*i/n
    bob = BOB[i]*.8 if walk else (0, -2, -3, -2)[i]
    s = math.cos(ph) if walk else 0      # his right leg is in front at i = 0
    toward = -1 if is_back else 1        # forward is up the screen when he walks away
    # image side of his right leg: left in the front view, right in the back view
    legs = [('l', i), ('r', (i+3) % 6)] if not is_back else [('r', i), ('l', (i+3) % 6)]
    sway = 5*math.sin(ph+.5) if walk else 0
    twist = 2.2*s*(1 if not is_back else -1) if walk else 0
    up = rigid(HIPS, twist*.35, (sway*.6, bob))
    U = lambda q: up(np.array([q], float))[0]
    D = lambda q: U(q)-np.array(q, float)
    strap = rigid(HIPS, 0, (sway*.6, bob))
    def tails():
        amp = 15 if walk else 7
        q = 2 if walk else 1
        lift = 5 if walk else 0
        if is_back:
            an, da, db, sg = (CX+KNOT[0], KNOT[1]), (1, -.05), (1, .55), -1
        else:
            an, da, db, sg = (CX-KNOT[0], KNOT[1]), (-1, -.05), (-1, .5), 1
        render(c, P['tail_b'], tail(an, db, sg*lift, amp, ph*q-.9, D(an), 185), CX)
        render(c, P['tail_a'], tail(an, da, sg*lift, amp*.8, ph*q, D(an), 185), CX)
    if not is_back: tails()
    render(c, P['strap_back'], strap, CX)
    items = []
    for sd, idx in legs:
        m = -1 if sd == 'l' else 1
        S = [(CX+m*x, y) for x, y in F_LEG]
        if walk: z, deg, piv, lift = GAIT[idx]
        else: z, deg, piv, lift = (0 if is_back else -m*.36), 0, 'flat', 0   # one foot in front, like the reference picture
        zs = z*A_VERT*toward
        x = CX+m*(80 if walk else 88)+sway*.3
        sc = 1+zs*.00035
        heel_up = max(deg, 0)/34
        ay = 1017+zs*GROUND-lift*.8-heel_up*(20 if piv == 'ball' else 0)
        fy = 1+(.10 if deg < -10 else 0)*(-1 if is_back else .4)-heel_up*.10
        ank = np.array((x, ay+(161*(1-sc*fy) if piv != 'ankle' else 0)))
        hip = np.array((CX+m*73+sway*.6, 821+bob+zs*.05))
        kn = (hip+ank)/2+[m*3, 6]
        if walk and lift: kn += [m*6, (18 if not is_back else 4)]
        fx = sc
        items.append((zs, S, [(CX+m*69+sway*.6, 752+bob), hip, kn, ank], sd, ank, fx, sc*fy, m))
    items.sort(key=lambda t: t[0])
    for zs, S, T, sd, ank, fx, fy, m in items:
        render(c, P['leg_'+sd], chain(S, T, 36, [1, 1, (1+fx)/2]), CX)
        f0 = np.array(S[3])
        inward = 0 if not walk else m*3
        render(c, P['foot_'+sd], rigid(f0, inward, ank-f0, fx, fy), CX)
    render(c, P['torso'], up, CX)
    bp = BAG[is_back]
    sw = (6*math.sin(ph*2-1.1) if walk else 1.2*math.sin(ph))
    render(c, P['bag'], rigid(bp, sw, D(bp)+[0, 4*math.sin(ph*2-.6) if walk else 0]), CX)
    arms = []
    for sd in 'lr':
        m = -1 if sd == 'l' else 1
        his_right = (sd == 'l') != is_back
        f = (-s if his_right else s)*toward     # positive: the hand comes towards the viewer
        S = [(CX+m*x, y) for x, y in F_ARM]
        a0, a1 = (22, 10) if walk else (25, 13)
        wob = 0 if walk else 1.2*math.sin(ph+(.6 if m > 0 else 0))
        sh = np.array(S[0])+D(S[0])+[0, 2*f if walk else 0]
        L = [math.dist(S[j], S[j+1]) for j in range(3)]
        def step(p, L, deg): return p+L*np.array([m*math.sin(math.radians(deg)), math.cos(math.radians(deg))])
        fwd, bk = max(f, 0), max(-f, 0)
        away = -toward*f                         # forward swing always bends the elbow
        sh_l = 1-.10*bk
        e = step(sh, L[0]*(sh_l-.04*fwd), a0+wob+4*bk)
        w = step(e, L[1]*(1-.16*fwd-.20*bk), a1+wob-24*fwd+2*bk)
        t = step(w, L[2]*(1-.02*fwd-.14*bk), a1+wob-26*fwd+2*bk)
        arms.append((f, sd, chain(S, [sh, e, w, t], 24, [1, 1+.05*fwd-.04*bk, 1+.08*fwd-.06*bk])))
    for f, sd, fn in sorted(arms, key=lambda t: t[0]): render(c, P['arm_'+sd], fn, CX)
    h = 'head' if walk or is_back else 'head_idle'
    render(c, P[h.replace('head', 'ring')], up, CX)
    if is_back: tails()
    render(c, P[h], rigid(NECK, 0, D(NECK)+[0, 1.5 if walk and i % 3 == 0 else 0]), CX)
    return done(c)

if __name__ == '__main__':
    A, out = sys.argv[1], sys.argv[2]; os.makedirs(out, exist_ok=True)
    v = lambda n: f'{A}/CHAR-001_ARIS_{n}_v01.png'
    F, B, S = chibi_front(parts.front(v('front'), v('three_quarter')), False), chibi_front(parts.back(v('back')), True), chibi_side(parts.side(v('side')))
    FAR = {k: tint(S[k], .80) for k in ('arm', 'leg_plain', 'leg_patch', 'foot', 'bag')}
    PRE.clear()
    draw = {'down': lambda i, n, w: draw_front(F, i, n, w, False), 'up': lambda i, n, w: draw_front(B, i, n, w, True),
            'left': lambda i, n, w: draw_side(S, i, n, w, True), 'right': lambda i, n, w: draw_side(S, i, n, w, False)}
    sheet = np.zeros((CELL_H*4, CELL_W*10, 4), np.uint8)
    for r, d in enumerate(draw):
        for i in range(10):
            f = draw[d](i, 4, False) if i < 4 else draw[d](i-4, 6, True)
            e = f[..., 3]; assert e[0].max() == e[-1].max() == e[:, 0].max() == e[:, -1].max() == 0, (d, i, 'touches the cell edge')
            sheet[r*CELL_H:(r+1)*CELL_H, i*CELL_W:(i+1)*CELL_W] = f
    if TRIM:
        half, top = map(int, TRIM.split(','))
        cells = sheet.reshape(4, CELL_H, 10, CELL_W, 4)
        assert cells[:, :top].max() == cells[:, :, :, :CELL_W//2-half].max() == cells[:, :, :, CELL_W//2+half:].max() == 0
        sheet = cells[:, top:, :, CELL_W//2-half:CELL_W//2+half].reshape(4*(CELL_H-top), 20*half, 4)
        CELL_W, CELL_H, BASE_Y = 2*half, CELL_H-top, BASE_Y-top
    # colour bleed under transparent pixels so that filtering has no dark fringe
    Image.fromarray(sheet, 'RGBA').save(f'{out}/aris_placeholder_sheet.png')
    u = 1/SRC_H
    json.dump({'cell': [CELL_W, CELL_H], 'figure_px': FIG_H, 'baseline_px': BASE_Y, 'rows': list(draw), 'idle_columns': 4, 'walk_columns': 6,
               'cycle_length_unit': 'figure heights', 'cycle_length_side': round(4*A_SIDE*u, 4), 'cycle_length_vertical': round(4*A_VERT*u, 4)}, open(f'{out}/aris_placeholder_sheet.json', 'w'), indent=2)
