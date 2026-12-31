# MILESTONES

Windows, Android and iOS are official release targets (ADR-0008). M0.2 covers Windows and Android only. From M1 (Foundation, formerly called M0.3) on, milestones also follow TDD section 9.

`M1` and `M2` here are milestones. The Decision Register has two older decisions with the same labels (M1: the M0.2 plan, M2: tool installation); they are unrelated.

## M0 — Technical validation
**Exit criteria**
- Godot version for Foundation and renderer decision documented from prototype results.
- The prototype (2D sprites in a 3D scene) demonstrates sprite readability, camera and lighting.
- Windows build runs.
- Android build installs and runs on at least one physical target device.
- Initial performance and thermal observations recorded.
- Project conventions and test strategy documented.

## M1 — Foundation
The detailed content and criteria still need Product Owner approval (R5).

**Exit criteria**
- Project boots reliably.
- Input actions work with keyboard, mouse and touch.
- UI base works at the aspect ratios in TDD 9.3 and respects safe areas.
- Pause, resume and focus loss are handled without losing data.
- Scene transition works.
- Logging and error reporting exist.
- Save/load skeleton has tests for corrupted saves, interrupted writes and migration (A9).
- Saves hold `content_version`, and creature instance IDs are globally unique (O7).

## M2 — Core loop
**Exit criteria**
- Movement → NPC interaction → basic quest → wild encounter → battle → capture → party management → save/load works end-to-end.
- The battle engine meets the M2 rules in ADR-0012 (O7).
- Combat formulas and the full-party rule are approved before they are built (V6, V7).
- Battle rules, capture rules and wild AI can each be replaced without changing the core, proven by tests (A10, ADR-0013).

## M3 — Vertical slice
**Exit criteria**
- Small area is playable from start to finish.
- Content pipeline is repeatable.
- Windows and Android builds pass agreed checks. iOS is checked too if macOS/Xcode is available; otherwise it is reported as not tested.
- Save/load is correct after restarting the game.

## iOS Release Gate
**Exit criteria**
- Every item of the iOS Release Gate in `ROADMAP.md` passes on real iPhone and iPad hardware. Required before any iOS release.
