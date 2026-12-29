# MASTER DEVELOPMENT ROADMAP — MONSTERBOUND

- **Status:** Proposed consolidation of the existing approved roadmap; does not replace approved GDD, TDD, ADRs, Decision Register or milestone acceptance criteria.
- **Prepared:** 2026-12-29
- **Target branch:** `claude/project-thread-g454ap`
- **Product Owner:** user
- **Project codename:** MONSTERBOUND

> This document makes the development sequence understandable end-to-end. If it conflicts with an approved decision or a more specific source document, the approved decision and specific source document win. Do not treat proposed details or open questions here as approved product decisions.

## 1. Product destination

MONSTERBOUND is an original, single-player, offline-first monster-collecting adventure RPG with turn-based battles. The player explores a world, meets and collects original creatures (currently called Eidolons), builds a party, completes quests and overcomes regional challenges.

Product pillars:
1. **Explore** — regions, towns, routes, caves, secrets and interactions.
2. **Collect** — encounter, capture, train and develop a creature collection.
3. **Strategize** — party composition, moves, types and turn-based combat.
4. **Progress** — quests, regional challenges, tournaments and post-game.

Official release targets: Windows, Android and iOS, using one Godot codebase. iOS build/test execution waits for macOS and Xcode; iOS remains an official target and must pass the iOS Release Gate before release. The initial game is single-player and offline. Online PvP, trading, multiplayer, account services, cloud backend and microtransactions are not in initial scope.

Long-term ambition may be a large RPG, but content volume is not committed until the production pipeline and cost per asset/area/creature have been measured.

## 2. Roadmap structure and historical mapping

The early planning discussion used four broad steps:
1. M0.1 — architecture and product decisions.
2. M0.2 — visual/technical prototype.
3. M0.3 — technical foundation.
4. M0.4 — vertical slice.

The repository later decomposed this into the current canonical milestones:
- **M0 — Technical validation** (includes M0.1 decisions and M0.2 prototype work).
- **M1 — Foundation**.
- **M2 — Core gameplay loop**.
- **M3 — Vertical slice integration and polish**.

Use M0–M3 from `docs/planning/MILESTONES.md) as the canonical IDs. The old M0.1–M0.4 labels are historical planning shorthand; do not create a second competing milestone numbering system.

After M3, the current `docs/planning/ROADMAP.md) defines:
- Phase 4 — RPG systems.
- Phase 5 — Content production.
- Phase 6 — Release preparation.

## 3. Milestone 0 — Technical validation (current milestone)

**Purpose:** prove the technology and art-rendering direction before building the real foundation or scaling content.

### M0.1 — Architecture and product decisions
Deliverables:
- GDD and TDD initial drafts.
- Architecture decision review.
- Godot/GDScript baseline for prototype.
- Four-layer architecture: Presentation, Application, Domain, Infrastructure.
- JSON save direction with versioning, validation, backup, atomic write and migration strategy.
- Creature Definition/Instance data separation.
- Scope and acceptance criteria for the first playable loop.
- Decision Register, ADRs, Decision Matrix and setup instructions.

Status recorded in the repository: M0.1 approved and closed on 2026-12-27. Decisions are in `docs/planning/M0.1_DECISION_MATRIX.md` and `docs/decisions/DECISION_REGISTER.md`.

### M0.2 — Rendering and device prototype
Purpose:
- Compare Mobile and Compatibility renderers.
- Validate 3D stylized environment + 2D character/creature sprite direction.
- Validate camera, sprite sorting, outline, lighting, shadow and DOF.
- Validate Windows export and Android export/install/run path.
- Compare Godot 4.7.2 with 4.8.x before pinning Foundation.

Work and outputs are specified in `docs/planning/M0.2_IMPLEMENTATION_PLAN.md` and `docs/planning/M0.2_SETUP_GUIDE.md`.

