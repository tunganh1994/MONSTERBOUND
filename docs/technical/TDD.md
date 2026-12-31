# TECHNICAL DESIGN DOCUMENT (TDD)

**Status:** Draft — cần technical validation tại Milestone 0.

## 1. Technology baseline
- Engine: Godot 4.7.2 Standard cho prototype M0.2 (ADR-0001). Đánh giá lại 4.8.x trước Foundation.
- Language: GDScript.
- Rendering: thử Mobile trước, so với Compatibility trên Android thật; chưa khóa (ADR-0002).
- Platforms: Windows, Android và iOS là ba nền tảng phát hành chính thức, một codebase (ADR-0008). Build và kiểm thử iOS chờ môi trường macOS/Xcode.
- Android và iOS (iPhone, iPad) đều dùng màn hình ngang (P2, P12).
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
├── AGENTS.md
├── CLAUDE.md
├── README.md
├── project.godot
├── addons/
├── assets/
│   ├── art/                      # concept, review, approved art by asset ID (G18)
│   ├── characters/               # approved character sprites the game loads (G28)
│   ├── placeholder/              # temporary art
│   ├── audio/
│   ├── fonts/
│   ├── materials/
│   ├── sprites/
│   ├── textures/
│   └── models/
├── content/
│   ├── creatures/
│   ├── encounters/
│   ├── types/
│   ├── moves/
│   ├── abilities/
│   ├── items/
│   ├── quests/
│   └── localization/
├── scenes/
│   ├── prototype/                # M0.2 benchmark only
│   ├── demo/                     # DEMO-001
│   ├── boot/
│   ├── world/
│   ├── battle/
│   └── ui/
├── scripts/
│   ├── core/
│   ├── domain/
│   ├── application/
│   ├── infrastructure/
│   ├── presentation/
│   └── prototype/                # M0.2 benchmark only
├── shaders/
├── prototypes/                   # separate experiments
├── tests/
├── tools/
└── docs/
```

Not every folder exists yet; create one when it is needed.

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

Each creature instance ID is globally unique, not a per-save counter (O7, ADR-0012).

Use stable string IDs. Never persist array indexes or scene node references. Instances reference definitions by ID and do not copy species stats (ADR-0006).

Vertical slice: combat stats are fixed per definition. Inventory, XP, leveling and evolution are deferred.

Fields used only by one rule set, such as types, sit in a section owned by that rule set, which validates it (A10, ADR-0013).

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

PvP-ready rules (O7, ADR-0012): a turn is resolved from the actions of both sides, and the AI supplies its action from outside; each battle owns its random generator; battle state converts to plain data and back; the screen is built from events.

Use deterministic/random-seed injection where practical so battle logic can be tested reproducibly.

## 7. World
- 3D world root.
- CharacterBody3D for collision/movement if appropriate.
- 2D sprite animation for player, NPCs and creatures, shown with Sprite3D in the 3D world (ADR-0011). No 3D character models (G29).
- Outline method, anti-aliasing, and polygon budgets for the environment are chosen from prototype measurements. Character colors must not wash out under scene light, fog or tonemapping.
- Outdoor camera (G25): about 28° down, 20° vertical field of view, 11.33 m visible height at the target, main character about 27% of screen height. Values live in `AreaCamera`.
- Camera and sprite sorting need an early technical prototype.
- Use area/scene streaming only when profiling justifies it.
- Keep map/interaction IDs stable.

### 7.1 Character movement and animation
Yêu cầu của Product Owner (G14, 2026-12-27), áp dụng cho prototype M0.2.

> **Cập nhật 2026-12-29 (G29):** nhân vật là 2D, bốn hướng vẽ. Đổi hướng là chuyển sang hình của hướng mới, không xoay mượt; các dòng về nội suy góc xoay và AnimationTree cho khung xương không còn áp dụng. Chuẩn dáng đi là G27, xem [WALK_ANIMATION_GUIDE](../art/WALK_ANIMATION_GUIDE.md).

- **Hướng:** toàn bộ cơ thể quay theo hướng di chuyển; đầu, thân và mắt thống nhất. Không nhìn về camera, đầu không xoay độc lập. Tối thiểu 4 hướng, ánh xạ nhất quán theo camera hoặc thế giới.
- **Đi bộ:** chân luân phiên, tay ngược nhịp chân, trọng tâm chuyển động nhẹ, đầu tương đối ổn định, không trượt chân, không lơ lửng hoặc nảy quá mức. Khăn, túi và phụ kiện chuyển động phụ nhẹ.
- **Đứng nghỉ:** giữ hướng cuối cùng, có thể thở nhẹ, không tự xoay đầu.
- **Đổi hướng:** đầu và thân cùng xoay, nhanh, không giật và không xoay 360 độ ngoài ý muốn.
- **Kỹ thuật Product Owner đề xuất:** AnimationTree, state machine, hướng theo di chuyển, nội suy góc xoay và animation blending. Thay đổi lớn phải được đề xuất trước.

Video nghiệm thu phải có đủ 7 tình huống:
1. Đứng yên 3 giây.
2. Đi thẳng liên tục 5 giây.
3. Đi trái rồi đổi sang phải.
4. Đi tiến rồi đổi sang lùi.
5. Đi đường chéo, nếu hệ thống hỗ trợ.
6. Đi một đoạn rồi dừng đột ngột.
7. Đi một đoạn rồi đổi hướng liên tục.

## 8. Save system
- Store in Godot `user://` as JSON (ADR-0005). Do not use Godot Resources as the main save format.
- Include `save_version` and `content_version` (O7), plus other compatibility metadata when needed.
- Write to temporary file, validate, then replace active save.
- Keep backup/recovery path.
- Implement migrations explicitly.
- Never save transient node references or absolute machine paths. Never hard-code Windows or other OS paths; use `user://` with `/`.
- Validate structure, types, ranges and IDs before data enters the domain; JSON numbers load as floats, so restore integers explicitly.
- Test interrupted writes, corrupted saves and migration.

