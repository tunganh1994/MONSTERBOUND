# ROADMAP

All dates and content counts are intentionally unset until effort is measured.

**Platforms:** Windows, Android and iOS are official release targets (ADR-0008). M0.2 stays Windows + Android. From M1 (Foundation, formerly called M0.3) on, every phase follows the cross-platform requirements in TDD section 9. iOS build and test execution waits for macOS/Xcode. A reduced iOS build is run as soon as a macOS build environment is available, and before Phase 5 (P13).

## Phase 0 — Pre-production / Technical validation
- Review GDD/TDD and resolve critical unknowns.
- Prototype on Godot 4.7.2; pin the Foundation version and renderer from prototype results.
- Prove the pipeline of 2D sprites and camera in a 3D scene.
- Confirm Android export and physical-device test path.
- Establish repository, CI baseline and coding conventions.

## Phase 1 — Foundation
- Boot flow and scene routing.
- Input abstraction for keyboard, mouse and touch.
- UI base for multiple aspect ratios and safe areas.
- Application lifecycle handling: pause, resume, focus loss.
- Automated file-name check for case-sensitive platforms.
- Logging and error handling.
- Save/load skeleton, with `content_version` and globally unique creature instance IDs (O7).
- Test harness and content validation foundation.

## Phase 2 — Vertical slice: core gameplay
- Player movement and world interaction.
- NPC dialogue and quest skeleton.
- Creature definitions and runtime instances.
- Wild encounter.
- Battle engine and battle UI.
- Capture and party management.
- Basic wild-battle AI on the same battle engine as the player.
- Battle engine follows the PvP-ready rules in ADR-0012, without server or network code.

## Phase 3 — Vertical slice: integration
- One polished small region.
- Complete short quest loop.
- One or more creature encounter/capture loops.
- Battle, party, save/load.
- Windows and Android validation on real devices.
- iOS validation when macOS/Xcode is available.

## Phase 4 — RPG systems (after the vertical slice)
- Inventory, shops, economy and rewards.
- XP, leveling, abilities and evolution.
- Trainer encounters and advanced battle AI.

## Online PvP — separate project after the vertical slice (ADR-0012)
- Start date relative to Phases 4 to 6 is not set. No server or network code before the vertical slice is accepted.
- First opening is a private test for the Product Owner's friends (O8).
- Needs its own plan, budget, player target, account handling and legal check before wider access.

## Phase 5 — Content production
- Expand world regions and creature roster through repeatable pipelines.
- Add localization, audio, animation and side content.
- Track content quality and production cost.

## Phase 6 — Release preparation
- Performance, accessibility and compatibility.
- QA, regression, crash recovery.
- iOS Release Gate (below).
- Store requirements, privacy disclosures and release builds.

## iOS Release Gate
iOS is not released until every item passes. Do not mark an item as passed from Windows, Android or simulator results.

**Environment**
- [ ] macOS and an Xcode version accepted by the App Store at that time.
- [ ] Paid Apple Developer account, certificates and provisioning; nothing secret in the repository.

**Build**
- [ ] The shared codebase exports from Godot and builds in Xcode without an iOS-only fork.
- [ ] Release build passes App Store Connect validation, including launch screen, icons and privacy information.

**Real devices: at least one iPhone and one iPad**
- [ ] Install, launch, and play the full loop.
- [ ] Touch, safe area and orientation are correct; iPad window resizing does not break the game.
- [ ] Pause, resume, incoming call and focus loss work without losing progress.
- [ ] Save/load is correct after the app is killed and after an app update.
- [ ] Vietnamese and every other shipped language render correctly.

**Rendering and performance, measured on iOS**
- [ ] Renderer confirmed; lighting, shadow, DOF and sprite sorting reviewed by the Product Owner.
- [ ] FPS, frame time, memory and thermal results meet the iOS targets agreed beforehand.
- [ ] Known Godot iOS issues listed in ADR-0008 rechecked on the shipped engine version.

**Approval**
- [ ] TestFlight round completed and Product Owner approves the release.