Required work:
1. Reproduce the prototype and automated smoke tests.
2. Build the Day/Night 3D scene and temporary character.
3. Compare sprite transparency methods and DOF modes.
4. Export and run Windows and Android builds.
5. Benchmark renderer configurations using the defined CSV measurements.
6. Re-run the reduced benchmark on the candidate Godot 4.8.x version.
7. Record visual comparison, FPS, 1% low, P95 frame time, RAM, thermal and battery observations where measurable.
8. Recommend the Foundation engine version and renderer; Product Owner decides.

**Update 2026-12-29 (G29):** no 3D characters. The benchmark uses the approved 2D Aris, so the hold below is over.

**Important project-specific hold (history):** the current progress report says the full 12-configuration Android benchmark was deferred until the approved character/rendering direction is available, following G16. The previous partial measurements are not final evidence. The Product Owner must review the demo on the intended device and decide how to reconcile the old 3D-character benchmark condition with the later G23 Hybrid 2D-sprite-first decision. Do not silently restart or mark M0.2 complete.

### M0 exit gate
Do not begin M1 merely because the editor opens. M0 closes when:
- Engine version and renderer for Foundation are documented and approved.
- The intended 3D environment + 2D sprite/camera pipeline is demonstrated.
- Windows build runs.
- Android build installs and runs on a physical device.
- Required benchmark limitations and results are recorded.
- Project conventions and test strategy are documented.
- Product Owner accepts the milestone.

## 4. M1 — Foundation

**Purpose:** turn the prototype into a stable, testable game project. No broad content production yet.

### Workstreams

**4.1 Project and boot**
- Pin the approved Godot version and renderer.
- Establish the production project structure, boot scene and scene routing.
- Establish logging, error reporting and configuration handling.
- Define a repeatable debug/export workflow and CI baseline where feasible.

**4.2 Cross-platform input and lifecycle**
- Map keyboard, mouse and touch into shared input intents.
- Ensure all essential actions are available via touch.
- Handle pause, resume, focus loss and focus regain.
- Support landscape orientation on Android and iOS.
- Test responsive layouts and safe areas at 4:3, 16:10, 16:9 and 19.5:9.
- Follow TDD section 9 from M1 onward. Do not put OS-specific behavior in Domain.

**4.3 Architecture and content foundations**
- Implement the four layers with dependency direction Presentation → Application → Domain; Infrastructure implements required ports.
- Create only core services that have an actual use case; avoid a giant GameManager or premature abstractions.
- Establish stable IDs and data validation.
- Separate static definitions from save-specific runtime instances.
- Establish content import/validation conventions for creatures, moves, abilities, items, quests and localization.

**4.4 Save/load foundation**
- JSON save format with save_version.
- Stable IDs; no array indexes, Node references or absolute machine paths.
- Atomic write, backup/recovery and migration strategy.
- Tests for corrupted save, interrupted write, newer save version and migration.

**4.5 Test foundation**
- GUT 9.7.1 baseline, subject to the approved engine compatibility.
- Unit tests for Domain rules.
- Integration tests for repositories and save/load.
- Scene smoke tests for boot, routing and input.
- Automated file-name/case checks for exported platforms.

### M1 exit gate
- Project boots reliably and scene transitions work.
- Input works with keyboard, mouse and touch.
- UI respects target aspect ratios and safe areas.
- Pause/resume/focus-loss behavior does not corrupt state.
- Save/load skeleton passes automated tests.
- Logging, validation and test harness are usable.
- Windows and Android smoke checks pass; iOS remains explicitly not tested until macOS/Xcode exists.

## 5. M2 — Core gameplay loop

**Purpose:** implement the smallest end-to-end monster-collecting RPG loop, using temporary or approved assets as allowed.

Canonical loop:
**Movement → NPC interaction → basic quest → wild encounter → turn-based battle → capture → party management → save/load.**

### Workstreams and order