## 9. Cross-platform requirements
Áp dụng từ M1 (Foundation, trước đây gọi là M0.3) cho Windows, Android và iOS (ADR-0008). M0.2 giữ nguyên phạm vi đã duyệt.

### 9.1 Gameplay logic
- Domain và luật chơi không kiểm tra hệ điều hành, không đọc file, input hoặc kích thước màn hình.
- Cùng dữ liệu đầu vào và random seed phải cho cùng kết quả trên mọi nền tảng.

### 9.2 Input
- Dùng Godot InputMap, không kiểm tra phím trực tiếp trong gameplay.
- Bàn phím, chuột và cảm ứng được đổi thành cùng một intent (di chuyển, tương tác, xác nhận, hủy) trước khi tới Application.
- Mọi chức năng phải dùng được chỉ bằng cảm ứng. Không có chức năng chỉ dựa vào hover, chuột phải hoặc phím tắt.
- Nút Back chỉ có trên Android, nên mọi màn hình cần nút quay lại nhìn thấy được.

### 9.3 UI và màn hình
- Dùng anchor và container, không đặt vị trí cứng theo một độ phân giải.
- Kiểm tra ở các tỷ lệ 4:3, 16:10, 16:9 và 19,5:9.
- Đọc safe area từ `DisplayServer`; nút và chữ quan trọng nằm trong safe area, còn nền có thể tràn ra ngoài.
- Bố cục cập nhật khi kích thước cửa sổ đổi lúc đang chạy. Windows và iPad đều có trường hợp này.
- Khung hình camera 3D phải được kiểm tra ở 4:3, để không lộ mép bản đồ hoặc che nhân vật.
- Nút cảm ứng đủ lớn trên điện thoại.

