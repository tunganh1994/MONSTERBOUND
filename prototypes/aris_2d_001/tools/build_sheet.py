"""Pose the ARIS puppet and write the placeholder sprite sheet (ARIS-2D-001).
usage: build_sheet.py APPROVED_DIR OUT_DIR"""
import sys, os, json, math, cv2, numpy as np
from PIL import Image
from scipy.interpolate import griddata
import cut_parts as parts
from cut_parts import over, tint

CELL_W, CELL_H, BASE_Y, FIG_H = 400, 480, 428, 408
SRC_FOOT, SRC_H = 1178.0, 1083.0
K, SS = FIG_H/SRC_H, 2
PITCH = math.radians(float(os.environ.get('PITCH', '34')))
A_SIDE, A_VERT = 180.0, 155.0           # half step in source pixels; the foot travels 2A in 3 frames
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
    return cv2.GaussianBlur(p, (0, 0), .55)   # limits aliasing at the 0.77 working scale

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
GAIT = [(1, -20, 'heel', 0), (1/3, 0, 'flat', 0), (-1/3, 0, 'flat', 0), (-1, 34, 'ball', 0), (-.22, 30, 'ankle', 44), (.72, -4, 'ankle', 34)]
BOB = [10, 0, -9, 10, 0, -9]

def new(): return np.zeros((CELL_H*SS, CELL_W*SS, 4), np.float32)
def done(c):
    c = cv2.resize(c, (CELL_W, CELL_H), interpolation=cv2.INTER_AREA)
    rgb = np.where(c[..., 3:] > 0, c[..., :3]/np.maximum(c[..., 3:], 1e-6), 0)
    return (np.clip(np.dstack([rgb, c[..., 3]]), 0, 1)*255+.5).astype(np.uint8)

# ------------------------------------------------------------------ side
S_HIP, S_KNEE, S_ANK = (418, 738), (398, 893), (374, 1032)
SH, EL, WR, TIP = (362, 452), (350, 560), (365, 668), (380, 800)

def side_foot(i, dx, dy, walk):
    """Returns the ankle target and the foot mapping."""
    if not walk: return np.array(S_ANK)+[dx, dy], rigid(S_ANK, 0, (dx, dy))
    z, deg, piv, lift = GAIT[i]
    ref = {'heel': (330, 1172), 'ball': (455, 1176), 'flat': (374, 1176), 'ankle': (374, 1032)}[piv]
    move = (z*A_SIDE+dx, dy-lift)
    return rot(np.array(S_ANK, float)-ref, deg)+ref+move, rigid(ref, deg, move)

def side_arm(base, swing, bend, dx, dy):
    a = np.array(SH, float)+[dx, dy]
    e = a+rot(np.subtract(EL, SH), -swing); w = e+rot(np.subtract(WR, EL), -swing-bend); t = w+rot(np.subtract(TIP, WR), -swing-bend-4)
    return chain([SH, EL, WR, TIP], [a, e, w, t], 22)

def draw_side(P, i, n, walk, left):
    c = new(); ph = 2*math.pi*i/n; cx = 412
    bob = BOB[i] if walk else (0, -2, -3, -2)[i]
    lean = 3 if walk else 0
    up = lambda p, f=rigid((415, 740), lean, (0, bob)): f(p)
    U = lambda q: up(np.array([q], float))[0]
    near_i, far_i = i, (i+3) % 6
    hip = np.array(S_HIP, float)+[0, bob if walk else 0]
    dsh = U(SH)-np.array(SH)
    if walk:
        s = math.cos(ph-.15)             # the near leg is in front at i = 0, so the near arm is behind
        near_arm, far_arm = (-24*s, 26-12*s), (24*s, 26+12*s)
    else:
        near_arm, far_arm = (2+1.2*math.sin(ph), 7), (4-1.2*math.sin(ph), 9)
    tails = 13 if walk else 6
    lift = 6 if walk else -2
    td = U((325, 395))-np.array((325, 395))
    for nm, an, d, am, off in (('tail_b', (325, 418), (-1, .55), tails, .9), ('tail_a', (325, 392), (-1, .05), tails*.8, 0)):
        render(c, P[nm], tail(an, d, lift, am, ph*(2 if walk else 1)-off, td), cx)
    legs = ('leg_plain', 'leg_patch') if left else ('leg_patch', 'leg_plain')
    def bag():
        sw = 7*math.sin(ph*2-1.1) if walk else 1.2*math.sin(ph)
        m = U((425, 655))-np.array((425, 655)) + [0, 3*math.sin(ph*2-.6) if walk else 0]
        return rigid((428, 650), sw, m)
    if left:
        render(c, FAR['bag'], lambda p, f=bag(): f(p)+[-10, -6], cx)
    render(c, P['strap_back'], up, cx)
    render(c, FAR['arm'], side_arm(0, *far_arm, *(dsh+[34 if not walk else 20, -4])), cx)
    def leg(img, foot, idx, dx, dy):
        ank, fm = side_foot(idx, dx, dy, walk)
        h = hip+[dx*.25, dy*.2]
        L1, L2 = math.dist(S_HIP, S_KNEE), math.dist(S_KNEE, S_ANK)
        kn = knee(h, ank, L1, L2, 1) if walk else np.array(S_KNEE)+[dx*.6, dy*.6]
        top = np.array((418, 640.))
        render(c, img, chain([top, S_HIP, S_KNEE, S_ANK], [top+[dx*.25, bob], h, kn, ank], 52), cx)
        render(c, foot, fm, cx)
    leg(FAR[legs[1]], FAR['foot'], far_i, 6 if walk else 52, -20)
    leg(P[legs[0]], P['foot'], near_i, 0, 0)
    render(c, P['torso_left' if left else 'torso'], up, cx)
    if not left: render(c, P['bag'], bag(), cx)
    render(c, P['arm'], side_arm(0, *near_arm, *dsh), cx)
    hd = U((400, 420))-np.array((400, 420))
    render(c, P['head'], rigid((400, 420), lean*.3, hd+[0, 1.5 if walk and i % 3 == 0 else 0]), cx)
    c = done(c)
    return c[:, ::-1].copy() if left else c

