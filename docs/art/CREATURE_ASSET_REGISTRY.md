# Creature Asset Registry

One row per asset. Visual rules are in [MONSTERBOUND_VISUAL_STYLE_GUIDE.md](MONSTERBOUND_VISUAL_STYLE_GUIDE.md); IDs, folders and metadata follow [ASSET_NAMING_CONVENTION.md](ASSET_NAMING_CONVENTION.md). Status values: `draft` · `in_review` · `approved` · `rejected` · `retired`.

| ID | Name | Category | Region | Description | References | Status | Folder |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| CREATURE-001 | EMBERCUB | creature | region_01 | Fire-element Flame Fox (Playful, Curious, Brave) | [`MASTER_CHARACTER_REFERENCE.png`](references/MASTER_CHARACTER_REFERENCE.png) | `in_review` (`PENDING_REVIEW`) | [`assets/art/creatures/region_01/CREATURE-001_EMBERCUB/`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/metadata.json) |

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

### Supplied Concept Package Files (`review/`, unmodified originals)

| Sheet | Covers | Filename | Repository Path | Resolution & Size | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Identity Sheet | Identity (Available) | `CREATURE-001_EMBERCUB_identity_v01.jpg` | [`assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_identity_v01.jpg`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_identity_v01.jpg) | `1024×1024` JPEG (`92,991` B) | `in_review` (`PENDING_REVIEW`) |
| Turnaround Sheet | Turnaround — Front, 3/4, Side, Back (Available) | `CREATURE-001_EMBERCUB_turnaround_v01.jpg` | [`assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_turnaround_v01.jpg`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_turnaround_v01.jpg) | `1024×576` JPEG (`69,626` B) | `in_review` (`PENDING_REVIEW`) |
| Character Development Sheet | Expressions (6), Color Palette (6 HEX), Animation Reference (5 poses) (Available) | `CREATURE-001_EMBERCUB_development_v01.jpg` | [`assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_development_v01.jpg`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/CREATURE-001_EMBERCUB_development_v01.jpg) | `1024×576` JPEG (`119,670` B) | `in_review` (`PENDING_REVIEW`) |

### Color Palette (from Character Development Sheet)

| Swatch Name | HEX |
| :--- | :--- |
| Main Orange Fur | `#FF8A1E` |
| Golden Yellow | `#FFC93C` |
| Flame Red | `#E93A1E` |
| Cream Fur | `#FFE8C8` |
| Dark Outline | `#1B2A4A` |
| Amber Eyes | `#D9820D` |

## Not registered

- The three creatures visible in the environment reference are early prototype figures without approved designs.
- `docs/design/cinderkit/` holds a creature in pixel art, which conflicts with the guide. It is not a style reference and not a production asset. The Product Owner has not decided whether to redraw or remove it.

## Adding a creature

Take the next free `CREATURE-###`, create the folder with its four subfolders and `metadata.json`, and add a row. Creature rules are in [guide section 4.4](MONSTERBOUND_VISUAL_STYLE_GUIDE.md#44-creatures).
