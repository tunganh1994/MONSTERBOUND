# MONSTERBOUND — Visual Style Guide

- **Status:** Authoritative. Written from the Product Owner's task of 2026-12-28; awaiting Product Owner review.
- **Owner:** Product Owner. Only the Product Owner may change the visual direction.
- **Applies to:** Claude, Antigravity, every other AI tool, and every human contributor.
- **Related decisions:** [ADR-0009](../decisions/ADR/0009-clean-line-art-direction.md), [ADR-0010](../decisions/ADR/0010-3d-cel-shaded-characters.md), Decision Register G1, G9–G15, G17.

> **This document is the SINGLE SOURCE OF TRUTH for the visual direction of MONSTERBOUND.**
> Read it before creating, prompting for, modelling or reviewing any art. Other documents link here and must not redefine the style. If another document disagrees with this one, follow this one and report the conflict to the Product Owner.

In this guide, **Required** comes from the Product Owner. **Observed** was read off the two reference images. **Working target** is a number proposed by Claude so that different tools aim at the same result; the Product Owner may adjust it.

---

## 1. Official visual references

| | Reference A — Environment | Reference B — Character |
| :--- | :--- | :--- |
| **Asset ID** | `ref_scene_world_primary_v1` | `ref_char_aris_primary_v1` |
| **File** | [`world_primary_style_reference.jpg`](../design/visual_references/scenes/world_primary_style_reference.jpg) | [`aris_primary_style_reference.jpg`](../design/visual_references/characters/aris_primary_style_reference.jpg) |
| **Size** | 1280×588 px | 180×392 px (low resolution) |
| **Defines** | The environment, palette, light, depth and camera composition | The characters: proportions, face, linework, shading and finish |
| **Does not define** | Character quality or proportions | Environment geometry |

Both files stay in `docs/design/visual_references/` because the Product Owner asked for the character reference to be kept there untouched. Checksums are in its [README](../design/visual_references/README.md).

### 1.1 Reference A — what it shows

![Reference A](../design/visual_references/scenes/world_primary_style_reference.jpg)

- **Subject:** a green valley with a lake, a waterfall on a brown cliff, trees, rocks, grass, flowers and lamps, seen from a wide, slightly high camera.
- **Geometry:** rounded and exaggerated. Tree crowns are clusters of large spheres on short, thick trunks. Rocks are smooth lumps with a few flat planes and moss on top.
- **Colour:** vibrant greens, bright turquoise water with white dashes, warm brown cliff.
- **Rendering:** clean cel-shaded regions. Near trees, rocks and lamps have dark contours. The far forest has none and is softened slightly.
- **Light:** bright daylight. Shadows on grass are deep green and easy to read.
- **Depth:** open meadow in front, characters and trees in the middle, lake, forest and waterfall behind.
- **Mood:** inviting, colourful, adventurous.

### 1.2 Reference B — what it shows

![Reference B](../design/visual_references/characters/aris_primary_style_reference.jpg)

- **Subject:** full-body young adventurer in a confident, friendly pose.
- **Proportions:** about 4 heads tall without the hair tuft; large head, compact torso, slightly short and rounded limbs, large hands and boots.
- **Face:** rounded and youthful, large amber eyes with catchlights, tiny nose, simple open smile, faint blush.
- **Hair:** a few large pointed masses with a recognizable outline.
- **Rendering:** clean dark contours, flat colour regions with clear shadow shapes, a few controlled highlights.
- **Clothing:** simple, readable shapes in a small number of strong colours; accessories stay recognizable.

### 1.3 Exceptions: do not copy these parts

1. **The red-and-white ball in the satchel of Reference B.** It resembles a Poké Ball and conflicts with STYLE-11. Draw the satchel closed until the Product Owner approves an original item.
2. **The small people and creatures in Reference A.** They are early 2D prototype figures. Do not copy their faces, anatomy or rough edges; Reference B decides how characters look.
3. **Compression artefacts and jagged edges** in either image are not style.

---

## 2. Global art direction

**Official style name:** MONSTERBOUND – Cute Stylized Anime Fantasy + 3D Cel-Shaded Environment.

Environment and characters are constructed differently but share one visual language.

| | Environment | Characters |
| :--- | :--- | :--- |
| **Construction** | Stylized 3D fantasy, rounded geometry, cartoon-like materials | Cute anime-inspired proportions, strong silhouette, youthful and expressive |
| **Rendering** | Cel shading, controlled outlines | Cel shading, clean outlines |

Do not force the environment to use character proportions, or characters to use environmental geometry. **Unify them through:**

| Shared element | How it is unified |
| :--- | :--- |
| Colour language | Clear, vibrant, balanced hues. Shadows shift in hue rather than turning grey |
| Outline treatment | Same warm near-black colour and comparable thickness at the same distance |
| Cel shading | Same number of steps and similar edge hardness |
| Lighting | Same light direction, colour and time of day on both |
| Material response | Matte. No realistic reflections on people, plants or rocks |
| Shape language | Rounded, chunky, simple, slightly exaggerated |
| Detail density | A few large readable shapes. The ground behind characters stays simpler than the characters |

