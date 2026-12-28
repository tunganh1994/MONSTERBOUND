# Asset Naming Convention

Covers IDs, folders, filenames and metadata only. Visual rules and the approval process are in [MONSTERBOUND_VISUAL_STYLE_GUIDE.md](MONSTERBOUND_VISUAL_STYLE_GUIDE.md).

## IDs and names

| Category | Format | Example | Source |
| :--- | :--- | :--- | :--- |
| Character | `CHAR-###_NAME` | `CHAR-001_ARIS` | Product Owner |
| Creature | `CREATURE-###_NAME` | `CREATURE-001_[ENGLISH_NAME]` | Product Owner |
| Environment | `ENV-###_NAME` | `ENV-001_PEACEFUL_VILLAGE` | Product Owner |
| Prop | `PROP-###_NAME` | `PROP-001_[ENGLISH_NAME]` | Product Owner |
| Effect | `FX-###_NAME` | `FX-001_[ENGLISH_NAME]` | Proposed by Claude |
| UI | `UI-###_NAME` | `UI-001_[ENGLISH_NAME]` | Proposed by Claude |

- The ID is the part before the first underscore: `CHAR-001`. It is stable, never reused and never renumbered. If a name changes, the ID stays.
- Names are English, in capitals, with underscores between words.
- These are art-production IDs. In-game content IDs follow ADR-0006 and the TDD.

## Folders

`assets/art/<category>/<region>/<ID>_<NAME>/`, with `concept/`, `review/`, `approved/`, `rejected/` and `metadata.json`.

- Categories: `characters`, `creatures`, `environments`, `props`, `effects`, `ui`.
- Regions: `region_01`, `region_02`, … or `shared` for assets used everywhere (`shared` is proposed by Claude).

## Filenames (proposed by Claude)

```text
<ID>_<NAME>_<content>_v<two digits>.<ext>
```

| Content | Example |
| :--- | :--- |
| Views | `CHAR-001_ARIS_front_v01.png`, `..._three_quarter_v01.png`, `..._side_v01.png`, `..._back_v01.png` |
| Sheets | `CHAR-001_ARIS_expressions_v01.png`, `CHAR-001_ARIS_outfit_v01.png` |
| Sprite sheets | `CHAR-001_ARIS_walk_sheet_v01.png`, with its manifest `CHAR-001_ARIS_walk_sheet_v01.json` |
| Environment | `ENV-001_PEACEFUL_VILLAGE_overview_v01.png` |

- Every change gets a new version number. Never overwrite a file in `approved/`.
- No `final` or `new`, spaces, accents or dates in filenames.
- Files that the game itself loads (models, textures) are stored outside `assets/art/` and use lowercase `snake_case`, as TDD section 9.5 requires.

## metadata.json

```json
{
  "schema_version": 1,
  "id": "CHAR-001",
  "name": "ARIS",
  "category": "character",
  "region": "region_01",
  "description": "...",
  "reference_paths": ["docs/art/references/MASTER_CHARACTER_REFERENCE.png"],
  "output_paths": {"concept": [], "review": [], "approved": [], "rejected": []},
  "approval_status": "draft",
  "history": [
    {"date": "YYYY-MM-DD", "event": "created", "by": "...", "files": [], "note": "..."}
  ]
}
```

- `category`: `character`, `creature`, `environment`, `prop`, `effect` or `ui`.
- `approval_status`: `draft`, `in_review`, `approved`, `rejected` or `retired`. Only an explicit Product Owner decision sets `approved`; the history entry quotes or links it.
- Pipeline states ([WORKFLOW](../WORKFLOW.md#asset-pipeline)) belong to one deliverable and are kept only in its `task.md`. They map to `approval_status` like this:

  | Pipeline state | `approval_status` | Folder |
  | :--- | :--- | :--- |
  | `PROPOSED`, `IN_PRODUCTION` | `draft` | `concept/` or none |
  | `READY_FOR_REVIEW`, `REVISION_REQUIRED`, `REVIEW_PASSED` | `in_review` | `review/` |
  | `APPROVED`, `INTEGRATED` | `approved` | `approved/` |
  | `REJECTED` | `rejected` | `rejected/` |

  If an asset already has approved files, a new deliverable does not change its overall `approval_status`; the new files are listed under `output_paths` and in `history`.
- `history` events: `created`, `revised`, `submitted`, `approved`, `rejected`. Name the tool used in `by`.
- Paths are relative to the project root and use `/`.
