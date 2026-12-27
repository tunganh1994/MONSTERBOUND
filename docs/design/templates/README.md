# Character-Generation Templates — MONSTERBOUND

All character generation in MONSTERBOUND is governed by [`../STYLE_BIBLE.md`](../STYLE_BIBLE.md) and anchored to the PO-uploaded original reference image:

- **Exact Reference File:** `docs/design/visual_references/characters/aris_primary_style_reference.jpg`
- **Asset ID:** `ref_char_aris_primary_v1`
- **SHA-256:** `51197e324e5046c03cdd58b1e1ec7f08f18346cabf7ed76e26546898e821808f`

## Available Templates

1. **[`character_generation_aris.md`](./character_generation_aris.md)** — For generating **Aris** (uses `aris_primary_style_reference.jpg` as **BOTH Style Reference and Identity Reference**).
2. **[`character_generation_other.md`](./character_generation_other.md)** — For generating **all non-Aris characters** (uses `aris_primary_style_reference.jpg` as **STYLE REFERENCE ONLY** — strictly forbids copying Aris's face, hairstyle, or outfit).
3. **[`scenario_import_checklist.md`](./scenario_import_checklist.md)** — Exact manual import instructions and status tracking for uploading `aris_primary_style_reference.jpg` into Scenario.

## Mandatory Rules Before Every Run

- Attach the **actual file** `docs/design/visual_references/characters/aris_primary_style_reference.jpg` directly as a visual reference input in Scenario.
- Never replace it with a web-searched image or a text-only prompt.
- Never claim the image has been uploaded to Scenario unless the upload has actually succeeded and been recorded in [`scenario_import_checklist.md`](./scenario_import_checklist.md).
