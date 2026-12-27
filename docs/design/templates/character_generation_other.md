# Character Generation Template — Other Characters (Style Reference ONLY)

- **Target Character:** `[CHARACTER_NAME]` (NPC / Rival / Mentor / Townsfolk / Trainer — **NOT Aris**)
- **Primary Visual Reference (REQUIRED):** `docs/design/visual_references/characters/aris_primary_style_reference.jpg` (`ref_char_aris_primary_v1`)
- **Reference Role:** **STYLE REFERENCE ONLY** (Do **NOT** copy Aris's face, hairstyle, or outfit!)
- **Style Authority:** [`../STYLE_BIBLE.md`](../STYLE_BIBLE.md) · [ADR-0009](../../decisions/ADR/0009-clean-line-art-direction.md)

---

## 1. Mandatory Visual Input Setup (Scenario)

> **Do NOT run this template as text-only.** Attach the exact preserved PO image as a **Style Reference ONLY**:
> `docs/design/visual_references/characters/aris_primary_style_reference.jpg`

- **Scenario Reference Mode:** Attach `aris_primary_style_reference.jpg` **exclusively in the Style Reference slot** (do **NOT** put it in the Character/Face/Identity Reference slot). Keep style transfer focused on linework, cel-shading, proportions, and color vibrancy so Aris's face, hair, and costume do not bleed into the new character.
- **Reference Status Prerequisite:** Confirm `aris_primary_style_reference.jpg` has been manually uploaded into your Scenario workspace (see [`scenario_import_checklist.md`](./scenario_import_checklist.md)).

---

## 2. Character Identity Sheet (Complete Before Generating)

Fill in completely original traits that are visually distinct from Aris:

- **Name & Role:** `[CHARACTER_NAME — e.g., Rival / Village Herbalist / Guild Scout]`
- **Age & Personality Vibe:** `[e.g., energetic teen rival / warm cheerful mentor]`
- **Face & Eye Color (Distinct from Aris):** `[e.g., bright emerald eyes, freckles, playful smirk — keep soft rounded facial style]`
- **Hairstyle & Hair Color (NO dark navy + cyan streak):** `[e.g., chestnut-brown messy bob / warm ginger twin braids]`
- **Signature Outfit & Palette (NO orange scarf, NO teal explorer jacket, NO brown crossbody satchel):**
  - Top/Outerwear: `[e.g., burgundy vest over off-white tunic]`
  - Bottoms: `[e.g., olive cargo shorts / charcoal pleated skirt]`
  - Footwear: `[e.g., tan laced field shoes]`
  - Unique Accessories: `[e.g., brass goggles on forehead, woven herb pouch at waist]`

---

## 3. Prompt Template (Fill Bracketed Fields)

### Positive Prompt
```text
2D cartoon fantasy game character asset of [CHARACTER_NAME], an original character strictly matching ONLY the visual art style of the attached style reference image (aris_primary_style_reference.jpg), with a completely distinct face, hairstyle, and outfit.
[ASSET_TYPE: e.g., full-body character concept / front-facing standing sprite / dialogue portrait]
[POSE_AND_EXPRESSION: e.g., friendly waving pose / determined rival stance]

Style Rules (matched from primary style reference):
- Youthful, approachable cartoon-fantasy appeal
- Cute 4-5 head body proportions
- Rounded, soft facial structure with large expressive eyes
- Clean anime cel-shading with vibrant, non-washed-out colors
- Strong, clean, friendly dark outlines

Original Character Identity (unique to [CHARACTER_NAME]):
- Face & Eyes: [DISTINCT_FACE_AND_EYE_COLOR]
- Hair: [DISTINCT_HAIRSTYLE_AND_COLOR]
- Outfit: [DISTINCT_TOP_AND_OUTERWEAR], [DISTINCT_BOTTOMS], [DISTINCT_FOOTWEAR]
- Accessories: [DISTINCT_ACCESSORIES]

Technical Presentation:
- [BACKGROUND: e.g., clean flat chroma background for alpha cutout / transparent background]
- Consistent line weight, clean cel-shading, no pixel art, no 3D render look
```

### Negative Prompt (Anti-Clone Guardrails)
```text
copy of Aris, identical face to reference, dark navy hair, cyan hair streak, blue hair streak, orange scarf, teal explorer jacket, cream inner shirt with brown belt, navy trousers with knee patch, brown boots with orange cuffs, brown crossbody satchel, pixel art, 8-bit, 16-bit, realistic, 3D render, tall 7-head adult proportions, harsh thin sketchy outlines, muddy airbrush shading, washed-out colors, text, watermark
```

---

## 4. Post-Generation Review Checklist (Non-Aris Characters)

- [ ] Generated using the **actual** `aris_primary_style_reference.jpg` attached as **STYLE REFERENCE ONLY**.
- [ ] Matches MONSTERBOUND visual style: 4–5 head cute proportions, rounded soft face, large expressive eyes, clean anime cel-shading, strong friendly outlines.
- [ ] **Anti-Clone Check (ALL must pass):**
  - [ ] Face is clearly distinct from Aris (does not look like Aris in different clothes).
  - [ ] Hairstyle and hair color do **NOT** copy Aris's dark navy hair or cyan streak.
  - [ ] Outfit does **NOT** reuse Aris's orange scarf, teal explorer jacket, cream inner shirt, navy trousers, brown boots, or brown crossbody satchel.
- [ ] Colors remain rich and readable against 3D cel-shaded environments (ADR-0009).