**5.1 Player and movement**
- Character movement, collision and interaction range.
- Direction/orientation behavior and animation state integration.
- Keyboard/mouse/touch input through shared intents.
- Test the seven movement acceptance situations in TDD 7.1.

**5.2 World and map**
- One small test area with collision, walkable regions and stable interaction IDs.
- Encounter zones and transition boundaries.
- Do not build a massive open world or streaming system before profiling justifies it.

**5.3 NPC and dialogue**
- NPC interaction trigger.
- Dialogue data and presentation.
- Conditions and choices only as required by the first quest.
- Keep dialogue content data-driven and localizable.

**5.4 Creature data**
- CreatureDefinition for species/static data.
- CreatureInstance for owned or encountered runtime state.
- Stable IDs and validation.
- For the first slice, use fixed combat stats; XP, leveling and individual progression are deferred.

**5.5 Encounter**
- Enter/exit a wild encounter from a world trigger.
- Create a battle instance from validated creature definitions.
- Keep encounter rules independent from the scene/UI.

**5.6 Battle engine**
- Battle state, legal actions, turn order, damage/effect resolution and battle end.
- Player and AI use the same legal-action and battle-resolution interfaces.
- Basic wild-battle AI only.
- Keep combat rules in Domain, not UI scripts.
- Final damage formula, type chart, tie-breaking and status-effect rules require a separate Product Owner-approved combat specification before balancing. The current COMBAT_SPEC is explicitly proposed, not approved.

**5.7 Capture**
- Capture is a battle action with success and failure outcomes.
- Capture chance must be data-driven/testable and approved before balancing.
- Define party-full behavior before implementing capture. Storage/Box is a future direction, not part of the first slice unless separately approved.

**5.8 Party and save**
- Party view and party limit as currently specified.
- Capture transfers ownership into the party if capacity allows.
- Save and reload the complete playable state.
- Verify behavior after closing/restarting the game.

### M2 exit gate
The canonical loop completes end-to-end with automated tests:
- Player can move and interact.
- NPC provides a basic quest.
- Quest leads to a wild encounter.
- Battle runs to a valid result.
- Capture can succeed or fail.
- Captured creature appears in party.
- Save/load restores the correct state after restart.
- Wild AI uses the same Battle Engine.
- No dependency on temporary UI state or scene-node references for Domain rules.

## 6. M3 — Vertical slice integration

**Purpose:** turn the core loop into one small, coherent, playable game segment.

Scope from GDD:
- One small starting area/town or equivalent point.
- One exploration route.
- One NPC quest.
- One or more wild encounter/capture loops.
- Battle, party and save/load.
- A beginning, objective, completion and feedback so the player can finish the slice.

Work:
- Integrate the systems from M2 into a coherent scene flow.
- Replace placeholders only with assets that have passed the asset pipeline and Product Owner approval.
- Create a repeatable content pipeline for areas, creatures, NPCs, UI and audio.
- Add essential onboarding and feedback.
- Check collision, camera, sorting, UI and save recovery in the complete flow.
- Validate Windows and Android on real devices.
- Validate iOS when macOS/Xcode is available; otherwise report it as not tested.

### M3 exit gate
- A new player can start, understand the objective, complete the short quest loop, capture a creature, manage the party, save, close and resume.
- No known blocker is hidden.
- Tests and platform results are reported.
- Product Owner plays and accepts the slice.
- Content production cost and pipeline risks are measured before scope expansion.

## 7. Phase 4 — RPG systems after the vertical slice

Only start after M3 is accepted. Add systems in dependency order:
1. Inventory and item definitions/quantities.
2. Shops, currency, economy, rewards and purchase validation.
3. XP and leveling.
4. Abilities, learnsets and move progression.
5. Evolution rules and evolution flow.
6. Storage/Box and party-full handling.
7. Trainer battles and advanced AI.
8. Regional challenge/gym-like progression and reward flow.

