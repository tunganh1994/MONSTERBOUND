# Character Asset Registry

One record per character. Visual rules are in [MONSTERBOUND_VISUAL_STYLE_GUIDE.md](MONSTERBOUND_VISUAL_STYLE_GUIDE.md); filenames follow [ASSET_NAMING_CONVENTION.md](ASSET_NAMING_CONVENTION.md).

**Status values** match `metadata.json`: `draft` · `in_review` · `approved` · `rejected` · `retired`. Only the Product Owner's explicit decision sets `approved`. Single items not made yet are `missing`.

## Overview

| ID | Name | Category | Region | Description | Status | Folder |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| CHAR-001 | ARIS (provisional name) | character | region_01 | Main character, a young adventurer | approved | [`assets/art/characters/region_01/CHAR-001_ARIS/`](../../assets/art/characters/region_01/CHAR-001_ARIS/metadata.json) |
| CHAR-002 | PROFESSOR_VANCE | character | not decided | Professor, a researcher and explorer | approved for the standing and talking animation only (G28) | waits for the region; see [below](#char-002--professor_vance) |

## CHAR-001 — ARIS

| # | Item | Status | File or note |
| :--- | :--- | :--- | :--- |
| 1–4 | ID, name, role, region | approved | See overview. The region comes from the Product Owner's folder example |
| 5 | Identity reference | supplied by Product Owner | The v01 sheets below were made from [`MASTER_CHARACTER_REFERENCE_v01.png`](references/archive/MASTER_CHARACTER_REFERENCE_v01.png). New drawings also use the current [`MASTER_CHARACTER_REFERENCE.png`](references/MASTER_CHARACTER_REFERENCE.png) for body shape |
| 6 | Full-body front view | approved | [`CHAR-001_ARIS_front_v01.png`](../../assets/art/characters/region_01/CHAR-001_ARIS/approved/CHAR-001_ARIS_front_v01.png) (`832×1248` PNG; approved by Product Owner 2026-12-28) |
| 7 | Three-quarter view | approved | [`CHAR-001_ARIS_three_quarter_v01.png`](../../assets/art/characters/region_01/CHAR-001_ARIS/approved/CHAR-001_ARIS_three_quarter_v01.png) (`832×1248` PNG; approved by Product Owner 2026-12-28) |
| 8 | Side view | approved | [`CHAR-001_ARIS_side_v01.png`](../../assets/art/characters/region_01/CHAR-001_ARIS/approved/CHAR-001_ARIS_side_v01.png) (`832×1248` PNG; exact right-facing profile, approved by Product Owner 2026-12-28) |
| 9 | Back view | approved | [`CHAR-001_ARIS_back_v01.png`](../../assets/art/characters/region_01/CHAR-001_ARIS/approved/CHAR-001_ARIS_back_v01.png) (`832×1248` PNG; exact 180° back view, approved by Product Owner 2026-12-28) |
| 10 | Expression sheet | approved | [`CHAR-001_ARIS_expressions_v01.png`](../../assets/art/characters/region_01/CHAR-001_ARIS/approved/CHAR-001_ARIS_expressions_v01.png) (`1248×832` PNG; 6 expressions, approved by Product Owner 2026-12-28) |
| 11 | Outfit and accessory sheet | approved | [`CHAR-001_ARIS_outfit_v01.png`](../../assets/art/characters/region_01/CHAR-001_ARIS/approved/CHAR-001_ARIS_outfit_v01.png) (`1248×832` PNG; 6 isolated pieces, satchel closed, approved by Product Owner 2026-12-28) |
| 12 | Color palette | approved | Below |
| 13 | Asset metadata | approved | [`metadata.json`](../../assets/art/characters/region_01/CHAR-001_ARIS/metadata.json) |
| 14 | Approval status | approved | Complete 2D character reference package (6 sheets) approved by Product Owner 2026-12-28; characters are 2D sprites only (G23, G29) |
| 15 | Views with the new proportions (about 2.5 heads, G25) | missing | Front first, by ChatGPT (C19); three-quarter, back, right and left by Antigravity after the front is approved. [Draft brief](../handoffs/ARIS-2D-001/antigravity_brief.md), not assigned. The approved walk sheet (row 16) does not need them |
| 16 | Idle and walk sheet, four directions | approved | [`CHAR-001_ARIS_walk_sheet_v01.png`](../../assets/art/characters/region_01/CHAR-001_ARIS/approved/CHAR-001_ARIS_walk_sheet_v01.png) with its JSON (40 cells of `384×704`; approved by Product Owner 2026-12-29, G28). The game loads the same file from `assets/characters/aris/` |

> **Proportions:** the approved v01 sheets show Aris about 4 heads tall. They stay approved for his face, hair, clothing, accessories and colours. New drawings use about 2.5 heads ([guide, section 1.4](MONSTERBOUND_VISUAL_STYLE_GUIDE.md#14-reference-b-and-the-approved-aris-sheets)).

### Identity traits (Aris only)

- Dark navy hair with a cyan streak at the front; warm amber eyes.
- Orange scarf with two tail ends.
- Teal explorer jacket with cream rolled cuffs; cream shirt; brown belt with a gold square buckle.
- Navy trousers with a cream patch on his right knee.
- Brown boots with orange cuffs and cream soles.
- Brown crossbody satchel on his right hip, strap over his left shoulder. **Closed:** the red-and-white ball in the archived reference must not be reproduced (guide section 1.3).

### Palette

sRGB, sampled from the archived v01 reference, which is stored in Display P3 and was converted to sRGB first. Unchanged by the new master.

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

## CHAR-002 — PROFESSOR_VANCE

Specification and reviews: [T-004](../handoffs/T-004_professor_vance/task.md). The region is not decided, so there is no folder in `assets/art/` and no `metadata.json` yet.

| Item | Status | File or note |
| :--- | :--- | :--- |
| Front figure with book and lantern, eyes and mouths | approved | [`CHAR-002_PROFESSOR_VANCE_front_layers_v01.png`](../handoffs/T-004_professor_vance/concept/CHAR-002_PROFESSOR_VANCE_front_layers_v01.png) (`1536×1024` PNG by ChatGPT; approved as animated in the game by Product Owner 2026-12-29, G28) |
| Standing and talking animation | approved | Game files in `assets/characters/vance/` |
| Six reference sheets, palette, `metadata.json` | missing | Not covered by this approval |

## Not registered

The professor visible in the archived environment reference and in demo versions 1 and 2 is an early prototype figure without an approved design. Since version 3 the demo shows CHAR-002. Do not use the old figure as the design of CHAR-002.

## Adding a character

1. Take the next free ID and create the folder with its four subfolders and `metadata.json` ([format](ASSET_NAMING_CONVENTION.md#metadatajson)).
2. Add a row to the overview and a section with the 14 required items ([guide, section 4.1](MONSTERBOUND_VISUAL_STYLE_GUIDE.md#41-required-for-every-character)).
3. Update both whenever the asset is created, revised, submitted, approved or rejected.
