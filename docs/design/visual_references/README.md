# MONSTERBOUND Visual Reference Library

This directory stores original, PO-approved visual reference assets used for art direction and asset generation.

> **Authority:** Explicit PO update (2026-12-27) + [ADR-0009](../../decisions/ADR/0009-clean-line-art-direction.md) + [Visual Style Guide](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md).

> **Use the masters:** since 2026-12-28 the official references are the PNG files in [`docs/art/references/`](../../art/references/README.md). On 2026-12-29 they were replaced by new pictures (G25). The JPEG files here are the untouched sources of the **archived** first versions, kept only for traceability. **Do not use them for new work.**

## Registered Reference Assets

| Asset ID | File | Scope | Source | Resolution / Format | Size | SHA-256 | Scenario Upload Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `ref_char_aris_primary_v1` | [`characters/aris_primary_style_reference.jpg`](./characters/aris_primary_style_reference.jpg) | **Primary Character Style Reference** (all characters) + **Identity Reference** (Aris only) | Direct upload by Product Owner (`photo-1.jpg`, 2026-12-27) | `180×392` JPEG (RGB) | 28,434 B | `51197e324e5046c03cdd58b1e1ec7f08f18346cabf7ed76e26546898e821808f` | **NOT UPLOADED** (no Scenario API/plugin connected; manual import required) |
| `ref_scene_world_primary_v1` | [`scenes/world_primary_style_reference.jpg`](./scenes/world_primary_style_reference.jpg) | **Primary World Style Reference** (environment, palette, light, depth). Not a reference for character drawing quality | Provided by Product Owner (`3906.jpg`, 2026-12-28, Vietnam time); MONSTERBOUND prototype scene | `1280×588` JPEG (RGB) | 122,958 B | `ad3d8096af2fec5f247bd2575675b7815506458a6001ca26699484d04fb218a5` | **NOT UPLOADED** |

> The character reference is stored in Display P3 and shows a red-and-white ball that must not be reproduced. See the [Visual Style Guide](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md), section 1.3.

> **Checksum:** the SHA-256 values describe the files in Git. Copies that passed through the Claude project folder, including the one it placed on the Product Owner's PC, have a Content Credentials (C2PA) block added to the character file, so size and checksum differ (about 34 KB). The picture and its colour profile are identical. For a byte-exact original, take the file from Git.

## Non-Negotiable Reference Image Rules

> Rules 1 and 4 protect the files here. For new images, rules 2 and 3 apply to the current [`MASTER_CHARACTER_REFERENCE.png`](../../art/references/MASTER_CHARACTER_REFERENCE.png) instead of the JPEG. It gives Aris's style and body shape only; his identity comes from the approved sheets ([guide, section 1.4](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md#14-reference-b-and-the-approved-aris-sheets)).

1. **Preserve the original asset:** Do not re-encode, overwrite, replace, or search for an alternative image to substitute for `characters/aris_primary_style_reference.jpg`.
2. **Never substitute text for the image:** Generic text descriptions must not replace passing the actual uploaded image file as the visual reference.
3. **Scope separation:**
   - **For Aris:** Use `characters/aris_primary_style_reference.jpg` as **both Style Reference and Identity Reference**.
   - **For all other characters (NPCs, rivals, mentors, trainers):** Use `characters/aris_primary_style_reference.jpg` as a **STYLE REFERENCE ONLY**. Never copy Aris's face, hairstyle, cyan hair streak, or outfit.
4. **Scenario upload honesty:** Never claim `aris_primary_style_reference.jpg` has been uploaded to Scenario unless an actual upload operation has been executed and verified. Follow [`../templates/scenario_import_checklist.md`](../templates/scenario_import_checklist.md) for manual import.

## Archived Reference Preview

![Aris Primary Character Style Reference](./characters/aris_primary_style_reference.jpg)