Each system needs its own specification, Domain tests, UI flow, save migration consideration and Product Owner acceptance. Do not combine every deferred feature into one giant implementation task.

## 8. Phase 5 — Content production

Scale only after the vertical slice proves the production pipeline.

**World content**
- Expand from the first area into connected routes, towns, caves and special locations.
- Build reusable environment kits and scene composition rules.
- Define region identity, traversal, encounter tables, quest hooks and progression gates.
- Measure production effort per area before committing to the long-term 4–6-region vision in GDD.

**Creature content**
- Create original creature concepts and production assets through the approved asset workflow.
- Define stable IDs, types, stats, moves, abilities, learnsets and evolution data.
- Validate every content record and reference.
- Balance by telemetry/test simulations and Product Owner review, not by guesswork.
- Expand the roster incrementally; do not commit to 500+ creatures before measuring production capacity.

**Narrative and quest content**
- Expand main/side/exploration/collection/challenge quests.
- Use stable quest/dialogue IDs and data-driven conditions.
- Keep lore, factions, names and creature designs original.

**Presentation**
- Character and creature art: Hybrid 2D + 3D environments, prioritizing 2D Sprite Animation (G23/ADR-0011).
- Follow Visual Style Guide and asset pipeline; only Product Owner approves visual assets.
- Add animation, VFX, audio, localization and accessibility incrementally.
- Record licenses and sources for every third-party item.

## 9. Phase 6 — Release preparation

**Quality**
- Feature freeze and release candidate.
- Full regression and save migration/recovery tests.
- Crash recovery and corrupted-content handling.
- Accessibility and localization checks.
- Compatibility and performance matrix on agreed target devices.
- Loading, memory, frame-time, thermal and battery measurements.

**Platform gates**
- Windows: exported release build, install/launch/play/save/update verification.
- Android: release signing, store packaging, permissions, install/update, lifecycle and real-device testing.
- iOS: must pass every item in the iOS Release Gate in `docs/planning/ROADMAP.md` on real iPhone and iPad. Simulator or Android results cannot substitute.

**Release operations**
- Store assets and metadata.
- Privacy disclosures and platform requirements.
- License and IP review.
- Backup, versioning, release notes and rollback plan.
- Product Owner's explicit release approval.

No public release date or content count is committed in this roadmap.

## 10. Original 12 gameplay chapters mapped to the current roadmap

The original chapter sequence remains useful as a learning/development breakdown, but it is not a second milestone system.

| Original chapter | Current placement |
|---|---|
| 0. Project Architecture | M0.1 / M1 |
| 1. Player & Movement | M2 |
| 2. World & Map | M2, then Phase 5 |
| 3. NPC & Dialogue | M2, then Phase 5 |
| 4. Creature Database | M2 foundation, expanded in Phase 5 |
| 5. Encounter System | M2 |
| 6. Battle Engine | M2, expanded in Phase 4 |
| 7. Capture & Evolution | Capture in M2; evolution in Phase 4 |
| 8. Party & Inventory | Party in M2; inventory in Phase 4 |
| 9. Trainer & Gym | Advanced trainer/challenges in Phase 4 and Phase 5 |
| 10. Story & Quest | Basic quest in M2/M3; full narrative in Phase 5 |
| 11. League & Post-game | Later Phase 5 content, after core progression systems |

Every chapter/task must produce a playable or testable result with acceptance criteria before expanding scope.

## 11. Cross-cutting rules that apply to every phase

- Follow `AGENTS.md`, `CLAUDE.md`, `docs/WORKFLOW.md`, the Decision Register and current Decision Matrix.
- One writer per task; use task handoffs for work spanning agents.
- Product Owner approves scope and visual/product decisions.
- No agent merges its own PR or marks its own asset approved.
- Do not implement the whole game in one pass. Work in small, reviewable increments.
- Do not copy Pokémon or any third-party IP. Names, creatures, story, maps, UI, music and assets must be original or properly licensed.
- Do not add paid services, plugins or dependencies without approval.
- Domain logic stays independent of UI, Scene Tree, OS and file paths.
- Persistent data uses stable IDs and versioned JSON saves.
- Automated tests and actual platform checks must be reported honestly.
- Never infer iOS readiness from Windows/Android.
- Dates, staffing, budget, asset counts and release scope remain unset until measured and approved.

