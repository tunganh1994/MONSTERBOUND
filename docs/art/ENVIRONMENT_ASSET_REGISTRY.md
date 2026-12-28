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
| FX-001 | FOOT_DUST | effect | shared | One-shot 6-frame cel-shaded footstep dust puff (192×128 px/cell, 15 FPS, loop=false) | [`T-004 task.md`](../handoffs/T-004_footstep_dust/task.md), [Style Guide](MONSTERBOUND_VISUAL_STYLE_GUIDE.md) | `in_review` | [`assets/art/effects/shared/FX-001_FOOT_DUST/`](../../assets/art/effects/shared/FX-001_FOOT_DUST/metadata.json) |

### FX-001 — FOOT_DUST

- **Asset ID / English name:** `FX-001`, Footstep Dust (`FOOT_DUST`)
- **Region / Category:** `shared` / `effect`
- **Deliverables (`review/`):**
  - [`FX-001_FOOT_DUST_footstep_dust_sheet_v01.png`](../../assets/art/effects/shared/FX-001_FOOT_DUST/review/FX-001_FOOT_DUST_footstep_dust_sheet_v01.png) (`1152×128` px RGBA 8-bit PNG, `24,846` B)
  - [`FX-001_FOOT_DUST_footstep_dust_sheet_v01.json`](../../assets/art/effects/shared/FX-001_FOOT_DUST/review/FX-001_FOOT_DUST_footstep_dust_sheet_v01.json) (manifest)
- **Palette:** Outline `#1A0E10` · Base cream `#F4E9D3` · Cel shadow `#D4C3A8`
- **Material / Lighting:** Matte flat cel-shaded, hard-edged alpha, no baked ground shadow or time-of-day lighting
- **Approval status:** `in_review` (`READY_FOR_REVIEW` in `T-004`; awaiting Claude review & PO approval)

## Adding an asset

Take the next free ID, create the folder with its four subfolders and `metadata.json`, and add a row. Record the items in [guide section 5.1](MONSTERBOUND_VISUAL_STYLE_GUIDE.md#51-required-for-every-environment-asset) in a section below the tables.
