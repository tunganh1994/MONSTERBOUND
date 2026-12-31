# Creature Asset Registry

One row per asset. Visual rules are in [MONSTERBOUND_VISUAL_STYLE_GUIDE.md](MONSTERBOUND_VISUAL_STYLE_GUIDE.md); IDs, folders and metadata follow [ASSET_NAMING_CONVENTION.md](ASSET_NAMING_CONVENTION.md). Status values: `draft` · `in_review` · `approved` · `rejected` · `retired`.

| ID | Name | Category | Region | Description | References | Status | Folder |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| CREATURE-001 | EMBERCUB | creature | region_01 | Fire-element Flame Fox (Playful, Curious, Brave) | [`MASTER_CHARACTER_REFERENCE_v01.png`](references/archive/MASTER_CHARACTER_REFERENCE_v01.png) (style only, archived) | `in_review` (`PENDING_REVIEW`) | [`assets/art/creatures/region_01/CREATURE-001_EMBERCUB/`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/metadata.json) |

## CREATURE-001 — EMBERCUB

- **Creature ID:** `CREATURE-001`
- **English Name:** Embercub
- **Element:** Fire
- **Species:** Flame Fox
- **Region:** `region_01` (Region 01)
- **Personality:** Playful, Curious, Brave
- **Visual Style:** Cute Stylized Anime Fantasy + Cel Shading
- **Approval Status:** `in_review` (`PENDING_REVIEW` — awaiting explicit Product Owner approval; nothing in `approved/`)
- **Metadata:** [`metadata.json`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/metadata.json)

### Current Asset Files (`review/`)

| Sheet | Filename | Repository Path | Resolution & Size | Status |
| :--- | :--- | :--- | :--- | :--- |
| Full-Body Front View (v03 — anatomy fix) | `CREATURE-001_EMBERCUB_front_v03.png` | [`assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_front_v03.png`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_front_v03.png) | `1024×1024` PNG (`1,091,081` B) | `in_review` (`PENDING_REVIEW`) |
| Full-Body Front View (v02 — comparison) | `CREATURE-001_EMBERCUB_front_v02.png` | [`assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_front_v02.png`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_front_v02.png) | `1024×1024` PNG (`978,848` B) | `in_review` *(kept for V02 vs V03 comparison)* |
| Three-Quarter View | — | — | — | `missing` *(awaiting `front_v03` PO approval)* |
| Side View | — | — | — | `missing` *(awaiting `front_v03` PO approval)* |
| Back View | — | — | — | `missing` *(awaiting `front_v03` PO approval)* |
| Expression Sheet | — | — | — | `missing` *(awaiting `front_v03` PO approval)* |
| Animation Reference | — | — | — | `missing` *(awaiting `front_v03` PO approval)* |

> **Cleanup note (2026-12-28):** Failed v01 files (`CREATURE-001_EMBERCUB_identity_v01.jpg`, `turnaround_v01.jpg`, `development_v01.jpg`) were deleted per explicit PO approval following Quality Audit; design identity and 6 HEX palette below are preserved.

> **To check at the next review:** the dark outline below is navy `#1B2A4A`, while STYLE-04 asks for a warm near-black of about `#1A0E10`. The GDD calls this type "Flame", not "Fire". Both points were found on 2026-12-29 and are not decided.

### Color Palette (Preserved 6 HEX Values)

| Swatch Name | HEX |
| :--- | :--- |
| Main Orange Fur | `#FF8A1E` |
| Golden Yellow | `#FFC93C` |
| Flame Red | `#E93A1E` |
| Cream Fur | `#FFE8C8` |
| Dark Outline | `#1B2A4A` |
| Amber Eyes | `#D9820D` |

## Not registered

- The three creatures visible in the archived environment reference are early prototype figures without approved designs.
- `docs/design/cinderkit/` holds a creature in pixel art, which conflicts with the guide. It is not a style reference and not a production asset. The Product Owner has not decided whether to redraw or remove it.

## Adding a creature

Take the next free `CREATURE-###`, create the folder with its four subfolders and `metadata.json`, and add a row. Creature rules are in [guide section 4.4](MONSTERBOUND_VISUAL_STYLE_GUIDE.md#44-creatures).
