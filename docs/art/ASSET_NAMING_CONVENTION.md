# Asset Naming Convention

Covers IDs and filenames only. Visual rules are in [MONSTERBOUND_VISUAL_STYLE_GUIDE.md](MONSTERBOUND_VISUAL_STYLE_GUIDE.md).

## IDs

| Type | Format | Status |
| :--- | :--- | :--- |
| Character | `CHAR-001` | Required by the Product Owner |
| Environment asset | `ENV-001` | Proposed by Claude |
| Creature | `CREA-001` | Proposed by Claude |
| Region | `REG-001` | Proposed by Claude |

- IDs are stable, never reused and never renumbered, even when an asset is dropped.
- These are art-production IDs. In-game content IDs follow ADR-0006 and the TDD.
- A filename never replaces an ID.

## Filenames (proposed by Claude)

English, lowercase `snake_case`, as the TDD requires for Godot project files:

```text
<type>_<number>_<name>_<content>_v<version>.<ext>
```

| Content | Example |
| :--- | :--- |
| Front view | `char_001_aris_front_v01.png` |
| Three-quarter, side, back view | `char_001_aris_three_quarter_v01.png`, `char_001_aris_side_v01.png`, `char_001_aris_back_v01.png` |
| Expression sheet | `char_001_aris_expressions_v01.png` |
| Outfit and accessory sheet | `char_001_aris_outfit_v01.png` |
| 3D model | `char_001_aris_model_v01.glb` |
| Environment | `env_001_round_tree_concept_v01.png` |

- Use a new version number for each change; do not overwrite an approved file.
- Do not put words such as `final` or `new`, spaces, accents or dates in filenames.
- The two official references keep their existing names, because their paths and checksums are already recorded.
