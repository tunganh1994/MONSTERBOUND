# TASKS

## Current milestone: M0 — Technical validation

### Backlog
- [x] M0-01 Review GDD/TDD and list contradictions or missing decisions. *(xem báo cáo và Decision Matrix M0.1)*
- [x] M0-02 Inspect available Godot stable versions and recommend exact pin. *(ADR-0001: 4.7.2 cho M0.2)*
- [ ] M0-03 Prototype 3D environment + character + camera + lighting. *(cảnh đã chạy trên Windows và Redmi K100 Pro Max với nhân vật 2D tạm và camera B; nhân vật theo hướng 2D sprite trước, [ADR-0011](../decisions/ADR/0011-hybrid-2d-sprite-first.md))*
- [x] M0-04 Verify Windows run/export. *(bản debug, 2026-12-27)*
- [x] M0-05 Verify Android export/install/run on a physical device. *(hai APK debug đã cài và chạy trên Redmi K100 Pro Max, 2026-12-27; xem PROGRESS, bước 5)*
- [ ] M0-06 Benchmark renderer and document minimum target device. *(đo bằng Aris 2D, G29; bản đo đã sẵn sàng)*
- [ ] M0-07 Decide orientation and input baseline. *(màn hình ngang trên Android và iOS: đã duyệt, P2 và P12; quy tắc input ở TDD 9.2, demo đã có bàn phím và chạm; lớp input chính thức làm ở M1)*
- [ ] M0-08 Establish project folders, naming conventions and Git ignore.
- [ ] M0-09 Add boot scene and minimal smoke test. *(smoke test đã có ở `tests/smoke/`; boot scene chưa có)*
- [ ] M0-10 Update TDD, ADRs and PROGRESS.
- [ ] M0-11 Re-run the prototype on the latest Godot 4.8.x and choose the Foundation version.

### AI collaboration
- [ ] AI-04 T-003: asset pipeline and first pilot asset. *([report](../handoffs/T-003_asset_pipeline/claude_report.md); the pilot is FX-001 footstep dust, see below)*
- [ ] T-004 (FX-001_FOOT_DUST): footstep dust. *(v02: REVISION_REQUIRED, round 1 of 2; [review](../handoffs/T-004_footstep_dust/claude_report.md); files in PR 13)*
- [ ] T-004 (CHAR-002 PROFESSOR_VANCE): *(standing and talking animation approved and in the demo, G28; region and the six reference sheets are open; [task](../handoffs/T-004_professor_vance/task.md))*
- [x] T-005: review of the online proposal. *(ADR-0012; [report](../handoffs/T-005_online_architecture/claude_report.md))*
- [ ] V7: rule for a full party. *(ChatGPT writes the proposal, the Product Owner approves)*
- [x] AI-01 T-001: choose how to make the 3D model of Aris. *(stopped, no 3D characters: G29; [task](../handoffs/T-001_aris_3d_model/task.md))*
- [x] AI-03 T-002: check that the Aris skeleton and animations can be reused for other humanoids. *(stopped, no 3D characters: G29; [task](../handoffs/T-002_humanoid_reuse/task.md))*
- [x] ARIS-2D-001: 2D Aris in a 3D scene, experiment. *([report](../handoffs/ARIS-2D-001/report.md); look accepted, now the standard, G25; the 40 walk and idle frames are approved, G28. New base views are not needed for the current animation and not assigned)*
- [ ] DEMO-001: first playable demo of the full loop. *([report](../handoffs/DEMO-001/report.md); version 3; not yet run on Windows or a phone)*
- [ ] AI-02 Check Codex CLI, Claude Code and Antigravity CLI on Windows with the existing plans, on a copy of the project.

Two different tasks carry the number T-004; name them with their asset ID. The next free number is **T-006**.

### iOS — waiting for macOS/Xcode (official release target)
- [ ] IOS-01 Get access to macOS and Xcode (own Mac or a cloud build service).
- [ ] IOS-02 Record iPhone and iPad models and OS versions.
- [ ] IOS-03 First export and run on a real iPhone and iPad. *(bản rút gọn, ngay khi có môi trường build và trước khi sản xuất nội dung: P13)*
- [ ] IOS-04 Measure both renderers on iOS and update ADR-0002.
- [ ] IOS-05 Pass the iOS Release Gate in `ROADMAP.md`.

### Cross-platform — from M1 (formerly called M0.3)
- [ ] XP-01 Automated file-name check (TDD 9.5).
- [ ] XP-02 UI base checked at 4:3, 16:10, 16:9 and 19.5:9 with safe areas (TDD 9.3).
- [ ] XP-03 Keyboard, mouse and touch mapped to shared intents (TDD 9.2).
- [ ] XP-04 Pause, resume, focus loss and kill-while-saving tested on Android (TDD 9.7).

### PvP-ready design (ADR-0012, O7) — no server or network code
- [ ] ON-01 (M1) Globally unique creature instance IDs in saves.
- [ ] ON-02 (M1) `content_version` in saves.
- [ ] ON-03 (M1) Pause and resume handled in one place in Application.
- [ ] ON-04 (M2) Battle Engine resolves a turn from both sides' actions; the AI acts from outside.
- [ ] ON-05 (M2) Own random generator per battle; battle state to plain data and back.
- [ ] ON-06 (M2) Battle screen built from events and able to wait for a late result.

### Replaceable feature rules (ADR-0013, A10)
- [ ] MOD-01 (M1) A save with unknown content IDs is reported as "missing content" and kept, not treated as broken.
- [ ] MOD-02 (M2) `BattleRules`, `CaptureRules` and `BattleAi` chosen in one place, each with a shared contract test and one test replacement with original content.
- [ ] MOD-03 (M2) Creature pictures and battle labels (name, colour) come from data, with a fallback for unknown labels.
- [ ] MOD-04 (after the Vertical Slice) Items and `GrowthRules`.

## Definition of Done
- Acceptance criteria are met.
- Relevant tests/checks actually ran and results are reported.
- No known blocker is hidden.
- Documentation and task status are updated.
- Changes are reviewable and committed with a meaningful message.
