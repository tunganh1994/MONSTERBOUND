# TECHNICAL DESIGN DOCUMENT (TDD)

**Status:** Draft — cần technical validation tại Milestone 0.

## 1. Technology baseline
- Engine: Godot 4.7.2 Standard cho prototype M0.2 (ADR-0001). Đánh giá lại 4.8.x trước Foundation.
- Language: GDScript.
- Rendering: thử Mobile trước, so với Compatibility trên Android thật; chưa khóa (ADR-0002).
- Platforms: Windows và Android, màn hình ngang (ADR-0003). iOS để giai đoạn sau.
- Data: Godot Resources chỉ cho nội dung đóng gói cùng game; JSON là định dạng save chính (ADR-0005) và dùng cho import/export.
- Version control: Git + GitHub.
- Automated tests: GUT 9.7.1, dùng với Godot 4.7.x (ADR-0007).

Không cập nhật engine/plugin một cách tùy tiện sau khi project đã pin version.

## 2. Architecture
Layering đã duyệt (ADR-0004):
- Presentation: scenes, UI, animation, input feedback.
- Application: use cases/orchestration.
- Domain: battle rules, creature progression, inventory and quest rules.
- Infrastructure: save, repositories, file access, platform adapters.

Dependency direction: Presentation → Application → Domain; Infrastructure implements ports/interfaces needed by application/domain. Domain không phụ thuộc UI hoặc Scene Tree. Không tạo abstraction khi chưa có nhu cầu cụ thể.

## 3. Suggested repository structure
```text
MONSTERBOUND/
├── CLAUDE.md
├── README.md
├── project.godot                 # created at Milestone 0
├── addons/
├── assets/
│   ├── audio/
│   ├── fonts/
│   ├── materials/
│   ├── sprites/
│   ├── textures/
│   └── models/
├── content/
│   ├── creatures/
│   ├── moves/
│   ├── abilities/
│   ├── items/
│   ├── quests/
│   └── localization/
├── scenes/
│   ├── boot/
│   ├── world/
│   ├── battle/
│   └── ui/
├── scripts/
│   ├── core/
│   ├── domain/
│   ├── application/
│   ├── infrastructure/
│   └── presentation/
├── tests/
├── tools/
└── docs/
```

## 4. Core services
Candidate services, not a mandate to create all of them immediately:
- GameBootstrap
- SceneRouter
- EventBus (only for decoupled notifications; avoid using it as a service locator)
- SaveService
- ContentRepository
- SettingsService
- AudioService

Avoid one global GameManager owning unrelated systems.

## 5. Definition data vs runtime data
Definition data is static design content:
- CreatureDefinition
- MoveDefinition
- AbilityDefinition
- ItemDefinition

Runtime data is mutable per save:
- CreatureInstance
- InventoryEntry
- QuestProgress
- PlayerProgress

Use stable string IDs. Never persist array indexes or scene node references. Instances reference definitions by ID and do not copy species stats (ADR-0006).

Vertical slice: combat stats are fixed per definition. Inventory, XP, leveling and evolution are deferred.

Example (illustrative JSON, not yet a final schema):
```json
{
  "schema_version": 1,
  "id": "creature.ember_fox",
  "display_name_key": "CREATURE_EMBER_FOX_NAME",
  "types": ["flame"],
  "base_stats": {
    "hp": 45,
    "attack": 60,
    "defense": 40,
    "special_attack": 55,
    "special_defense": 45,
    "speed": 70
  }
}
```

Before large-scale content production, define formal schemas, validators, localization rules and migration policy.

## 6. Battle engine
Keep battle rules independent of scene tree and UI.
Suggested components:
- BattleState
- BattleAction / command model
- TurnOrderResolver
- DamageCalculator
- EffectResolver
- AbilityDispatcher
- StatusEffectProcessor
- BattleEndResolver
- BattleAI

UI submits player intent; application validates it; domain resolves it; presentation renders events/results. AI must use the same action validation and resolution pathway. The vertical slice includes basic wild-battle AI. Capture is a battle action with success and failure outcomes, and a full party must be handled.

Use deterministic/random-seed injection where practical so battle logic can be tested reproducibly.

## 7. World
- 3D world root.
- CharacterBody3D for collision/movement if appropriate.
- 2D sprite presentation for player and NPCs.
- Camera and sprite sorting need an early technical prototype.
- Use area/scene streaming only when profiling justifies it.
- Keep map/interaction IDs stable.

## 8. Save system
- Store in Godot `user://` as JSON (ADR-0005). Do not use Godot Resources as the main save format.
- Include `save_version` and game/content compatibility metadata.
- Write to temporary file, validate, then replace active save.
- Keep backup/recovery path.
- Implement migrations explicitly.
- Never save transient node references or absolute machine paths.
- Validate structure, types, ranges and IDs before data enters the domain; JSON numbers load as floats, so restore integers explicitly.
- Test interrupted writes, corrupted saves and migration.

## 9. Input and platform
- Use Godot InputMap actions, not hard-coded key checks throughout gameplay.
- Abstract input intent from device-specific controls.
- Android UI must account for safe areas and touch target sizes.
- Shared code must not call platform-specific APIs directly; keep them behind adapters.
- Verify export templates, permissions, signing and device install early.
- Test on physical Android hardware; emulator-only testing is insufficient.

## 10. Performance
Initial targets are provisional:
- Windows: 60 FPS target.
- Android: 30 FPS baseline, 60 FPS on capable devices.
Report average FPS, 1% low FPS, P95 frame time and RAM.
Measure frame time, memory, loading time, draw calls and battery/thermal behavior.
Do not promise performance until tested on a defined device matrix.

## 11. Testing strategy
- Unit: domain calculations and state transitions.
- Integration: repositories, save/load, content validation.
- Scene smoke tests: boot, scene transitions, input.
- Gameplay tests: battle, capture, progression.
- Platform checks: Windows export and Android install/run.
- Regression tests for every bug fixed.

## 12. Security and robustness
- Never execute arbitrary code from content files.
- Validate IDs, references, numeric ranges and enum values.
- Handle missing assets/content gracefully in development builds.
- Do not commit secrets or Android signing credentials.
- Keep third-party licenses recorded.

## 13. Milestone 0 decisions to validate
1. Exact Godot stable version for Foundation (4.7.2 or 4.8.x).
2. Renderer choice after Windows/Android prototype.
3. GDScript-only baseline vs any C# requirement.
4. Android minimum OS/device tier.
5. Landscape vs portrait: đã chốt màn hình ngang (ADR-0003).
6. CI feasibility.
7. HD-2D camera/sprite pipeline proof of concept.
