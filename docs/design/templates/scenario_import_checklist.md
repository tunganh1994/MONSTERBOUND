# Scenario Manual Import Guide & Status — Primary Character Style Reference

## Current Upload Status

- **Uploaded to Scenario?** **NO — PENDING MANUAL IMPORT**
- **Reason:** No Scenario API integration, CLI, or authenticated plugin is currently connected to the MONSTERBOUND workspace. Per PO Reference Image Rules #4 and #5, this file must be imported manually and must **not** be marked as uploaded until verified in Scenario.

---

## Exact File to Import

| Field | Value |
| :--- | :--- |
| **Repository Path** | `docs/design/visual_references/characters/aris_primary_style_reference.jpg` |
| **Asset ID** | `ref_char_aris_primary_v1` |
| **Original Filename** | `photo-1.jpg` (preserved byte-for-byte intact) |
| **Dimensions / Format** | `180×392` px, JPEG (RGB), `28,434` bytes |
| **SHA-256 Checksum** | `51197e324e5046c03cdd58b1e1ec7f08f18346cabf7ed76e26546898e821808f` |

Verify checksum locally before upload (optional; use the file from Git, see the checksum note in [`../visual_references/README.md`](../visual_references/README.md)):
- **PowerShell (Windows):**
  ```powershell
  Get-FileHash docs\design\visual_references\characters\aris_primary_style_reference.jpg -Algorithm SHA256
  ```
- **Bash (macOS/Linux):**
  ```bash
  sha256sum docs/design/visual_references/characters/aris_primary_style_reference.jpg
  ```

---

## Step-by-Step Manual Import into Scenario

1. **Pull latest branch** containing the preserved asset:
   ```bash
   git pull origin claude/project-thread-7knvia
   ```
2. **Open Scenario** (https://app.scenario.com/) and select the **MONSTERBOUND** project/workspace.
3. **Upload to the Scenario Asset / Reference Library:**
   - Navigate to **Assets** (or **Library → Images**) and click **Upload**.
   - Select the exact local file:
     `docs/design/visual_references/characters/aris_primary_style_reference.jpg`
   - Do **not** resize, compress, or substitute the file before uploading.
   - Tag/name the asset in Scenario as: `ref_char_aris_primary_v1` (tags: `primary-style-ref`, `aris-identity`, `monsterbound`).
4. **How to attach it during generation:**
   - **When generating Aris** (using [`character_generation_aris.md`](./character_generation_aris.md)):
     - Attach `ref_char_aris_primary_v1` as **both Style Reference and Character/Subject Reference** (Image-to-Image / Reference Control) so both rendering style and Aris's exact identity traits are locked.
   - **When generating other characters** (using [`character_generation_other.md`](./character_generation_other.md)):
     - Attach `ref_char_aris_primary_v1` in the **Style Reference slot ONLY** (never the Character/Face/Subject slot), and keep all Anti-Clone negative prompt guardrails enabled so Aris's face, hairstyle, cyan streak, scarf, jacket, and satchel do not leak into other characters.
5. **Update this log ONLY after upload succeeds:**
   - Once uploaded and confirmed visible in Scenario, update the table below and commit the update.

---

## Upload Verification Log

| Date | Operator | Scenario Workspace / Project | Scenario Asset ID / Name | Verified? |
| :--- | :--- | :--- | :--- | :--- |
| `PENDING` | — | MONSTERBOUND | `ref_char_aris_primary_v1` | **No (not yet uploaded)** |
