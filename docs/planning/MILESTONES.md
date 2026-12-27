# MILESTONES

Windows, Android and iOS are official release targets (ADR-0008). M0.2 covers Windows and Android only. Milestones from M0.3 on also follow TDD section 9.

## M0 — Technical validation
**Exit criteria**
- Godot version for Foundation and renderer decision documented from prototype results.
- HD-2D prototype demonstrates sprite readability, camera and lighting.
- Windows build runs.
- Android build installs and runs on at least one physical target device.
- Initial performance and thermal observations recorded.
- Project conventions and test strategy documented.

## M1 — Foundation
**Exit criteria**
- Project boots reliably.
- Input actions work with keyboard, mouse and touch.
- UI base works at the aspect ratios in TDD 9.3 and respects safe areas.
- Pause, resume and focus loss are handled without losing data.
- Scene transition works.
- Logging and error reporting exist.
- Save/load skeleton has basic tests.

## M2 — Core loop
**Exit criteria**
- Movement → NPC interaction → basic quest → wild encounter → battle → capture → party management → save/load works end-to-end.

## M3 — Vertical slice
**Exit criteria**
- Small area is playable from start to finish.
- Content pipeline is repeatable.
- Windows and Android builds pass agreed checks. iOS is checked too if macOS/Xcode is available; otherwise it is reported as not tested.
- Save/load is correct after restarting the game.

## iOS Release Gate
**Exit criteria**
- Every item of the iOS Release Gate in `ROADMAP.md` passes on real iPhone and iPad hardware. Required before any iOS release.