### 9.4 Save và đường dẫn
- Chỉ dùng `user://` cho dữ liệu ghi và `res://` cho nội dung đóng gói, với dấu `/`.
- Không có ổ đĩa, thư mục người dùng hoặc dấu `\` trong code và dữ liệu.

### 9.5 Tên file
- File trong project Godot dùng `snake_case` chữ thường. Ngoại lệ: tài liệu, file của addon, và kho hình tham khảo `assets/art/` dùng ID như `CHAR-001_ARIS` theo [Asset Naming Convention](../art/ASSET_NAMING_CONVENTION.md) (G18). File mà game nạp trực tiếp vẫn theo `snake_case`.
- Đường dẫn tham chiếu phải khớp chính xác chữ hoa và chữ thường. Windows bỏ qua sai khác này, nhưng gói game đã export thì không.
- Không có hai file chỉ khác nhau ở chữ hoa và chữ thường.
- Foundation có kiểm tra tự động cho ba quy tắc trên.

### 9.6 API riêng của nền tảng
- Code dùng chung không gọi trực tiếp API riêng của một nền tảng; phần đó nằm sau adapter ở Infrastructure.
- Chỉ tạo adapter khi có tính năng cần. Không bọc lại những API mà Godot đã hỗ trợ trên cả ba nền tảng.
- Plugin native phải hỗ trợ cả Android và iOS, hoặc có cách thay thế, trước khi được đề xuất.

### 9.7 Vòng đời ứng dụng

Bảng này áp dụng cho chơi offline. Trong trận PvP sau này, máy chủ không dừng theo máy người chơi (O5, ADR-0012).

| Sự kiện | Thông báo của Godot | Nền tảng | Cách xử lý |
|---|---|---|---|
| Tạm dừng | `NOTIFICATION_APPLICATION_PAUSED` | Android, iOS | Dừng game và âm thanh, hoàn tất ghi save đang dở |
| Tiếp tục | `NOTIFICATION_APPLICATION_RESUMED` | Android, iOS | Mở lại ở trạng thái tạm dừng, không tính thời gian đã trôi qua |
| Mất focus | `NOTIFICATION_APPLICATION_FOCUS_OUT` | Cả ba | Nhả mọi phím và điểm chạm đang giữ. Không coi là thoát game |
| Có lại focus | `NOTIFICATION_APPLICATION_FOCUS_IN` | Cả ba | Nhận input trở lại |

- iOS chỉ cho khoảng 5 giây sau khi tạm dừng, nên save phải ngắn và không được dựa vào thời điểm này làm điểm lưu duy nhất.
- Game phải chịu được việc bị hệ điều hành tắt khi đang chạy nền.

### 9.8 Kiểm chứng theo nền tảng
- Render và hiệu năng được đo riêng trên từng nền tảng. Không suy ra kết quả iOS từ Android.
- Cấu hình đồ họa có thể khác nhau theo nền tảng; luật chơi và save thì không.
- Kiểm tra export template, quyền, ký app và cài đặt sớm.
- Thử trên máy Android thật, và trên iPhone, iPad thật khi có bản build. Chỉ dùng emulator hoặc simulator là không đủ.

## 10. Performance
Initial targets are provisional:
- Windows: 60 FPS target.
- Android: 30 FPS baseline, 60 FPS on capable devices.
- iOS: mục tiêu chưa chốt; đặt sau lần đo đầu tiên trên iPhone và iPad thật.
Report average FPS, 1% low FPS, P95 frame time and RAM.
Measure frame time, memory, loading time, draw calls and battery/thermal behavior.
Do not promise performance until tested on a defined device matrix.

## 11. Testing strategy
- Unit: domain calculations and state transitions.
- Integration: repositories, save/load, content validation.
- Scene smoke tests: boot, scene transitions, input.
- Gameplay tests: battle, capture, progression.
- Platform checks: Windows export and Android install/run at each milestone; iOS build, install and run when macOS/Xcode is available, and always at the iOS Release Gate.
- Cross-platform checks without a Mac: file-name check, UI at the ratios in 9.3, pause/resume and kill-while-saving on Android.
- Regression tests for every bug fixed.

## 12. Security and robustness
- Never execute arbitrary code from content files.
- Validate IDs, references, numeric ranges and enum values.
- Handle missing assets/content gracefully in development builds.
- Do not commit secrets, Android signing credentials, or Apple certificates and provisioning profiles.
- Keep third-party licenses recorded.

## 13. Milestone 0 decisions to validate
1. Exact Godot stable version for Foundation (4.7.2 or 4.8.x).
2. Renderer choice after Windows/Android prototype.
3. GDScript-only baseline: đã chốt, chưa cần C# (E1).
4. Android minimum OS/device tier.
5. Landscape vs portrait: đã chốt màn hình ngang cho Android và iOS (ADR-0008).
6. CI feasibility.
7. Camera and 2D sprite pipeline in the 3D scene, proof of concept.
