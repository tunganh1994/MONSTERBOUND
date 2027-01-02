# Environment Asset Registry

One row per asset. Visual rules are in [MONSTERBOUND_VISUAL_STYLE_GUIDE.md](MONSTERBOUND_VISUAL_STYLE_GUIDE.md); IDs, folders and metadata follow [ASSET_NAMING_CONVENTION.md](ASSET_NAMING_CONVENTION.md). Status values: `draft` · `in_review` · `approved` · `rejected` · `retired`.

Props, effects and UI are also listed here, because no separate registry was requested for them.

## Environments

| ID | Name | Category | Region | Description | References | Status | Folder |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| ENV-001 | PEACEFUL_VILLAGE | environment | — | Named as an example by the Product Owner; no design supplied | — | reserved ID, not started | — |

## Props, effects and UI

| ID | Name | Category | Region | Description | References | Status | Folder |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| FX-001 | FOOT_DUST | effect | shared | One-shot 6-frame organic ground dust VFX (v02 redesign, 192×128 px/cell, 15 FPS, loop=false) | [`T-004 task.md`](../handoffs/T-004_footstep_dust/task.md), [Style Guide](MONSTERBOUND_VISUAL_STYLE_GUIDE.md) | `in_review` | [`assets/art/effects/shared/FX-001_FOOT_DUST/`](../../assets/art/effects/shared/FX-001_FOOT_DUST/metadata.json) |

### FX-001 — FOOT_DUST

- **Asset ID / English name:** `FX-001`, Footstep Dust (`FOOT_DUST`)
- **Region / Category:** `shared` / `effect`
- **Deliverables (`review/`):**
  - **Active revision (`v02`):** [`FX-001_FOOT_DUST_footstep_dust_sheet_v02.png`](../../assets/art/effects/shared/FX-001_FOOT_DUST/review/FX-001_FOOT_DUST_footstep_dust_sheet_v02.png) (`1152×128` px RGBA 8-bit PNG, `28,584` B) + manifest [`FX-001_FOOT_DUST_footstep_dust_sheet_v02.json`](../../assets/art/effects/shared/FX-001_FOOT_DUST/review/FX-001_FOOT_DUST_footstep_dust_sheet_v02.json) + 6 individual PNG frames (`_frame_01_v02.png` .. `_frame_06_v02.png`)
  - **Comparison only (`v01`, rejected visually by PO):** [`FX-001_FOOT_DUST_footstep_dust_sheet_v01.png`](../../assets/art/effects/shared/FX-001_FOOT_DUST/review/FX-001_FOOT_DUST_footstep_dust_sheet_v01.png) *(kept intact until PO decides)*
- **Palette (`v02`):** Highlight `#F8EFDC` · Base `#E2CDAB` · Cel shadow `#B69670` · Soft earthy rim `#8C6E4E`
- **Material / Lighting:** Translucent soft-edged organic ground dust, no heavy black outline, no baked ground shadow or time-of-day lighting
- **Approval status:** `in_review` (`READY_FOR_REVIEW` in `T-004`; awaiting Claude review & PO approval)

## Adding an asset

Take the next free ID, create the folder with its four subfolders and `metadata.json`, and add a row. Record the items in [guide section 5.1](MONSTERBOUND_VISUAL_STYLE_GUIDE.md#51-required-for-every-environment-asset) in a section below the tables.