# ------------------------------------------------------------------ front and back
CX = 415.5
def draw_front(P, i, n, walk, is_back):
    c = new(); ph = 2*math.pi*i/n
    bob = BOB[i]*.8 if walk else (0, -2, -3, -2)[i]
    s = math.cos(ph) if walk else 0      # his right leg is in front at i = 0
    toward = -1 if is_back else 1        # forward is up the screen when he walks away
    # image side of his right leg: left in the front view, right in the back view
    legs = [('l', i), ('r', (i+3) % 6)] if not is_back else [('r', i), ('l', (i+3) % 6)]
    sway = 5*math.sin(ph+.5) if walk else 0
    twist = 2.2*s*(1 if not is_back else -1) if walk else 0
    up = rigid((CX, 740), twist*.35, (sway*.6, bob))
    U = lambda q: up(np.array([q], float))[0]
    D = lambda q: U(q)-np.array(q, float)
    strap = rigid((CX, 740), 0, (sway*.6, bob))
    def tails():
        amp = 13 if walk else 6
        q = 2 if walk else 1
        lift = 5 if walk else 0
        if is_back:
            an, da, db, sg = (485, 392), (1, -.05), (1, .55), -1
        else:
            an, da, db, sg = (330, 390), (-1, -.05), (-1, .5), 1
        render(c, P['tail_b'], tail(an, db, sg*lift, amp, ph*q-.9, D(an)), CX)
        render(c, P['tail_a'], tail(an, da, sg*lift, amp*.8, ph*q, D(an)), CX)
    if not is_back: tails()
    render(c, P['strap_back'], strap, CX)
    items = []
    for sd, idx in legs:
        m = -1 if sd == 'l' else 1
        S = [(CX+m*60, 650), (CX+m*66, 745), (CX+m*90, 890), (CX+m*100, 1032)]
        if walk: z, deg, piv, lift = GAIT[idx]
        else: z, deg, piv, lift = 0, 0, 'flat', 0
        zs = z*A_VERT*toward
        x = CX+m*(72 if walk else 84)+sway*.3
        sc = 1+zs*.00035
        heel_up = max(deg, 0)/34
        ay = 1032+zs*GROUND-lift*.8-heel_up*(26 if piv == 'ball' else 0)
        fy = 1+(.10 if deg < -10 else 0)*(-1 if is_back else .4)-heel_up*.10
        ank = np.array((x, ay+(143*(1-sc*fy) if piv != 'ankle' else 0)))
        hip = np.array((CX+m*64+sway*.6, 745+bob+zs*.05))
        kn = (hip+ank)/2+[m*3, 6]
        if walk and lift: kn += [m*6, (26 if not is_back else 4)]
        fx = sc
        items.append((zs, S, [(CX+m*60+sway*.6, 650+bob), hip, kn, ank], sd, ank, fx, sc*fy, m))
    items.sort(key=lambda t: t[0])
    for zs, S, T, sd, ank, fx, fy, m in items:
        render(c, P['leg_'+sd], chain(S, T, 36, [1, 1, (1+fx)/2]), CX)
        f0 = np.array(S[3])
        inward = 0 if not walk else m*3
        render(c, P['foot_'+sd], rigid(f0, inward, ank-f0, fx, fy), CX)
    render(c, P['torso'], up, CX)
    bp = (322, 645) if not is_back else (509, 650)
    sw = (6*math.sin(ph*2-1.1) if walk else 1.2*math.sin(ph))
    render(c, P['bag'], rigid(bp, sw, D(bp)+[0, 4*math.sin(ph*2-.6) if walk else 0]), CX)
    arms = []
    for sd in 'lr':
        m = -1 if sd == 'l' else 1
        his_right = (sd == 'l') != is_back
        f = (-s if his_right else s)*toward     # positive: the hand comes towards the viewer
        S = [(CX+m*119, 450), (CX+m*176, 548), (CX+m*229, 655), (CX+m*268, 755)]
        a0, a1 = (21, 11) if walk else (24, 15)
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
    render(c, P[h], rigid((CX, 420), 0, D((CX, 420))+[0, 1.5 if walk and i % 3 == 0 else 0]), CX)
    if is_back: tails()
    return done(c)

if __name__ == '__main__':
    A, out = sys.argv[1], sys.argv[2]; os.makedirs(out, exist_ok=True)
    v = lambda n: f'{A}/CHAR-001_ARIS_{n}_v01.png'
    F, B, S = parts.front(v('front'), v('three_quarter')), parts.back(v('back')), parts.side(v('side'))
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
    # colour bleed under transparent pixels so that filtering has no dark fringe
    Image.fromarray(sheet, 'RGBA').save(f'{out}/aris_placeholder_sheet.png')
    u = 1.7/SRC_H
    json.dump({'cell': [CELL_W, CELL_H], 'figure_px': FIG_H, 'baseline_px': BASE_Y, 'rows': list(draw), 'idle_columns': 4, 'walk_columns': 6,
               'cycle_length_side': round(4*A_SIDE*u, 4), 'cycle_length_vertical': round(4*A_VERT*u, 4)}, open(f'{out}/aris_placeholder_sheet.json', 'w'), indent=2)
