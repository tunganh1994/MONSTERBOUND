# ROADMAP

All dates and content counts are intentionally unset until effort is measured.

## Phase 0 — Pre-production / Technical validation
- Review GDD/TDD and resolve critical unknowns.
- Prototype on Godot 4.7.2; pin the Foundation version and renderer from prototype results.
- Prove HD-2D scene, sprite and camera pipeline.
- Confirm Android export and physical-device test path.
- Establish repository, CI baseline and coding conventions.

## Phase 1 — Foundation
- Boot flow and scene routing.
- Input abstraction.
- Logging and error handling.
- Save/load skeleton.
- Test harness and content validation foundation.

## Phase 2 — Vertical slice: core gameplay
- Player movement and world interaction.
- NPC dialogue and quest skeleton.
- Creature definitions and runtime instances.
- Wild encounter.
- Battle engine and battle UI.
- Capture and party management.
- Basic wild-battle AI on the same battle engine as the player.

## Phase 3 — Vertical slice: integration
- One polished small region.
- Complete short quest loop.
- One or more creature encounter/capture loops.
- Battle, party, save/load.
- Windows and Android validation.

## Phase 4 — RPG systems (after the vertical slice)
- Inventory, shops, economy and rewards.
- XP, leveling, abilities and evolution.
- Trainer encounters and advanced battle AI.

## Phase 5 — Content production
- Expand world regions and creature roster through repeatable pipelines.
- Add localization, audio, animation and side content.
- Track content quality and production cost.

## Phase 6 — Release preparation
- Performance, accessibility and compatibility.
- QA, regression, crash recovery.
- iOS, if an Apple build and test environment is available.
- Store requirements, privacy disclosures and release builds.