In the game, people and creatures are **3D cel-shaded models** (ADR-0010). Concept art, view sheets and portraits are 2D drawings in the same style and serve as references for those models.

**Never:** photorealism · pixel art · low-poly minimalism · realistic or mature anime · full chibi · painterly or airbrushed rendering · glossy plastic 3D · glow around figures · sketchy or broken lines · pale, greyish colour.

---

## 3. Mandatory style rules

### STYLE-01: Global Visual Identity
**Required.** All regions and assets follow the same global art direction. A region may have its own palette, plants and architecture, never its own rendering style.

### STYLE-02: Reference Separation
**Required.** Reference A is the environment reference. Reference B is the character reference. Never confuse their roles.
- For Aris, Reference B gives both style and identity. For every other character it gives **style only**.

### STYLE-03: Character Proportions
**Required.** About 4–5 heads in total height by default. Individual characters may vary slightly within the cute, youthful design language.
- **Observed:** Aris is about 4 heads tall.
- This applies to people. Creatures have their own proportions; see section 4.4.

### STYLE-04: Outline Consistency
**Required.** Clear, controlled outlines. No inconsistent thickness between characters and environments. Outlines must not disappear under normal gameplay lighting.
- **Working target:** outer contour about 0.6–0.8% of figure height in character art; interior lines about half of that and few. Colour about `#1A0E10`.
- **Observed:** in Reference A, distant scenery has no contour. Outlines may fade with distance in the background only, by the same rule for all objects. Characters and nearby objects in the gameplay area always keep theirs.

### STYLE-05: Cel-Shading Consistency
**Required.** Clear separation between base colour, shadow region and highlight. No photorealistic PBR rendering.
- **Working target:** one base, one shadow shape, and a smaller second shadow only where forms overlap. Edges are crisp. Highlights are few; a slightly soft edge is acceptable on hair and cheeks only, as in Reference B.
- Shadow colours shift in hue, for example orange `#FF8C24` to rust `#B54B23`.

### STYLE-06: Color Consistency
**Required.** Vibrant, balanced colours. Avoid excessive saturation that makes the scene visually noisy. Preserve character colour identity in daylight and at night.
- **Working target:** three to five large colour areas per character with one bright accent. Large ground areas stay calm so that characters stand out.
- Colours must also not look pale or washed out (Decision Register G1).
- At night, light may tint a character, but hair, clothing and accent colours must remain recognizable.

Environment guide colours (**observed** in Reference A, sRGB):

| Element | Lit | Shadow or deep |
| :--- | :--- | :--- |
| Grass | `#71B838` | `#1F5229` |
| Tree crown | `#6ABC40` | `#3B824A` |
| Water | `#27C2D6` | `#1FA9D0` |
| Cliff | `#A0745B` | `#926C61` |

Character palettes are kept per character in the [registry](CHARACTER_ASSET_REGISTRY.md).

### STYLE-07: Camera Composition
**Required.** A relatively wide gameplay view. Characters must not occupy an excessively large part of the screen and must remain recognizable at gameplay distance.
- **Current approved prototype camera (G13):** 22° downward angle, main character about 15% of screen height. Landscape orientation.

### STYLE-08: Lighting Consistency
**Required.** Character lighting visually matches environmental lighting. Shadows are readable and stylized. Avoid excessive depth of field.
- Depth of field may soften the far background slightly. It must never blur characters or important scenery. The approved prototype setting is LOW (G13).
- Shadows are coloured, not black.

### STYLE-09: Identity Preservation
**Required.** Once a character is approved, preserve their face, hair, eye colour, clothing, accessories, body proportions and signature colours. Do not redesign an approved character without explicit Product Owner approval.

### STYLE-10: Cross-Tool Consistency
**Required.** Claude, Antigravity and any future art-generation tool must follow this document. No tool may independently redefine the visual direction.
- Claude is pointed here by `CLAUDE.md`, Antigravity by `AGENTS.md`, both in the repository root.
- Tools that cannot read the repository receive both reference images and the block in [PROMPT_TEMPLATES.md](PROMPT_TEMPLATES.md).

### STYLE-11: Original Intellectual Property
**Required.** All characters, creatures, environments and assets are original. Do not reproduce copyrighted characters, logos, costumes, maps or other franchise-specific designs. See the exception in section 1.3.

### STYLE-12: Asset Readability
**Required.** All characters and important objects remain recognizable at gameplay camera distance.
- **Check:** view the asset at 15% of screen height, then as a solid black silhouette. It must still be identifiable.

---

## 4. Character production standard

### 4.1 Required for every character

1. Character ID (`CHAR-001`, `CHAR-002`, `CHAR-003`, …)
2. English character name
3. Role
4. Region
5. Identity reference
6. Full-body front view
7. Three-quarter view
8. Side view
9. Back view
10. Expression sheet
11. Outfit and accessory sheet
12. Color palette
13. Asset metadata
14. Approval status

