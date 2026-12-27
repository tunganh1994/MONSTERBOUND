# Character Generation Template — Aris (Style + Identity Reference)

- **Target Character:** Aris (Protagonist)
- **Primary Visual Reference (REQUIRED):** `docs/design/visual_references/characters/aris_primary_style_reference.jpg` (`ref_char_aris_primary_v1`)
- **Reference Role:** **STYLE REFERENCE + IDENTITY REFERENCE**
- **Style Authority:** [`../STYLE_BIBLE.md`](../STYLE_BIBLE.md) · [ADR-0009](../../decisions/ADR/0009-clean-line-art-direction.md)

---

## 1. Mandatory Visual Input Setup (Scenario)

> **Do NOT run this template as text-only.** Attach the exact preserved PO image before generating:
> `docs/design/visual_references/characters/aris_primary_style_reference.jpg`

- **Scenario Reference Mode:** Use both **Style Reference** and **Character / Subject Reference** (or Image-to-Image / IP-Adapter Identity + Style weight) pointing directly to the manually imported `aris_primary_style_reference.jpg` asset.
- **Reference Status Prerequisite:** Confirm `aris_primary_style_reference.jpg` has been manually uploaded into your Scenario workspace (see [`scenario_import_checklist.md`](./scenario_import_checklist.md)). Do not assume it is already present.

---

## 2. Prompt Template (Fill Bracketed Fields)

### Positive Prompt
```text
2D cartoon fantasy game character asset of Aris, matching the exact art style and character identity of the attached primary reference image (aris_primary_style_reference.jpg).
[ASSET_TYPE: e.g., full-body turnaround sheet / front-facing standing sprite / dialogue bust portrait / 4-direction overworld sprite]
[POSE_AND_EXPRESSION: e.g., confident friendly battle-ready stance, warm smile / curious expression]

Style & Proportions (locked to reference):
- Youthful, innocent, approachable appearance
- Cute 4-5 head body proportions
- Rounded, soft facial structure with large expressive amber-gold eyes
- Clean anime cel-shading with rich, vibrant, non-washed-out colors
- Strong, crisp, friendly dark outlines

Locked Identity Traits for Aris (must preserve exactly):
- Dark navy hair with a distinct cyan streak in the front bangs
- Flowing orange scarf around the neck
- Teal explorer jacket with cream cuffs
- Cream inner shirt with brown belt and gold buckle
- Navy trousers (with cream knee patch on right leg)
- Brown boots with orange cuffs and brown crossbody satchel, closed, on his right hip (do NOT draw the red-and-white ball seen in the reference)

Technical Presentation:
- [BACKGROUND: e.g., clean solid chroma background for clean alpha cutout / transparent background]
- Consistent line weight, no painterly blur, no pixel art, no 3D render look
```

### Negative Prompt
```text
pixel art, 8-bit, 16-bit, realistic, 3D render, semi-realistic, harsh angular anime face, tall 7-head adult proportions, washed-out colors, muddy airbrush shading, sketchy messy lines, missing cyan hair streak, wrong scarf color, wrong jacket color, missing crossbody satchel, red and white ball, Poke Ball, item sticking out of the bag, extra limbs, cropped boots, text, watermark, UI elements
```

---

## 3. Post-Generation Review Checklist (Aris)

- [ ] Generated using the **actual** `aris_primary_style_reference.jpg` image as visual input (not text-only or a substituted image).
- [ ] Matches youthful, innocent look, rounded soft face, large expressive eyes, and 4–5 head proportions.
- [ ] Clean anime cel-shading + strong, friendly outlines + vibrant non-washed-out colors.
- [ ] All Aris identity markers preserved accurately:
  - [ ] Dark navy hair with cyan streak
  - [ ] Orange scarf
  - [ ] Teal explorer jacket
  - [ ] Cream inner shirt
  - [ ] Navy trousers
  - [ ] Brown boots + crossbody satchel
- [ ] No red-and-white ball in or on the satchel (see `STYLE_BIBLE.md` section 3.2).
- [ ] Silhouette reads cleanly at game camera distance against 3D cel-shaded scenes.
