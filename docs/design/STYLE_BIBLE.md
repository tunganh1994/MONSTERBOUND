# MONSTERBOUND — STYLE BIBLE

- **Status:** Active (PO Update, 2026-12-27)
- **Authority:** Explicit Product Owner Direction (2026-12-27), [ADR-0009](../decisions/ADR/0009-clean-line-art-direction.md), [GDD.md](./GDD.md)
- **Primary Character Style Reference:** [`visual_references/characters/aris_primary_style_reference.jpg`](./visual_references/characters/aris_primary_style_reference.jpg) (`ref_char_aris_primary_v1`)

- **Primary World Style Reference:** [`visual_references/scenes/world_primary_style_reference.jpg`](./visual_references/scenes/world_primary_style_reference.jpg) (`ref_scene_world_primary_v1`)

> **Tóm tắt cho Product Owner:** Đây là file luật đồ hoạ duy nhất của game. Mọi AI hoặc hoạ sĩ phải đọc trước khi vẽ. Hai ảnh mẫu là chuẩn: ảnh nhân vật quyết định cách vẽ người và sinh vật, ảnh cảnh quyết định thế giới và màu tổng thể. AI không đọc được repo thì dán nguyên [mục 6](#6-copy-paste-block-for-any-image-ai) kèm hai ảnh.

**How to use this file (any AI or artist):**
1. Read it all before making any character, creature, prop, portrait or environment art. If another document describes the look differently, stop and ask the Product Owner.
2. Look at both reference images. Attach them as image inputs if your tool accepts images.
3. Check the result against section 5 before showing it. If it fails, redo it; do not present it as finished.
4. Never change these rules on your own. Only the Product Owner changes the style.

---

## 1. Core Art Direction Overview

Per [ADR-0009](../decisions/ADR/0009-clean-line-art-direction.md), MONSTERBOUND uses an HD-2D hybrid visual presentation:
- **Characters, NPCs, and Creatures:** In the game they are **3D cel-shaded models that look like clean-line drawings**: strong, readable outlines, vibrant non-washed-out colors, crisp anime cel-shading. **No pixel art.** (Product Owner decision, 2026-12-28; replaces 2D sprites.) Concept art, turnaround sheets and portraits are still 2D drawings in the same style.
- **Environments:** 3D stylized cel-shaded environments with layered depth, cartoon-fantasy lighting/shadows, and controlled Depth of Field (DOF).
- **Color Integrity:** Character colors must remain rich and readable under 3D scene lighting, fog, and tonemapping (both Day and Night).

### 1.1 The two references and what each one decides

| Reference | Decides | Does not decide |
| :--- | :--- | :--- |
| **Character** (`ref_char_aris_primary_v1`) | Drawing quality, linework, shading, face style and proportions of people. Linework, shading and colour of creatures | World rendering |
| **World** (`ref_scene_world_primary_v1`) | Environment shapes, palette, light, depth, and how large characters sit in the scene | Character quality. The small figures in it are early prototype drawings: **do not copy their faces, anatomy or rough edges** |

If the two seem to disagree about a character, the character reference wins.

![MONSTERBOUND Primary World Style Reference](./visual_references/scenes/world_primary_style_reference.jpg)

---

## 2. Primary Character Style Reference (Mandatory Visual Anchor)

The image directly uploaded by the Product Owner is the **PRIMARY CHARACTER STYLE REFERENCE** for MONSTERBOUND and the **current identity reference for Aris**.

![MONSTERBOUND Primary Character Style Reference — Aris](./visual_references/characters/aris_primary_style_reference.jpg)

| Field | Value |
| :--- | :--- |
| **Asset ID** | `ref_char_aris_primary_v1` |
| **Repository Path** | `docs/design/visual_references/characters/aris_primary_style_reference.jpg` |
| **Original File** | PO direct upload (`photo-1.jpg`, preserved byte-for-byte) |
| **Format / Dimensions** | JPEG (`RGB`), `180×392` px, `28,434` bytes |
| **SHA-256** | `51197e324e5046c03cdd58b1e1ec7f08f18346cabf7ed76e26546898e821808f` |
| **Scenario Status** | **Not yet uploaded to Scenario** — manual import required (see [`templates/scenario_import_checklist.md`](./templates/scenario_import_checklist.md)) |

### Reference Image Rules (Non-Negotiable)

1. **Preserve original asset:** Keep `docs/design/visual_references/characters/aris_primary_style_reference.jpg` untouched as an original reference asset. Never search for or substitute another image.
2. **No text-only substitution:** Never rely on a generic text description as a substitute for attaching the actual uploaded image when generating character assets.
3. **Direct visual input in Scenario:** Always pass the actual image (`aris_primary_style_reference.jpg`) as a visual input/reference in Scenario whenever generating character assets.
4. **Manual import transparency:** Because no automated Scenario upload integration is currently connected in this workspace, operators must import the exact preserved file manually using [`templates/scenario_import_checklist.md`](./templates/scenario_import_checklist.md).
5. **Strict honesty:** Never claim that the image has been uploaded to Scenario unless the upload operation has actually executed and succeeded.

---

## 3. What Must Be Learned From the Primary Reference

Every visual element learned from `aris_primary_style_reference.jpg` is strictly separated into **Universal Character Style Rules** (shared across all human characters) and **Aris-Only Identity Traits** (never copied to other characters).

### 3.1 Universal Character Style Rules (Apply to ALL Characters)

- **Overall Vibe:** Youthful and innocent character appearance with warm, approachable adventure energy (adjusted appropriately for character age/role while preserving the same friendly cartoon-fantasy language).
- **Eyes:** Large, expressive anime-inspired eyes with bright specular catchlights and clear emotional readability even at overworld camera distance.
- **Facial Structure:** Rounded, soft facial structure with gentle cheeks, clean minimal nose/mouth lines, and warm approachable expressions.
- **Body Proportions:** Cute **4–5 head** body proportions — slightly stylized head-to-body ratio, sturdy limbs, clear hand/boot silhouettes that read cleanly at overworld camera distance.
- **Shading:** Clean **anime cel-shading** with crisp 2-step light/shadow blocks (no muddy airbrushing, no painterly soft gradients, no desaturated/washed-out midtones).
- **Linework:** **Strong but friendly outline treatment** — confident, clean, dark-toned outer contours and lighter interior detail lines that hold silhouette clarity against 3D cel-shaded environments without looking harsh, sketchy, or overly thin.

#### Measured targets

Read off the reference image by Claude on 2026-12-27, so that different AIs aim at the same numbers. They are approximate because the image is only 392 px tall.

| Property | Target |
| :--- | :--- |
| Height | Aris is about **4 heads** tall (hair tuft excluded). Other people stay within 4–5 heads; children lower, tall adults higher |
| Outer contour | About **0.6–0.8%** of figure height (6–8 px on a 1000 px figure), smooth, closed, almost even in width |
| Interior lines | About half the outer contour, used only for folds, seams, fingers and overlaps |
| Line colour | Warm near-black, about `#1A0E10`. Never pure grey, never coloured glow |
| Shading | One flat base plus one shadow shape. A second, smaller shadow only where forms overlap. Light from the **upper front** |
| Shadow colour | Darker **and** shifted in hue, not base plus black: orange `#FF8C24` → rust `#B54B23`, teal `#15928A` → blue-teal `#006073` |
| Highlights | Few and shaped: soft streaks on hair, one or two catchlights per eye. Matte cloth and leather |
| Face | Head slightly wider than the chin, small rounded chin, eyes set low on the face, dot-like nose, simple mouth, faint blush |
| Hands and feet | Slightly oversized, simple and correct: five readable fingers, chunky shoes |
| Detail | Three to five large colour areas per outfit, with one bright accent. No busy patterns or tiny ornaments |

### 3.2 Aris Identity Reference ONLY (Locked to Aris — Do NOT Copy to Other Characters)

Use these exact visual design markers **exclusively for Aris**:
- **Hair:** Dark navy hair with a prominent **cyan streak** at the front bangs/crown.
- **Eyes:** Warm amber-gold expressive eyes.
- **Scarf:** Flowing **orange scarf** wrapped around the neck with twin tail ends.
- **Outerwear:** **Teal explorer jacket** with light cream rolled cuffs and trim accents.
- **Inner Layer:** **Cream inner shirt** tucked at the waist with a brown belt and gold square buckle.
- **Bottoms:** **Navy trousers** (featuring a light cream geometric knee patch on the right knee).
- **Footwear & Gear:** **Brown boots** (with orange top cuffs and cream soles) and a **brown crossbody satchel** worn across the torso: bag on his right hip, strap over his left shoulder.

**Aris palette (sRGB, sampled from the reference; base / shadow):**

| Part | Base | Shadow |
| :--- | :--- | :--- |
| Hair | `#333F7B` | `#1B2558` |
| Hair streak | `#73ADDF` | `#188CBD` |
| Skin | `#FFD1B2` | `#CC7969` |
| Scarf, boot cuffs | `#FF8C24` | `#B54B23` |
| Jacket | `#15928A` | `#006073` |
| Shirt, cuffs, knee patch | `#F4E9D3` | `#C3BAB3` |
| Trousers | `#31375B` | `#1E264D` |
| Boots | `#A66434` | `#573220` |
| Satchel | `#8F5321` | `#4A332D` |
| Buckle | `#EEB02B` | — |

> **Do NOT reproduce the red-and-white ball in the satchel.** It resembles a Poké Ball, and `CLAUDE.md` forbids copying third-party IP. Draw the satchel closed and empty-looking until the Product Owner approves an original item. This applies even when the image is attached as an identity reference.

> **Colour profile:** `aris_primary_style_reference.jpg` is stored in **Display P3**. Convert it to sRGB before sampling colours, or they come out duller than intended. All values in this file are sRGB.

### 3.3 Strict Separation Rule for Other Characters (NPCs, Rivals, Mentors, Trainers)

> **IMPORTANT:** For any character other than Aris, use `docs/design/visual_references/characters/aris_primary_style_reference.jpg` as a **STYLE REFERENCE ONLY**.
>
> - **DO match:** Line weight & friendly outline treatment, clean anime cel-shading, 4–5 head cute proportions, rounded soft facial geometry, large expressive eye rendering style, color saturation, and clarity.
> - **DO NOT copy:** Aris's face, Aris's hairstyle or dark-navy-with-cyan-streak hair, Aris's orange scarf, teal explorer jacket, cream inner shirt, navy trousers, brown boots, or brown crossbody satchel.

### 3.4 Creatures

- Same hand as the people: same contour weight, line colour, two-step shading and colour strength. A creature beside Aris must look drawn by the same artist.
- Clear silhouette recognizable when filled solid black. One main idea per creature, two or three main colours plus one accent.
- Anatomy may be stylized but must be believable: joints, weight and feet on the ground. Eyes are expressive and suit the animal; do not paste human eyes on it.
- 4–5 heads is a rule for people, not for creatures.
- Must be original. Never base one on a Pokémon or any other existing character.
- `docs/design/cinderkit/` is **pixel art**, which G1 and ADR-0009 exclude. Do not use it as a style reference.

### 3.5 World

- 3D stylized environment with cel shading. Rounded, simple, chunky shapes: tree crowns are clusters of spheres, rocks are smooth with a few flat planes.
- Near objects have a dark ink contour. Distant ones lose the contour and soften slightly with depth. Blur never covers characters or important scenery.
- Clean daylight and saturated colour. Shadows on grass are deep green, not grey or black.
- Characters must stand out: keep the ground behind them simpler and flatter than they are.

| Element | Guide colours (sRGB, sampled from the world reference) |
| :--- | :--- |
| Grass, lit / shadow | `#71B838` / `#1F5229` |
| Tree crown, lit / shadow | `#6ABC40` / `#3B824A` |
| Water, light / deep | `#27C2D6` / `#1FA9D0` |
| Cliff, lit / shadow | `#A0745B` / `#926C61` |
| Tree trunk, shaded | `#33282E` |

### 3.6 Never

Pixel art · painterly or airbrushed rendering · photorealism · glossy plastic 3D look · glow or rim-light effects around figures · sketchy, broken or double lines · pale, greyish colours · seven-head adult proportions · broken anatomy, extra or fused fingers, misaligned eyes · text or watermarks · any existing game's characters, creatures or items.

---

## 4. Character-Generation Workflow & Templates

All character asset generation must use the templates in [`docs/design/templates/`](./templates/README.md):

| Use Case | Required Reference Role | Template |
| :--- | :--- | :--- |
| Generating **Aris** (turnarounds, expressions, portraits) | **Style Reference + Identity Reference** | [`templates/character_generation_aris.md`](./templates/character_generation_aris.md) |
| Generating **any other character** (NPCs, rivals, mentors, townsfolk) | **Style Reference ONLY** (distinct face, hair, outfit) | [`templates/character_generation_other.md`](./templates/character_generation_other.md) |
| Importing the primary reference into **Scenario** | Manual asset upload & verification | [`templates/scenario_import_checklist.md`](./templates/scenario_import_checklist.md) |

### 4.1 Turnaround sheet (needed before a character can walk in the game)

The sheet is the 2D reference from which the 3D model is built (section 4.2). The Product Owner chose 3D models on 2026-12-28; the sheet specification itself is a technical requirement proposed by Claude.

- Three separate full-body views of the same character: **front, exact side, exact back**.
- Same height and scale in all views, feet on one line, nothing cropped or overlapping.
- Neutral standing pose, arms slightly away from the body, legs slightly apart. No waving, no fist.
- Head, body and eyes face the same way in each view. The side view never looks at the camera.
- Same clothes, colours and bag side in every view.
- Plain flat background (or transparent PNG), no ground shadow. Figure at least 2000 px tall where the tool allows.
- Generate the front view first and get it approved. Then attach it when making the other views.

### 4.2 From drawing to 3D model

The model succeeds when a screenshot of it, at the same angle, could be mistaken for the drawing.

- **Outline:** dark contour around the whole silhouette in every direction, same colour and relative weight as section 3.1. At game distance it must stay visible without flickering or swallowing the face.
- **Shading:** flat base plus one hard-edged shadow, using the palette's shadow colours. No smooth gradients, no shiny or plastic material, no realistic skin or cloth texture.
- **Interior lines:** folds, seams and fingers that matter are kept as drawn lines or modelled shapes, not left as blank surfaces.
- **Face:** eyes, brows and mouth are flat, crisp drawn shapes, not modelled bulges. They must read from the front and from three-quarter view, and never slide onto the side of the head.
- **Hair and cloth:** large chunky shapes with clear points, like the reference. No strands.
- **Shape:** matches the front, side and back drawings in proportions and silhouette.
- **Light:** colours stay strong by day and by night. Check both in the real game scene.
- **Facing:** head, body and eyes follow the direction of movement and never turn back to the camera.

People and creatures use the same outline and shading treatment, so nobody looks like they came from another game. Sample 2D sprites made before this decision are not a target.

---

## 5. Quality & Review Gate

Before any generated character asset is accepted into MONSTERBOUND:
1. Confirm `aris_primary_style_reference.jpg` was attached as an actual visual input (not replaced with another image or text-only prompt).
2. Confirm **4–5 head proportions**, **large expressive eyes**, **rounded soft facial structure**, **clean anime cel-shading**, and **strong but friendly outlines**.
3. If the character is **Aris**, verify all locked identity traits (navy hair + cyan streak, orange scarf, teal explorer jacket, cream inner shirt, navy trousers, brown boots, crossbody satchel).
4. If the character is **NOT Aris**, verify **zero leakage** of Aris's face, hairstyle, cyan streak, scarf, jacket, or satchel.
5. Verify silhouette readability and color vibrancy against 3D cel-shaded Day/Night scenes (per ADR-0009).
6. Put the new image **next to the character reference at the same height**. Line weight, shading, face style and colour strength must look like one artist's work.
7. Check anatomy at full size: hands, eyes, joints, feet.
8. Confirm there is no Poké Ball-like item or other third-party design.
9. For creatures, check section 3.4 in place of items 2–4. For environments, check section 3.5 against the world reference.
10. For 3D models, compare front, side and back renders with the turnaround sheet at the same height, then check section 4.2 by day and night at game camera distance.
11. The Product Owner gives final approval. Passing this list does not make an asset official.

---

## 6. Copy-Paste Block for Any Image AI

For AIs that cannot read this repository (Gemini, ChatGPT, Scenario and others). Attach both reference images, paste the block, and fill in the last lines.

```text
You are drawing art for one original game. Every image must look like it was drawn by the same artist.

IMAGE A (boy with orange scarf) = the style standard for characters and creatures: linework, shading, face style, colour.
IMAGE B (lakeside meadow) = the style standard for the world: shapes, palette, light, depth. Do not copy the small figures in it.

STYLE
- Clean 2D anime cartoon-fantasy drawing (it will be the reference for a cel-shaded 3D model). Not pixel art, not painterly, not realistic, not glossy 3D.
- Smooth, closed, warm near-black outlines (#1A0E10), about 0.7% of the figure's height. Interior lines half as thick and few.
- Flat cel shading: one base colour plus one crisp shadow shape, light from the upper front. Shadows shift in hue (orange to rust, teal to blue-teal), never just greyer.
- Strong, clear, saturated colours. Never pale or washed out.
- People: 4 to 5 heads tall, rounded soft face, large expressive eyes, tiny nose, simple mouth, slightly large hands and shoes. Correct anatomy, five fingers.
- Outfits: three to five large colour areas and one bright accent. No busy detail.
- Creatures: same lines, shading and colours as the people, clear silhouette, believable anatomy, fully original.
- World: rounded chunky cel-shaded 3D shapes, ink outlines on near objects, softer distance, deep green shadows on grass.

NEVER
- The red-and-white ball in Image A's bag, or anything resembling Pokemon or another existing game.
- Text, watermark, glow around figures, sketchy lines, cropped feet.

IF THE CHARACTER IS THE HERO, ARIS: keep the exact identity in Image A: navy hair with a cyan streak, amber eyes, orange scarf, teal jacket with cream cuffs, cream shirt, brown belt with gold buckle, navy trousers with a cream patch on his right knee, brown boots with orange cuffs, brown satchel on his right hip with the strap over his left shoulder. The satchel is closed.
IF IT IS ANYONE ELSE: use Image A for style only. Give them a different face, hair and outfit. No navy hair with a cyan streak, orange scarf, teal jacket or brown satchel.

DRAW: [who or what]
VIEW AND POSE: [for in-game use: front view, neutral standing pose, arms slightly away from the body]
BACKGROUND: [plain flat light grey, no shadow]
```
