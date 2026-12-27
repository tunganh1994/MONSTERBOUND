# MONSTERBOUND — STYLE BIBLE

- **Status:** Active (PO Update, 2026-12-27)
- **Authority:** Explicit Product Owner Direction (2026-12-27), [ADR-0009](../decisions/ADR/0009-clean-line-art-direction.md), [GDD.md](./GDD.md)
- **Primary Character Style Reference:** [`visual_references/characters/aris_primary_style_reference.jpg`](./visual_references/characters/aris_primary_style_reference.jpg) (`ref_char_aris_primary_v1`)

---

## 1. Core Art Direction Overview

Per [ADR-0009](../decisions/ADR/0009-clean-line-art-direction.md), MONSTERBOUND uses an HD-2D hybrid visual presentation:
- **Characters, NPCs, and Creatures:** Clean-line 2D sprites with strong, readable outlines, vibrant non-washed-out colors, and crisp anime cel-shading. **No pixel art.**
- **Environments:** 3D stylized cel-shaded environments with layered depth, cartoon-fantasy lighting/shadows, and controlled Depth of Field (DOF).
- **Color Integrity:** Character colors must remain rich and readable under 3D scene lighting, fog, and tonemapping (both Day and Night).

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
- **Body Proportions:** Cute **4–5 head** body proportions — slightly stylized head-to-body ratio, sturdy limbs, clear hand/boot silhouettes that read cleanly as 2D sprites in a 3D world.
- **Shading:** Clean **anime cel-shading** with crisp 2-step light/shadow blocks (no muddy airbrushing, no painterly soft gradients, no desaturated/washed-out midtones).
- **Linework:** **Strong but friendly outline treatment** — confident, clean, dark-toned outer contours and lighter interior detail lines that hold silhouette clarity against 3D cel-shaded environments without looking harsh, sketchy, or overly thin.

### 3.2 Aris Identity Reference ONLY (Locked to Aris — Do NOT Copy to Other Characters)

Use these exact visual design markers **exclusively for Aris**:
- **Hair:** Dark navy hair with a prominent **cyan streak** at the front bangs/crown.
- **Eyes:** Warm amber-gold expressive eyes.
- **Scarf:** Flowing **orange scarf** wrapped around the neck with twin tail ends.
- **Outerwear:** **Teal explorer jacket** with light cream rolled cuffs and trim accents.
- **Inner Layer:** **Cream inner shirt** tucked at the waist with a brown belt and gold square buckle.
- **Bottoms:** **Navy trousers** (featuring a light cream geometric knee patch on the right knee).
- **Footwear & Gear:** **Brown boots** (with orange top cuffs and cream soles) and a **brown crossbody satchel** worn across the torso.

### 3.3 Strict Separation Rule for Other Characters (NPCs, Rivals, Mentors, Trainers)

> **IMPORTANT:** For any character other than Aris, use `docs/design/visual_references/characters/aris_primary_style_reference.jpg` as a **STYLE REFERENCE ONLY**.
>
> - **DO match:** Line weight & friendly outline treatment, clean anime cel-shading, 4–5 head cute proportions, rounded soft facial geometry, large expressive eye rendering style, color saturation, and clarity.
> - **DO NOT copy:** Aris's face, Aris's hairstyle or dark-navy-with-cyan-streak hair, Aris's orange scarf, teal explorer jacket, cream inner shirt, navy trousers, brown boots, or brown crossbody satchel.

---

## 4. Character-Generation Workflow & Templates

All character asset generation must use the templates in [`docs/design/templates/`](./templates/README.md):

| Use Case | Required Reference Role | Template |
| :--- | :--- | :--- |
| Generating **Aris** (turnarounds, expressions, portraits, sprite poses) | **Style Reference + Identity Reference** | [`templates/character_generation_aris.md`](./templates/character_generation_aris.md) |
| Generating **any other character** (NPCs, rivals, mentors, townsfolk) | **Style Reference ONLY** (distinct face, hair, outfit) | [`templates/character_generation_other.md`](./templates/character_generation_other.md) |
| Importing the primary reference into **Scenario** | Manual asset upload & verification | [`templates/scenario_import_checklist.md`](./templates/scenario_import_checklist.md) |

---

## 5. Quality & Review Gate

Before any generated character asset is accepted into MONSTERBOUND:
1. Confirm `aris_primary_style_reference.jpg` was attached as an actual visual input (not replaced with another image or text-only prompt).
2. Confirm **4–5 head proportions**, **large expressive eyes**, **rounded soft facial structure**, **clean anime cel-shading**, and **strong but friendly outlines**.
3. If the character is **Aris**, verify all locked identity traits (navy hair + cyan streak, orange scarf, teal explorer jacket, cream inner shirt, navy trousers, brown boots, crossbody satchel).
4. If the character is **NOT Aris**, verify **zero leakage** of Aris's face, hairstyle, cyan streak, scarf, jacket, or satchel.
5. Verify silhouette readability and color vibrancy against 3D cel-shaded Day/Night scenes (per ADR-0009).