IDs are stable and never reused. Use English names and filenames. Never identify a character only by an image filename. Records are kept in [CHARACTER_ASSET_REGISTRY.md](CHARACTER_ASSET_REGISTRY.md); filenames follow [ASSET_NAMING_CONVENTION.md](ASSET_NAMING_CONVENTION.md).

### 4.2 View sheets (working target)

- Separate full-body images for front, three-quarter, exact side and exact back.
- Same height and scale, feet on one line, nothing cropped.
- Neutral standing pose, arms slightly away from the body, legs slightly apart.
- Head, body and eyes face the same way. The side view does not look at the camera.
- Same clothes, colours and accessory side in every view.
- Plain background, no ground shadow, figure at least 2000 px tall where the tool allows.
- Approve the front view first, then use it as input for the others.

### 4.3 From drawing to 3D model

The goal: a screenshot of the model, at the same angle, could be mistaken for the drawing.

- Contour visible around the whole silhouette from every direction.
- Eyes, brows and mouth are flat, crisp shapes that read from the front and three-quarter view.
- Hair and cloth are large chunky shapes, not strands or fine folds. Important folds and seams are kept.
- Proportions and silhouette match the approved views.
- Head, body and eyes follow the direction of movement (TDD section 7.1).

### 4.4 Creatures

- Same outline, shading, colour and detail density as people, so that both look made by one artist.
- Clear silhouette, one main idea, two or three main colours plus an accent.
- Stylized but believable anatomy. Never based on a Pokémon or any other existing creature.

---

## 5. Environment production standard

### 5.1 Required for every environment asset

- Asset ID
- English name
- Region assignment
- Environment category
- Reference image
- Color palette
- Geometry style
- Material style
- Lighting conditions
- Approval status

### 5.2 Consistency by category

Rows marked * do not appear in Reference A. They extend its shape language and need Product Owner review when first designed.

| Category | Keep consistent |
| :--- | :--- |
| Trees | Clusters of large rounded leaf masses, short thick trunk, dark contour when near |
| Grass | Short stylized tufts over calm flat green areas |
| Flowers | Small simple blossoms, sparse, in a few clear colours |
| Rocks | Smooth simplified lumps, clear silhouette, few planes, optional moss |
| Water | Bright turquoise, flat colour bands, simple white dashes, no realistic reflections |
| Buildings * | Rounded, slightly exaggerated shapes, few large details, same contours |
| Roads * | Broad simple shapes with soft edges, calmer than the characters standing on them |
| Props | Chunky, readable from gameplay distance, like the lamps in Reference A |
| Background | Simplified shapes and colour, slightly softened, outlines may fade |

---

## 6. Technical implementation notes

These are considerations, not decisions. The visual requirements in sections 1–5 stay the same whichever technique is chosen. Concept images are not production-ready game assets. The game targets Godot 4.x; renderer and technique choices belong to the ADRs and the TDD.

| Topic | Considerations |
| :--- | :--- |
| Toon/cel shaders | Share one lighting ramp between characters and environment. Check that fog and tonemapping do not wash out colours |
| Outline rendering | Candidates include an expanded back-face shell or a screen-space pass. Compare stability, thickness at distance, flicker and cost on the phone. Not chosen yet |
| Stylized materials | Matte, few textures, flat colour. Avoid realistic roughness and metal response |
| Shadow rendering | Shadow edge and tint must match the cel style. In the prototype, the two renderers added shadowed lights with different brightness, so compare both |
| Character readability | Test at the G13 camera, by day and by night, with depth of field on |
| Mobile performance | 3D characters have not been measured on the phone yet (G15). If the style cannot be reached on Android, report options and trade-offs; never lower the standard silently (G10) |
| Day/night lighting | Reference A shows daylight only. There is no approved night reference in this guide yet |

---

## 7. Review checklist for every asset

- [ ] Correct reference used: A for environment, B for characters.
- [ ] Placed beside the reference, it looks like the same game.
- [ ] Outlines are visible, clean and consistent.
- [ ] Base, shadow and highlight are clearly separated.
- [ ] Colours are vibrant and balanced, neither noisy nor pale, by day and by night.
- [ ] People are about 4–5 heads tall with correct hands, eyes and joints.
- [ ] Approved identity is unchanged (STYLE-09); other characters do not borrow Aris's face, hair or outfit.
- [ ] Recognizable at gameplay camera distance.
- [ ] Original. No Poké Ball-like item or other franchise design.
- [ ] Has an ID, a registry entry and a correct filename.
- [ ] Approved by the Product Owner. Passing this list is not approval.

## 8. Document map

| Document | Purpose |
| :--- | :--- |
| **This guide** | All visual rules |
| [STYLE_BIBLE.md](STYLE_BIBLE.md) | Short entry page that links here |
| [ASSET_NAMING_CONVENTION.md](ASSET_NAMING_CONVENTION.md) | IDs and filenames |
| [PROMPT_TEMPLATES.md](PROMPT_TEMPLATES.md) | Ready-to-paste prompts for image tools |
| [CHARACTER_ASSET_REGISTRY.md](CHARACTER_ASSET_REGISTRY.md) | Character records, palettes and approval status |