## 12. Current repository snapshot (verified 2026-12-29)

**Overall status:** PRE-PRODUCTION. The repository's `CLAUDE.md` says Foundation has not started. The canonical task list still identifies M0 — Technical validation and foundation as the current milestone.

### Completed or recorded
- M0.1 approved and closed.
- Godot 4.7.2 prototype setup and GUT 9.7.1 recorded.
- Windows prototype and debug export recorded.
- Android APK export and install/run on Redmi K100 Pro Max recorded in PROGRESS; full formal benchmark is still not complete.
- M0.2 Day/Night scene, DOF and sprite method experiments recorded.
- G23 Hybrid 2D + 3D, prioritizing 2D Sprite Animation.
- G25 chubby 2.5-head proportions and updated screen/camera target.
- DEMO-001 full-loop demo report exists, but it is waiting for Product Owner playtest; report says Windows/Android/iOS execution and performance are not yet validated.
- Asset pipeline and agent roles are documented; first production assets still need to pass the formal workflow.

### Current work / blockers
1. **M0.2 is not safely marked complete:** final benchmark steps 6–8 are pending/deferred in `PROGRESS.md`; the engine/renderer Foundation decision remains open.
2. **Product Owner playtest:** DEMO-001 report says the demo is waiting for the Product Owner to play and accept it.
3. **M0.3 / Foundation criteria:** the Decision Matrix records R5 as Proposed because M0.3 content was not yet defined. This roadmap gives a proposed work breakdown, but it does not silently approve that milestone.
4. **Cross-platform:** iOS is an official target, but no iOS build/test is recorded; macOS/Xcode is still required.
5. **Android device tier:** only a high-end device is recorded; minimum Android tier is not settled.
6. **Combat:** `docs/design/COMBAT_SPEC.md` is Proposed. Formula, type chart, capture formula and party-full handling need approval before final balancing/implementation.
7. **Art pipeline:** the workflow exists, but approved concept and game-ready production assets must pass their individual review gates.

### Next recommended sequence
1. Product Owner plays DEMO-001 and reports issues/acceptance.
2. *(Resolved 2026-12-29, G29: measure with the approved 2D Aris.)* Resolve the M0.2 completion decision: confirm whether the deferred benchmark must be rerun with the current 2D sprite-first direction, or formally revise the old 3D-character condition (G16) in the Decision Register/ADR/TASKS/PROGRESS. Do not let an agent decide this implicitly.
3. Close M0 with documented engine/renderer and device-validation results, or explicitly record remaining limitations and the Product Owner's decision.
4. Define and approve M1 Foundation acceptance criteria (including R5) before implementation.
5. Start M1 in small tasks, then M2 core loop, M3 vertical slice, and only then expand into Phase 4–6.

## 13. Source documents and authority

This roadmap consolidates, but does not replace:
- `docs/vision/PROJECT_VISION.md`
- `docs/design/GDD.md`
- `docs/technical/TDD.md`
- `docs/architecture/ARCHITECTURE.md`
- `docs/planning/ROADMAP.md`
- `docs/planning/MILESTONES.md`
- `docs/planning/TASKS.md`
- `docs/reports/PROGRESS.md`
- `docs/planning/M0.1_DECISION_MATRIX.md`
- `docs/planning/M0.2_IMPLEMENTATION_PLAN.md`
- `docs/planning/M0.2_SETUP_GUIDE.md`
- `docs/decisions/DECISION_REGISTER.md`
