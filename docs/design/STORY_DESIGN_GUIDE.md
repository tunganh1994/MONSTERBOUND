# TÀI LIỆU ĐỊNH HƯỚNG CỐT TRUYỆN VÀ THIẾT KẾ

- **Nguồn:** cuộc trò chuyện ChatGPT do Product Owner chia sẻ, https://chatgpt.com/s/t_6b30e5b51b6c8191a5820e9ea1a63d21
- **Ngày lưu:** 2026-12-27
- **Mục đích:** tài liệu Product Owner yêu cầu bám theo khi viết cốt truyện, thiết kế game và lên các bước làm.
- **Khi khác với quyết định đã duyệt:** theo [Decision Register](../decisions/DECISION_REGISTER.md) và ADR cho tới khi Product Owner quyết định khác.
- **Cách lưu:** nội dung bên dưới giữ nguyên văn, không sửa ý. Chỉ dàn lại dòng cho cây thư mục, sơ đồ và JSON vì trang gốc dồn chúng thành một dòng, và bỏ các nhãn giao diện của trang. Các câu như "mình", "Claude cần làm" là lời trong bản gốc.

### Những chỗ trong bản gốc không còn đúng (cập nhật 2026-12-29)

Phần này do Claude thêm, không thuộc bản gốc. Khi đọc, dùng cột bên phải.

| Bản gốc viết | Đang áp dụng |
|---|---|
| Nhân vật và sinh vật pixel art, consistent pixel scale | 2D nét rõ, cel shading, không pixel art; người khoảng 2,5 đầu (G25, G29) |
| Nền tảng Windows và Android | Windows, Android và iOS (P1-W, P1-A, P1-I) |
| Không có PvP trong bản đầu | Vẫn đúng. PvP online làm sau Vertical Slice, và bản offline phải thiết kế sẵn (O1, O7) |
| Milestone 0 là Foundation, 1 là prototype, 5 là Vertical Slice | M0 kiểm chứng kỹ thuật, M1 Foundation, M2 vòng chơi, M3 Vertical Slice ([MILESTONES](../planning/MILESTONES.md)) |
| Vertical Slice có hai tuyến đường, dungeon, Gym, 15–25 sinh vật, 10–20 trainer | Một khu vực nhỏ, trọn vòng chơi (V1) |
| Inventory, tiến hóa, kinh nghiệm trước hoặc trong Vertical Slice | Sau Vertical Slice (V2, V5, V9) |
| Domain phụ thuộc Infrastructure; thư mục `autoload/`, `core/`, `features/` | Infrastructure phục vụ Application và Domain; thư mục theo bốn lớp (A1, ADR-0004, TDD mục 3) |
| Nhánh Git `main`, `develop`, `feature/*` | Theo [WORKFLOW](../WORKFLOW.md#git-recommendation) |
| Người chơi tự chọn tên, giới tính, ngoại hình | Chưa quyết định: nhân vật chính hiện là Aris (G20), xem S1 |
| Tiếng Anh trước | Chưa quyết định, xem S2 |

---

Chốt định hướng: chúng ta sẽ xây dựng một dự án Massive HD-2D Monster RPG, phát triển bằng Godot 4, hỗ trợ Windows và Android, lấy quy mô nội dung và chiều sâu gameplay của Pokémon Boundless Black 2 làm chuẩn tham chiếu.

Mình sẽ thiết kế dự án theo tư duy phát triển game thương mại, không phải một project demo ghép các tính năng lại với nhau.

Có một quyết định kiến trúc quan trọng: HD-2D sẽ được triển khai theo hướng 2D character + 3D environment + lighting, thay vì chỉ sử dụng pixel art 2D với shader. Điều này giúp thế giới có chiều sâu, hiệu ứng ánh sáng, bóng đổ, thời tiết và camera linh hoạt hơn.

| PROJECT | ART DIRECTION | ENGINE | PLATFORMS |
|---|---|---|---|
| MONSTERBOUND | HD-2D | Godot 4.x | Windows + Android |

Tên MONSTERBOUND hiện là tên mã dự án, có thể thay đổi sau.

## 1. Những quyết định thiết kế cốt lõi

| Hạng mục | Quyết định |
|---|---|
| Thể loại | Monster Collecting RPG |
| Quy mô | Massive RPG |
| Góc nhìn | 3D perspective, nhân vật 2D |
| Chiến đấu | Turn-based |
| Khám phá | Open zones, connected world |
| Bản đồ | Nhiều vùng địa lý |
| Creature | Thiết kế nguyên bản |
| Tiến trình | Story + Gym-equivalent + League |
| Hậu game | Legendary quests, tournaments, exploration |
| Multiplayer | Chưa triển khai trong phiên bản đầu |
| Ngôn ngữ | Tiếng Anh trước, hỗ trợ localization |
| Nền tảng | Windows và Android |

Một điểm cần thống nhất: Multi-platform không đồng nghĩa với Multiplayer. Phiên bản đầu sẽ hỗ trợ nhiều nền tảng nhưng chơi đơn offline. Điều này giúp tránh phải xây dựng backend, tài khoản, đồng bộ dữ liệu và chống gian lận ngay từ đầu.

## 2. Phân chia tài liệu

Mình sẽ giao Claude hai tài liệu chính:

- GDD – Game Design Document: Game có gì, chơi như thế nào, thế giới ra sao, hệ thống nào cần tồn tại.
- TDD – Technical Design Document: Game được xây dựng bằng công nghệ gì, kiến trúc ra sao, dữ liệu được quản lý như thế nào, các module giao tiếp với nhau thế nào.

Hai tài liệu này phải được coi là nguồn yêu cầu chính thức của dự án. Claude không được tự ý thay đổi thiết kế cốt lõi mà không thông qua phê duyệt.

## 3. Game Design Document (GDD)

### GAME DESIGN DOCUMENT (GDD)

#### Project MONSTERBOUND

**Version:** 1.0  
**Status:** Initial Design Baseline  
**Genre:** Monster Collecting / Turn-based RPG / Adventure  
**Engine:** Godot 4.x  
**Platforms:** Windows PC / Android  
**Visual Direction:** HD-2D  
**Game Mode:** Single-player Offline

---

### PART I — GAME VISION

#### 1.1. Vision Statement

MONSTERBOUND là một game nhập vai phiêu lưu, nơi người chơi khám phá một thế giới rộng lớn, thu thập và huấn luyện các sinh vật có sức mạnh đặc biệt, tham gia những trận chiến chiến thuật và khám phá các bí mật của thế giới.

Trò chơi hướng tới trải nghiệm:

- Khám phá thế giới có chiều sâu.
- Thu thập hàng trăm sinh vật độc đáo.
- Xây dựng đội hình với nhiều chiến thuật.
- Tham gia các giải đấu và thử thách.
- Theo đuổi một cốt truyện dài với nhiều nhân vật.
- Tiếp tục khám phá sau khi hoàn thành cốt truyện chính.

Tham chiếu về quy mô và cấu trúc gameplay: Pokémon Black 2, Pokémon Boundless Black 2, Pokémon HeartGold/SoulSilver và các JRPG phong cách HD-2D.

Không sao chép nhân vật, Pokémon, tên gọi, cốt truyện, âm nhạc, sprite hoặc tài sản có bản quyền của các trò chơi tham chiếu.

#### 1.2. Core Pillars

##### Pillar 1 — Exploration

Người chơi luôn có lý do để khám phá:

- Thành phố.
- Làng mạc.
- Rừng.
- Hang động.
- Núi.
- Biển và đảo.
- Di tích cổ.
- Khu vực bí mật.

##### Pillar 2 — Collection

Thu thập và hoàn thiện bộ sưu tập sinh vật:

- Sinh vật thông thường.
- Sinh vật hiếm.
- Sinh vật có nhiều hình thái.
- Sinh vật tiến hóa.
- Sinh vật huyền thoại.
- Sinh vật sự kiện.

##### Pillar 3 — Strategic Combat

Chiến đấu dựa trên chiến thuật:

- Elemental types.
- Physical / Special damage.
- Status conditions.
- Abilities.
- Passive effects.
- Weather.
- Terrain.
- Held items.
- Team synergy.

##### Pillar 4 — Long-term Progression

Người chơi có thể tiếp tục phát triển sau khi kết thúc câu chuyện:

- League.
- Rematch.
- Battle facilities.
- Legendary quests.
- Hidden dungeons.
- Competitive AI challenges.
- Collection completion.

---

### PART II — WORLD DESIGN

#### 2.1. World Overview

Thế giới được chia thành nhiều vùng địa lý lớn (Regions).

Mỗi Region bao gồm:

- Capital City.
- Towns.
- Routes.
- Dungeons.
- Gyms hoặc các thử thách tương đương.
- Historical locations.
- Legendary locations.

Các vùng được kết nối thông qua:

- Đường bộ.
- Đường biển.
- Phương tiện di chuyển.
- Các cổng kết nối.
- Những tuyến đường mở khóa theo tiến trình.

#### 2.2. World Structure

Thiết kế thế giới theo mô hình Connected Open World.

Không bắt buộc toàn bộ bản đồ phải được tải cùng lúc.

Người chơi có thể di chuyển giữa các khu vực thông qua World Transition.

Cấu trúc dự kiến:

WORLD

- Region 01
   - Capital
   - Town A
   - Town B
   - Forest
   - Cave
   - Mountain
   - Gym 01-08
   - League
- Region 02
   - Capital
   - Town A
   - Town B
   - Coast
   - Island
   - Ruins
   - Gym 01-08
   - League
- Region 03+
   - Các khu vực mới được mở khóa theo tiến trình.

Quy mô mục tiêu dài hạn:

- 4–6 Regions.
- 25–40 settlements.
- 100+ explorable maps.
- 8 thử thách huy hiệu hoặc tương đương mỗi Region.
- Nhiều khu vực bí mật và dungeon.
- 500+ creature designs khi dự án đạt quy mô hoàn chỉnh.

Các con số trên là mục tiêu sản xuất dài hạn, không phải yêu cầu phải hoàn thành trong bản đầu tiên.

#### 2.3. World Progression

Không mở toàn bộ thế giới ngay từ đầu.

Sử dụng progression gates:

- Story gates.
- Key items.
- Traversal abilities.
- Special quest requirements.
- Battle achievements.

Ví dụ:

Người chơi không thể đi qua vùng núi bị phong tỏa cho tới khi hoàn thành nhiệm vụ tại thành phố gần đó.

Các tuyến đường bí mật có thể được mở khóa sau khi hoàn thành main story.

#### 2.4. World Interaction

Tương tác với:

- NPC.
- Signs.
- Chests.
- Doors.
- Shops.
- Healing stations.
- Quest objects.
- Environmental puzzles.
- Hidden collectibles.

Tất cả tương tác phải hỗ trợ cả bàn phím và màn hình cảm ứng.

---

### PART III — STORY DESIGN

#### 3.1. Narrative Concept

Tên thế giới: AETHERIA.

AETHERIA là một thế giới nơi con người và các sinh vật được gọi là Eidolon cùng tồn tại.

Eidolon là những sinh vật mang trong mình năng lượng tự nhiên. Chúng có thể hình thành mối liên kết với con người thông qua quá trình huấn luyện và đồng hành.

Từ xa xưa, thế giới được duy trì bởi các nguồn năng lượng nguyên thủy. Tuy nhiên, một tổ chức bí mật đang tìm cách kiểm soát những nguồn năng lượng này nhằm thay đổi trật tự tự nhiên.

Người chơi sẽ dần phát hiện rằng các hiện tượng bất thường tại nhiều vùng đất đều có chung một nguyên nhân.

#### 3.2. Main Characters

##### Player

Nhân vật chính do người chơi tùy chỉnh:

- Name.
- Gender presentation.
- Appearance presets.
- Outfit.
- Starting companion.

##### Rival

Một người bạn đồng hành có quan điểm khác với nhân vật chính.

Rival không chỉ xuất hiện để chiến đấu mà còn tham gia vào các sự kiện quan trọng.

##### Professor

Nhà nghiên cứu về Eidolon và mối quan hệ giữa con người với sinh vật.

##### Antagonist Organization

Một tổ chức có mục tiêu kiểm soát nguồn năng lượng nguyên thủy.

Tổ chức này cần có:

- Leader.
- Executive members.
- Field agents.
- Research division.
- Multiple story arcs.

#### 3.3. Story Structure

##### Chapter 1 — Awakening

- Giới thiệu thế giới.
- Nhận Eidolon đầu tiên.
- Học cách chiến đấu.
- Gặp Rival.
- Khám phá khu vực đầu tiên.

##### Chapter 2 — First Journey

- Bắt đầu hành trình.
- Thử thách đầu tiên.
- Phát hiện hiện tượng bất thường.
- Gặp các thành viên đầu tiên của tổ chức phản diện.

##### Chapter 3 — The Hidden Network

- Khám phá âm mưu.
- Tìm hiểu lịch sử các nguồn năng lượng.
- Mở khóa khu vực mới.
- Đối đầu các Executive.

##### Chapter 4 — Regional Crisis

- Các vùng đất xảy ra biến động.
- Những sinh vật huyền thoại bắt đầu xuất hiện.
- Rival có những lựa chọn riêng.
- Người chơi phát hiện bí mật của tổ chức.

##### Chapter 5 — Final Confrontation

- Xâm nhập căn cứ chính.
- Đối đầu Leader.
- Giải quyết khủng hoảng.
- Hoàn thành cốt truyện chính.

##### Chapter 6 — Beyond the Story

- Mở rộng khu vực khám phá.
- Legendary quests.
- Tournament.
- Rematch.
- Hidden dungeons.
- Những bí mật chưa được giải đáp.

Ghi chú: Đây là narrative framework. Các chương cần được viết thành kịch bản chi tiết, có dialogue, cutscene, quest conditions và branching flags trước khi sản xuất nội dung.

---

### PART IV — CREATURE SYSTEM

#### 4.1. Creature Concept

Tên gọi chính thức trong game: Eidolon.

Mỗi Eidolon có:

- Unique ID.
- Name.
- Elemental Types.
- Base Stats.
- Abilities.
- Moves.
- Evolution data.
- Growth rate.
- Catch rate.
- Rarity.
- Visual assets.
- Lore description.

#### 4.2. Elemental Types

Hệ thống Type phải hỗ trợ dữ liệu mở rộng.

Các Type ban đầu dự kiến:

- Neutral.
- Flame.
- Aqua.
- Flora.
- Volt.
- Frost.
- Earth.
- Wind.
- Stone.
- Toxic.
- Mind.
- Shadow.
- Radiant.
- Spirit.
- Metal.
- Dragon.

Không hard-code toàn bộ Type Chart trong Battle Logic.

Type effectiveness phải được lưu trong database và có thể thay đổi mà không cần sửa Battle Engine.

#### 4.3. Base Stats

Mỗi Eidolon có sáu chỉ số:

- HP.
- Attack.
- Defense.
- Special Attack.
- Special Defense.
- Speed.

Cần phân biệt:

- Base Stats: Chỉ số cơ bản của loài.
- Individual Values: Chỉ số tiềm năng riêng của cá thể.
- Training Values: Chỉ số tích lũy qua quá trình huấn luyện.
- Nature: Tính cách ảnh hưởng đến chỉ số.
- Level: Cấp độ.

Công thức tính stat phải được tập trung trong một module và có thể cấu hình.

#### 4.4. Abilities

Mỗi Eidolon có thể có:

- Primary Ability.
- Secondary Ability.
- Hidden Ability.

Ability có thể kích hoạt:

- On battle start.
- On switch in.
- Before damage.
- After damage.
- On status applied.
- On faint.
- On turn end.
- On weather change.

Không triển khai Ability bằng cách tạo hàng trăm điều kiện if/else trong Battle Manager.

Sử dụng event-driven ability system.

#### 4.5. Moves

Mỗi Move có:

- ID.
- Name.
- Type.
- Category.
- Power.
- Accuracy.
- PP.
- Priority.
- Target.
- Effects.
- Animation.
- Description.

Move categories:

- Physical.
- Special.
- Status.

Move Effects cần hỗ trợ:

- Damage.
- Healing.
- Stat changes.
- Status application.
- Multi-hit.
- Recoil.
- Drain.
- Weather changes.
- Terrain changes.
- Forced switching.
- Field effects.

#### 4.6. Evolution

Evolution có thể dựa trên:

- Level.
- Item.
- Friendship.
- Time.
- Location.
- Special conditions.
- Quest completion.
- Trading (nếu được bổ sung về sau).

Evolution data phải được quản lý riêng.

#### 4.7. Creature Collection

Các chức năng:

- Catch.
- Release.
- Rename.
- Inspect.
- Compare.
- Favorite.
- Party management.
- Storage.
- Search.
- Sort.
- Dex completion.

Party capacity mặc định: 6.

Storage có thể mở rộng theo cấu hình.

---

### PART V — BATTLE SYSTEM

#### 5.1. Battle Modes

Hỗ trợ:

- Wild battle.
- Trainer battle.
- Rival battle.
- Gym battle.
- Boss battle.
- Legendary battle.
- Tournament battle.

Double Battle có thể triển khai ở giai đoạn mở rộng.

#### 5.2. Battle Flow

1. Initialize battle.
2. Determine turn order.
3. Resolve entry abilities.
4. Execute player action.
5. Execute opponent action.
6. Resolve damage and effects.
7. Resolve status and end-of-turn effects.
8. Check faint conditions.
9. Request next action or finish battle.

#### 5.3. Damage Calculation

Battle Engine phải có công thức damage riêng.

Công thức tham khảo để thiết kế:

Damage = BaseDamage × CriticalModifier × RandomModifier × STAB × TypeEffectiveness × OtherModifiers

Các thành phần phải được kiểm thử độc lập.

Không phụ thuộc vào UI để tính toán sát thương.

#### 5.4. Battle Mechanics

- STAB.
- Type effectiveness.
- Critical hits.
- Accuracy.
- Evasion.
- Priority.
- Status conditions.
- Stat stages.
- Abilities.
- Held items.
- Weather.
- Terrain.
- Battle stages.
- Switching.
- Experience rewards.

#### 5.5. Status Conditions

Các trạng thái ban đầu:

- Burn.
- Poison.
- Bad Poison.
- Paralysis.
- Sleep.
- Freeze.
- Confusion.
- Flinch.

Thiết kế trạng thái phải có:

- Apply.
- Duration.
- Tick.
- Removal.
- Immunity.
- Interaction with abilities.

#### 5.6. AI System

Trainer AI có nhiều cấp độ:

Tier 1: Random valid move.

Tier 2: Type effectiveness awareness.

Tier 3: Evaluate expected damage and survival.

Tier 4: Consider switching, status and synergy.

Tier 5: Boss-specific strategies.

AI phải sử dụng cùng Battle Engine với người chơi.

Không tạo một hệ thống tính damage riêng cho AI.

---

### PART VI — TRAINER & PROGRESSION

#### 6.1. Progression

Người chơi phát triển thông qua:

- Experience.
- Levels.
- Evolution.
- Items.
- Team composition.
- Gym challenges.
- Story quests.
- Achievements.

#### 6.2. Gym System

Mỗi Gym có:

- Theme.
- Elemental specialization.
- Puzzle.
- Trainers.
- Gym Leader.
- Reward.
- Badge or equivalent progression token.

Gym Leader phải có đội hình được thiết kế riêng.

#### 6.3. League

League bao gồm:

- Qualification.
- Elite Four equivalent.
- Champion.

Champion có đội hình mạnh và chiến thuật riêng.

#### 6.4. Post-game

Mục tiêu:

- Legendary quests.
- Hidden areas.
- Stronger trainer rematches.
- Battle tower equivalent.
- Tournament.
- Collection completion.
- Rare encounter hunting.
- Optional storylines.

---

### PART VII — ITEMS & ECONOMY

#### 7.1. Item Categories

- Capture devices.
- Healing.
- Status recovery.
- Battle consumables.
- Evolution items.
- Held items.
- Key items.
- Collectibles.
- Quest items.

#### 7.2. Economy

Các nguồn tài nguyên:

- Trainer rewards.
- Quest rewards.
- Exploration.
- Selling items.
- Achievements.

Các điểm tiêu thụ:

- Shops.
- Healing supplies.
- Capture devices.
- Equipment and consumables.
- Special unlocks.

Cân bằng kinh tế cần được kiểm thử để tránh người chơi tích lũy tài nguyên quá dễ dàng.

---

### PART VIII — QUEST & DIALOGUE

#### 8.1. Quest Categories

- Main Quest.
- Side Quest.
- Character Quest.
- Collection Quest.
- Exploration Quest.
- Legendary Quest.
- Daily/Repeatable Quest (offline reset rules cần được xác định).

#### 8.2. Quest Structure

Mỗi Quest có:

- ID.
- Title.
- Description.
- Prerequisites.
- Objectives.
- Completion conditions.
- Rewards.
- Dialogue references.
- World state changes.

#### 8.3. Dialogue

Dialogue hỗ trợ:

- Multiple speakers.
- Portrait.
- Text speed.
- Player choices.
- Conditional branches.
- Quest triggers.
- Event triggers.
- Localization.

---

### PART IX — ART & AUDIO DIRECTION

#### 9.1. HD-2D Visual Direction

Định hướng:

- Pixel-art characters.
- Pixel-art creature sprites.
- 3D environments.
- Perspective camera.
- Dynamic lighting.
- Shadow casting.
- Volumetric atmosphere where affordable.
- Weather effects.
- Depth of field.
- Particle effects.

Không lạm dụng post-processing làm giảm độ rõ của pixel art.

#### 9.2. Character Design

Yêu cầu:

- Silhouette dễ nhận diện.
- Animation rõ ràng.
- Consistent pixel scale.
- Directional movement.
- Idle.
- Walk.
- Run.
- Interaction.
- Battle animations.

#### 9.3. Creature Design

Mỗi Eidolon cần:

- Front battle sprite hoặc model.
- Rear battle sprite nếu battle presentation yêu cầu.
- Overworld sprite hoặc model khi cần.
- Idle animation.
- Attack animation.
- Faint animation.
- Evolution presentation.

#### 9.4. Environment

Mỗi map có:

- Ground.
- Structures.
- Vegetation.
- Lighting.
- Props.
- Interactive objects.
- Collision.
- Navigation information.

#### 9.5. Audio

- Background music.
- Battle music.
- Town music.
- Dungeon ambience.
- UI sound effects.
- Battle sound effects.
- Creature sounds.
- Environmental ambience.

Toàn bộ audio phải có thể điều chỉnh trong Settings.

---

### PART X — USER EXPERIENCE

#### 10.1. Main UI

- Main Menu.
- Continue.
- New Game.
- Settings.
- Save / Load.

#### 10.2. Gameplay UI

- Party.
- Creature Details.
- Inventory.
- Creature Database.
- Quest Log.
- World Map.
- Settings.
- Save.

#### 10.3. Battle UI

- Active creature.
- HP.
- Level.
- Move selection.
- Move details.
- Switch.
- Item.
- Run.
- Battle log.

#### 10.4. Platform Controls

Windows:

- Keyboard.
- Mouse.
- Controller support as a later enhancement.

Android:

- Virtual directional pad.
- Contextual interaction button.
- Touch UI.
- Scalable interface.
- Safe area support.

Gameplay must not require a mouse on Windows or precise touch controls on Android.

---

### PART XI — GAME MODES & NON-GOALS

#### 11.1. Initial Release

- Single-player.
- Offline.
- Story progression.
- Exploration.
- Creature collection.
- Turn-based combat.
- Save/load.

#### 11.2. Explicit Non-Goals

Không đưa vào initial release:

- Online PvP.
- Online trading.
- Real-time multiplayer.
- Cloud accounts.
- Live service economy.
- Microtransactions.
- User-generated creature marketplace.

Những tính năng này cần một dự án backend riêng nếu được phê duyệt sau này.

---

### PART XII — QUALITY TARGETS

#### 12.1. Performance

Windows:

- Target 60 FPS.
- Stable frame pacing.
- Scalable rendering settings.

Android:

- Target 30 FPS minimum on defined baseline devices.
- 60 FPS target on capable devices.
- Adjustable quality presets.
- Memory-aware asset loading.
- Reduced shader and post-processing cost.

#### 12.2. Save Reliability

- Multiple save slots.
- Atomic save strategy.
- Versioned save data.
- Validation before loading.
- Recovery from invalid save where possible.

#### 12.3. Accessibility

- Adjustable text speed.
- Adjustable audio.
- Remappable or configurable controls where supported.
- Color-independent status indicators.
- Scalable UI.
- Optional battle animations.

---

### PART XIII — PRODUCTION ROADMAP

Phase 1 — Foundation

- Architecture.
- Player movement.
- Camera.
- Input.
- Basic map.

Phase 2 — Core Gameplay

- Creature data.
- Encounter.
- Capture.
- Party.
- Battle Engine.

Phase 3 — RPG Systems

- NPC.
- Dialogue.
- Quest.
- Inventory.
- Progression.

Phase 4 — Vertical Slice

- One complete town.
- Two routes.
- One dungeon.
- One Gym.
- One story arc.
- 15–25 creatures.
- Complete battle loop.

Phase 5 — Regional Production

- Complete Region 01.
- Expand creature roster.
- Add story chapters.
- Add additional Gyms.

Phase 6 — Expansion

- Region 02 onwards.
- Advanced battle mechanics.
- More creatures.
- Legendary quests.

Phase 7 — Content Completion

- League.
- Post-game.
- Side quests.
- Balancing.

Phase 8 — Release Preparation

- Windows packaging.
- Android packaging.
- Performance testing.
- Save migration.
- QA.
- Release candidate.

A phase cannot be marked complete solely because its code exists. It must be playable and tested.

## 4. Technical Design Document (TDD)

Đây là phần quan trọng nhất đối với Claude Code. GDD quy định game cần có gì; TDD ngăn Claude xây dựng hệ thống theo cách khiến dự án không thể mở rộng.

### TECHNICAL DESIGN DOCUMENT (TDD)

#### Project MONSTERBOUND

**Version:** 1.0  
**Engine:** Godot 4.x  
**Language:** GDScript 2.0  
**Target Platforms:** Windows / Android  
**Architecture:** Modular, Data-driven, Event-oriented  
**Rendering:** 2D Characters + 3D Environments  
**Networking:** Not required for initial release

---

### PART I — TECHNICAL OVERVIEW

#### 1.1. Architecture Goals

The architecture must support:

1. Multiple world regions.
2. Hundreds of creatures.
3. Hundreds or thousands of moves, abilities and items.
4. Multiple battle modes.
5. Expandable quest and dialogue systems.
6. Windows and Android.
7. Offline save/load.
8. Asset streaming and memory management.
9. Localization.
10. Long-term maintainability.

#### 1.2. Core Principles

##### Separation of Concerns

Mỗi module chỉ chịu trách nhiệm cho một nhóm chức năng.

Ví dụ:

- BattleEngine tính toán kết quả chiến đấu.
- BattleUI hiển thị kết quả.
- CreatureRepository cung cấp dữ liệu sinh vật.
- SaveService quản lý dữ liệu lưu.
- WorldManager quản lý khu vực.

##### Data-driven Architecture

Không hard-code nội dung game trong gameplay scripts.

Ví dụ: Khi thêm một Eidolon mới, developer chỉ cần:

- Thêm dữ liệu.
- Thêm asset.
- Khai báo evolution.
- Khai báo moves và abilities.

Không cần sửa BattleEngine.

##### Composition over Inheritance

Ưu tiên composition khi xây dựng các hệ thống có hành vi đa dạng.

Không tạo một cây class kế thừa quá sâu.

##### Deterministic Core Logic

Các phép tính gameplay phải có thể kiểm thử độc lập.

Randomness phải được cung cấp thông qua một RNG service có thể kiểm soát seed trong test.

---

### PART II — TECHNOLOGY STACK

#### 2.1. Core Technologies

| Layer | Technology |
|---|---|
| Engine | Godot 4.x |
| Programming | GDScript |
| Rendering | Godot 3D renderer |
| Environment | 3D scenes |
| Characters | 2D sprites |
| Creature Data | JSON / Resource |
| Persistent Storage | JSON |
| Asset Loading | ResourceLoader |
| Localization | Godot TranslationServer |
| Version Control | Git |
| Automated Testing | GUT or equivalent |
| Build | Godot Export Templates |

Pin một minor version Godot cụ thể trong dự án. Không tự động nâng cấp engine giữa các milestone.

#### 2.2. Rendering Architecture

Sử dụng hybrid 2D/3D.

World:

- Node3D.
- StaticBody3D.
- MeshInstance3D.
- DirectionalLight3D.
- WorldEnvironment.
- Camera3D.

Player:

- CharacterBody3D.
- Sprite3D hoặc AnimatedSprite3D.
- AnimationPlayer.
- CollisionShape3D.

Creature Battle:

- Battle scene độc lập.
- 2D sprite presentation.
- AnimationPlayer hoặc AnimatedSprite2D.

Rendering phải có quality profiles:

LOW:

- Reduced shadow quality.
- Minimal post-processing.
- Limited particles.
- Lower render scale where needed.

MEDIUM:

- Standard shadows.
- Moderate particles.
- Balanced lighting.

HIGH:

- Higher shadow quality.
- Enhanced environment effects.
- Additional post-processing.

Android phải được kiểm thử trên renderer và thiết bị mục tiêu thực tế. Không giả định rằng hiệu năng PC có thể đại diện cho Android.

---

### PART III — PROJECT STRUCTURE

#### 3.1. Directory Architecture

Sử dụng cấu trúc:

```text
res://
│
├── project.godot
│
├── autoload/
│   ├── game_state.gd
│   ├── scene_manager.gd
│   ├── event_bus.gd
│   ├── save_service.gd
│   ├── audio_manager.gd
│   ├── input_manager.gd
│   └── localization_manager.gd
│
├── core/
│   ├── interfaces/
│   ├── utilities/
│   ├── constants/
│   ├── services/
│   └── data/
│
├── features/
│   ├── player/
│   ├── world/
│   ├── camera/
│   ├── interaction/
│   ├── dialogue/
│   ├── quest/
│   ├── creature/
│   ├── battle/
│   ├── party/
│   ├── inventory/
│   ├── trainer/
│   ├── progression/
│   └── ui/
│
├── content/
│   ├── creatures/
│   ├── moves/
│   ├── abilities/
│   ├── items/
│   ├── types/
│   ├── trainers/
│   ├── quests/
│   ├── dialogue/
│   └── regions/
│
├── assets/
│   ├── characters/
│   ├── creatures/
│   ├── environments/
│   ├── animations/
│   ├── vfx/
│   ├── audio/
│   ├── fonts/
│   └── ui/
│
├── scenes/
│   ├── bootstrap/
│   ├── menus/
│   ├── world/
│   ├── battle/
│   └── ui/
│
├── localization/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   └── gameplay/
│
├── tools/
│   ├── data_validation/
│   ├── importers/
│   └── development/
│
└── docs/
    ├── GDD.md
    ├── TDD.md
    ├── ARCHITECTURE.md
    ├── DATA_SCHEMA.md
    ├── API_CONTRACTS.md
    ├── TEST_PLAN.md
    └── CHANGELOG.md
```

This structure is the initial baseline. It can evolve through documented architecture decisions.

---

### PART IV — SYSTEM ARCHITECTURE

#### 4.1. High-level Dependencies

```text
Presentation Layer
↓
Application / Feature Layer
↓
Domain Layer
↓
Infrastructure Layer
```

Domain logic must not depend on UI scenes.

Infrastructure provides:

- Persistence.
- Resource loading.
- Data repositories.
- Platform-specific services.

#### 4.2. Core Modules

##### GameState

Responsibilities:

- Current game session.
- Player progression.
- Current world context.
- Global game state.

Must not contain all gameplay logic.

##### SceneManager

Responsibilities:

- Scene transitions.
- Loading screens.
- Transition effects.
- Safe scene replacement.

##### EventBus

Responsibilities:

- Decoupled event communication.
- Event subscription.
- Event publication.

Examples:

- creature_captured.
- battle_started.
- battle_finished.
- quest_completed.
- region_unlocked.
- player_level_changed.

Do not use global events for every method call. Direct dependencies are preferable when relationships are explicit.

##### SaveService

Responsibilities:

- Serialize game state.
- Validate save data.
- Save version.
- Load game state.
- Handle backup and recovery.

##### Repository Layer

Responsibilities:

- Retrieve game definitions.
- Validate IDs.
- Cache frequently accessed definitions.
- Prevent gameplay code from directly parsing JSON files.

---

### PART V — DATA ARCHITECTURE

#### 5.1. Definition Data vs Runtime Data

This distinction is mandatory.

Definition Data: Describes what a species or item is.

Runtime Data: Describes an individual creature or item owned by a player.

Example:

CreatureDefinition:

- species_id.
- name.
- base_stats.
- types.
- abilities.
- learnset.
- evolution_rules.

CreatureInstance:

- instance_id.
- species_id.
- nickname.
- level.
- experience.
- IVs.
- training_values.
- nature.
- ability_id.
- current_hp.
- status.
- learned_moves.
- held_item_id.

Không lưu toàn bộ definition vào từng CreatureInstance.

CreatureInstance chỉ lưu ID tham chiếu và dữ liệu cá thể.

#### 5.2. Creature Definition Schema

Example JSON:

```json
{
  "id": "creature_001",
  "name_key": "creature_001_name",
  "types": [
    "flame"
  ],
  "base_stats": {
    "hp": 45,
    "attack": 60,
    "defense": 40,
    "special_attack": 70,
    "special_defense": 50,
    "speed": 65
  },
  "abilities": [
    "ability_001"
  ],
  "learnset": [
    {
      "level": 1,
      "move_id": "move_001"
    }
  ],
  "evolution_rules": []
}
```

The numbers are illustrative only.

#### 5.3. Move Definition Schema

```json
{
  "id": "move_001",
  "name_key": "move_001_name",
  "type": "flame",
  "category": "special",
  "power": 40,
  "accuracy": 100,
  "pp": 25,
  "priority": 0,
  "target": "single_opponent",
  "effects": [
    {
      "type": "damage"
    }
  ]
}
```

#### 5.4. Ability Definition Schema

```json
{
  "id": "ability_001",
  "name_key": "ability_001_name",
  "trigger": "on_battle_start",
  "effects": [
    {
      "type": "stat_modifier",
      "stat": "speed",
      "value": 1,
      "operation": "stage_change"
    }
  ]
}
```

Ability effects must use a validated effect registry.

Do not execute arbitrary GDScript from JSON.

#### 5.5. Data Validation

Create validation tools that check:

- Duplicate IDs.
- Missing references.
- Invalid Type IDs.
- Invalid Move IDs.
- Invalid Ability IDs.
- Negative or out-of-range values.
- Missing localization keys.
- Invalid evolution references.
- Invalid effect types.

A failed validation must prevent invalid content from entering a release build.

---

### PART VI — BATTLE ENGINE ARCHITECTURE

#### 6.1. Battle Module

Structure:

```text
features/battle/
  domain/
    battle_state.gd
    battle_action.gd
    battle_result.gd
    damage_calculator.gd
    turn_order_calculator.gd
    type_effectiveness.gd
    status_resolver.gd
  services/
    battle_engine.gd
    move_executor.gd
    ability_dispatcher.gd
    battle_ai.gd
    battle_rng.gd
  presentation/
    battle_controller.gd
    battle_ui.gd
    battle_animation.gd
```

#### 6.2. Battle State

BattleState contains:

- Battle ID.
- Battle mode.
- Player combatants.
- Opponent combatants.
- Active combatants.
- Turn number.
- Weather.
- Terrain.
- Field effects.
- Current phase.
- Battle outcome.

BattleState is the authoritative state of a battle.

UI must not mutate battle data directly.

#### 6.3. Battle Action

Every action must be represented as a validated command.

Examples:

- UseMoveAction.
- SwitchCreatureAction.
- UseItemAction.
- RunAction.

Each action has:

- Actor ID.
- Target ID.
- Action type.
- Parameters.

The engine validates the action before resolving it.

#### 6.4. Battle Pipeline

flow:

```text
Player Input
↓
Action Validation
↓
Turn Order
↓
Pre-action Effects
↓
Move Execution
↓
Damage Calculation
↓
Status / Ability Resolution
↓
Faint Checks
↓
End Turn Effects
↓
Battle State Update
↓
UI Presentation
```

The battle domain must work without loading any UI scene.

#### 6.5. Move Execution

Use composable effect handlers.

Initial handlers:

- DamageEffect.
- HealEffect.
- ApplyStatusEffect.
- ModifyStatStageEffect.
- MultiHitEffect.
- RecoilEffect.
- DrainEffect.
- ChangeWeatherEffect.
- ChangeTerrainEffect.
- SwitchTargetEffect.

An individual move can contain multiple effect definitions.

The execution engine processes these effects in a defined order.

#### 6.6. Ability Dispatcher

Ability triggers:

- OnBattleStart.
- OnEntry.
- BeforeMove.
- AfterMove.
- BeforeDamage.
- AfterDamage.
- OnStatusApplied.
- OnFaint.
- OnTurnEnd.
- OnWeatherChanged.

The dispatcher resolves applicable abilities using a deterministic priority order.

Avoid recursive event loops. Define maximum trigger depth and event validation.

#### 6.7. Damage Calculator

All damage calculation belongs in one domain service.

Inputs:

- Attacker.
- Defender.
- Move.
- BattleState.
- RNG source.

Outputs:

- DamageResult.
- Critical status.
- Type effectiveness.
- Modifier breakdown.

Do not hard-code a single generation's exact mechanics without first approving a battle ruleset.

Rules must be configurable and versioned.

#### 6.8. Battle AI

AI evaluation should consider:

- Damage expectation.
- KO potential.
- Survival.
- Type effectiveness.
- Status effects.
- Stat changes.
- Switching.
- Team composition.
- Resource preservation.

The AI must call the same BattleEngine API used by the player.

---

### PART VII — WORLD ARCHITECTURE

#### 7.1. World Scene

Suggested hierarchy:

WorldRoot (Node3D) ├── Environment ├── Lighting ├── Terrain ├── StaticObjects ├── InteractiveObjects ├── NPCContainer ├── Player ├── CameraRig ├── WorldEffects └── WorldUI

#### 7.2. Player Controller

Use CharacterBody3D.

Responsibilities:

- Input.
- Movement.
- Collision.
- Interaction detection.
- Animation state.
- Facing direction.

Movement must support:

- Keyboard.
- Touch virtual controls.
- Optional controller.

Movement logic must not depend on the input device.

#### 7.3. Camera

Camera architecture must support:

- Follow player.
- Smooth movement.
- Configurable distance.
- Collision handling.
- Camera zones.
- Interior camera presets.
- Cinematic transitions.

#### 7.4. World Streaming

Do not instantiate the entire world at once.

Use:

- Region-based loading.
- Scene-based map loading.
- Controlled preloading.
- Resource caching.
- Unloading when no longer needed.

Every map must define:

- Map ID.
- Region ID.
- Spawn points.
- Connections.
- Collision boundaries.
- NPCs.
- Interactive objects.
- Encounter configuration.
- Lighting configuration.

#### 7.5. Encounter System

EncounterService receives:

- Current map ID.
- Encounter zone.
- Encounter table.
- Player progression.
- RNG.

It returns a validated encounter definition.

Encounter probability and rarity must be data-driven.

---

### PART VIII — QUEST & DIALOGUE ARCHITECTURE

#### 8.1. Quest Engine

Quest states:

- Locked.
- Available.
- Active.
- Completed.
- Failed.

Quest objectives should be composable.

Initial objective handlers:

- TalkToNPC.
- DefeatTrainer.
- CaptureCreature.
- ReachLocation.
- CollectItem.
- InteractWithObject.
- DefeatBoss.

Quest state must persist through save/load.

#### 8.2. Dialogue Engine

Dialogue is data-driven.

Support:

- Speaker ID.
- Localization key.
- Portrait ID.
- Choices.
- Conditions.
- Branches.
- Actions.

Dialogue actions may:

- Start quest.
- Complete objective.
- Give item.
- Change world state.
- Start battle.

Do not allow arbitrary code execution through dialogue data.

---

### PART IX — SAVE & PERSISTENCE

#### 9.1. Save Architecture

Save data should contain:

- Save version.
- Game version.
- Timestamp.
- Player profile.
- Party.
- Storage.
- Inventory.
- Progression.
- Quest states.
- World flags.
- Discovered locations.
- Settings.

#### 9.2. Save Strategy

Use versioned JSON serialization initially.

Save process:

1. Build a save snapshot.
2. Serialize.
3. Write to temporary file.
4. Validate written data.
5. Replace active save.
6. Maintain backup.

Never overwrite the only valid save before a new save has been successfully written.

#### 9.3. Save Migration

Each save format has a version.

When loading an older version:

- Detect version.
- Run migration steps sequentially.
- Validate the migrated data.
- Report unsupported or corrupted formats.

Do not directly deserialize arbitrary old data into new runtime objects.

#### 9.4. Platform Storage

Use Godot's user:// path abstraction.

Do not hard-code Windows or Android absolute paths.

Provide platform-specific tests for:

- Read/write permissions.
- Save directory.
- Backup behavior.
- Application interruption.
- Device storage limitations.

---

### PART X — INPUT & UI ARCHITECTURE

#### 10.1. Input Abstraction

Define logical actions:

- move_up.
- move_down.
- move_left.
- move_right.
- interact.
- confirm.
- cancel.
- open_menu.
- open_map.
- run.

The gameplay controller must consume logical actions, not inspect keyboard keys or touch events directly.

#### 10.2. UI Architecture

Separate:

- View.
- UI Controller.
- Gameplay service.

Battle UI sends a requested action to BattleController.

BattleController validates and submits it to BattleEngine.

BattleEngine produces state changes.

Battle UI observes the results and plays animations.

#### 10.3. Responsive UI

Windows:

- Mouse and keyboard.
- Scalable interface.
- Configurable window size.

Android:

- Safe areas.
- Touch-friendly targets.
- Virtual controls.
- Responsive layout.
- Portrait/landscape decision must be documented before final UI production.

Default orientation: Landscape.

---

### PART XI — AUDIO, ASSETS & CONTENT PIPELINE

#### 11.1. Asset Management

Every asset must have:

- Unique identifier.
- Source.
- License information.
- Import configuration.
- Usage location.
- Version information.

#### 11.2. Asset Guidelines

Characters:

- Consistent pixel scale.
- Defined animation states.
- Transparent background where appropriate.

Environment:

- Reusable modular assets.
- Consistent material setup.
- Optimized geometry.
- Level-of-detail strategy where necessary.

#### 11.3. Asset Pipeline

```text
Source Assets
↓
Import Pipeline
↓
Godot Resource
↓
Asset Registry
↓
Runtime Loading
```

Large environments and creature assets must use controlled loading and caching.

#### 11.4. Content Tools

Build developer tools for:

- Creature data validation.
- Move data validation.
- Type chart editing.
- Encounter table editing.
- Quest validation.
- Dialogue validation.
- Localization validation.

Prefer editor tools where appropriate instead of manually editing hundreds of JSON files.

---

### PART XII — PERFORMANCE & MEMORY

#### 12.1. Performance Budgets

Targets:

- Windows: 60 FPS.
- Android baseline: 30 FPS.
- Android high-end: 60 FPS.

Define baseline Android devices before release optimization.

#### 12.2. Optimization Strategy

- Avoid unnecessary per-frame allocations.
- Avoid expensive operations in _process().
- Use signals judiciously.
- Cache static definitions.
- Release unused resources.
- Limit active particles.
- Optimize shadow casting.
- Profile before optimizing.
- Test on actual Android hardware.

Do not introduce premature pooling or complex optimization systems without profiling evidence.

#### 12.3. Memory

Track:

- Texture memory.
- Mesh memory.
- Audio memory.
- Scene memory.
- Runtime allocations.

Use region transitions to release unused world assets.

---

### PART XIII — TESTING STRATEGY

#### 13.1. Unit Tests

Required tests:

- Damage calculation.
- Type effectiveness.
- Stat calculation.
- Experience calculation.
- Capture probability.
- Evolution conditions.
- Status resolution.
- Turn ordering.
- Save serialization.
- Quest objective conditions.

#### 13.2. Integration Tests

Test:

- Capture → Party.
- Battle → Experience.
- Level up → Evolution.
- Quest → Reward.
- Battle → Progression.
- Save → Restart → Load.
- Region transition → Correct spawn.

#### 13.3. Gameplay Tests

Test complete user flows:

- Start a new game.
- Receive starter creature.
- Explore a map.
- Encounter wild creature.
- Capture creature.
- Open party.
- Start trainer battle.
- Complete quest.
- Save.
- Restart.
- Continue.

#### 13.4. Platform Tests

Windows:

- Export.
- Launch.
- Input.
- Audio.
- Save.
- Resolution.

Android:

- APK/AAB export.
- Installation.
- Touch controls.
- Safe area.
- Suspend/resume.
- Save.
- Memory.
- Performance.

#### 13.5. CI

Create automated validation scripts for:

- Project parsing.
- Data validation.
- Unit tests.
- Headless engine checks.
- Export smoke tests where supported.

CI must report failures clearly.

---

### PART XIV — DEVELOPMENT WORKFLOW

#### 14.1. Git

Use:

- main: stable branch.
- develop: integration.
- feature/*: individual features.
- fix/*: bug fixes.

Commit after each verified milestone.

Use Git LFS for large binary assets when appropriate.

Do not commit generated caches or unnecessary exported builds.

#### 14.2. Architecture Decision Records

Every significant architecture decision must have an ADR.

Example:

ADR-001: Why hybrid 2D/3D rendering?

ADR-002: Why JSON for initial content definitions?

ADR-003: Why domain-separated Battle Engine?

Each ADR contains:

- Context.
- Options.
- Decision.
- Consequences.
- Revisit conditions.

#### 14.3. Documentation

Keep these documents updated:

- GDD.md.
- TDD.md.
- ARCHITECTURE.md.
- DATA_SCHEMA.md.
- API_CONTRACTS.md.
- TEST_PLAN.md.
- CHANGELOG.md.
- ROADMAP.md.

#### 14.4. Definition of Done

A feature is complete only when:

- Code exists.
- Dependencies are documented.
- Test cases pass.
- Gameplay integration works.
- No critical regressions.
- Windows behavior is verified where applicable.
- Android impact is assessed.
- Documentation is updated.

---

### PART XV — TECHNICAL MILESTONES

Milestone 0: Technical Foundation

- Project boot.
- Directory structure.
- Input abstraction.
- Scene management.
- Logging.
- Git setup.

Milestone 1: HD-2D Prototype

- 3D environment.
- 2D player.
- Camera.
- Movement.
- Collision.
- Lighting.
- Windows and Android test builds.

Milestone 2: Creature Foundation

- Creature definitions.
- Creature instances.
- Data repositories.
- Validation.
- Party.

Milestone 3: Battle Foundation

- Battle state.
- Turn resolution.
- Damage.
- Move execution.
- Battle UI.
- Basic AI.

Milestone 4: RPG Foundation

- NPC.
- Interaction.
- Dialogue.
- Quest.
- Inventory.
- Save/load.

Milestone 5: Vertical Slice

- Complete playable loop.
- One settlement.
- Two routes.
- One dungeon.
- One Gym.
- 15–25 creatures.
- 10–20 trainers.
- One complete story arc.

Milestone 6: Content Production

- Region expansion.
- More creatures.
- More maps.
- Story chapters.
- Advanced battles.

Milestone 7: Release Engineering

- Performance.
- QA.
- Save migration.
- Windows packaging.
- Android packaging.

---

### PART XVI — TECHNICAL CONSTRAINTS

1. Never place all game systems in one manager.
2. Never let UI calculate damage.
3. Never let content data execute arbitrary scripts.
4. Never use scene names as persistent IDs.
5. Never use array positions as permanent creature IDs.
6. Never save temporary node references.
7. Never hard-code absolute filesystem paths.
8. Never load the entire world simultaneously.
9. Never assume touch and keyboard inputs are equivalent at the UI level.
10. Never mark a feature complete without testing.
11. Never introduce a new dependency without documenting its purpose.
12. Never silently change an approved gameplay rule.
13. Never use unlicensed copyrighted assets.
14. Never sacrifice data integrity for development speed.

END OF TDD.

## 5. Lệnh giao dự án cho Claude Code

Sau khi tạo hai tài liệu trên, bạn cần đưa Claude vào đúng vai trò. Không nên để Claude tự đọc tài liệu rồi lập tức code toàn bộ.

Hãy tạo thư mục dự án:

```text
MONSTERBOUND/
├── docs/
│   ├── GDD.md
│   └── TDD.md
├── project.godot
└── README.md
```

Copy nội dung hai Writing Block vào hai file tương ứng.

Sau đó gửi Claude Code prompt sau:

Bạn đang tiếp nhận dự án MONSTERBOUND.

Đây là dự án game RPG quy mô lớn. Hai tài liệu GDD.md và TDD.md là tài liệu yêu cầu và kiến trúc chính thức.

Nhiệm vụ đầu tiên:

1. Đọc toàn bộ GDD.md.
2. Đọc toàn bộ TDD.md.
3. Phân tích tính nhất quán giữa hai tài liệu.
4. Kiểm tra các vấn đề kỹ thuật, những điểm chưa rõ và những quyết định kiến trúc còn thiếu.
5. Đánh giá tính khả thi khi triển khai bằng Godot 4.x cho Windows và Android.
6. Đề xuất những điều chỉnh cần thiết trước khi bắt đầu lập trình.

Sau đó tạo các tài liệu:

- ARCHITECTURE.md
- DATA_SCHEMA.md
- API_CONTRACTS.md
- TEST_PLAN.md
- ROADMAP.md

Yêu cầu:

- Không tự ý thay đổi GDD và TDD.
- Nếu phát hiện mâu thuẫn, hãy trình bày và đề xuất giải pháp.
- Phân biệt rõ quyết định đã được phê duyệt và quyết định còn chờ phê duyệt.
- Không triển khai toàn bộ game.
- Không tạo code gameplay trong giai đoạn này.

Kết thúc bằng một báo cáo Technical Review gồm:

1. Kiến trúc đề xuất.
2. Những rủi ro lớn nhất.
3. Các quyết định cần phê duyệt.
4. Kế hoạch triển khai Milestone 0.
5. Tiêu chí nghiệm thu Milestone 0.

Chờ tôi phê duyệt trước khi bắt đầu lập trình.

## 6. Những vấn đề mình muốn kiểm soát chặt chẽ

Có 4 rủi ro lớn mà mình và Claude cần giải quyết ngay từ đầu.

| Rủi ro | Hướng giải quyết |
|---|---|
| HD-2D chạy kém trên Android | Profile hiệu năng, kiểm thử thiết bị thật |
| Hàng trăm Ability khiến Battle Engine phức tạp | Event-driven + Effect Registry |
| Thế giới quá lớn gây quá tải bộ nhớ | Region Streaming |
| Game phát triển lâu, dữ liệu khó quản lý | Data-driven + Validation Tools |

Đặc biệt, mình muốn nhấn mạnh vấn đề thứ hai.

Ví dụ, nếu có 500 Pokémon và mỗi Pokémon có 2 Ability, chúng ta có thể phải xử lý 1.000 Ability khác nhau. Nếu mỗi Ability được lập trình bằng một đoạn `if/else` riêng trong Battle Engine thì kiến trúc sẽ nhanh chóng trở nên khó bảo trì.

Thay vào đó, chúng ta xây dựng một hệ thống Effect Handler dùng chung. Đây là một trong những nền tảng quyết định khả năng mở rộng của game.

## 7. Thứ tự triển khai thực tế

### MONSTERBOUND Development Plan

1. **Technical Review**<br>Claude đọc GDD/TDD, phản biện và hoàn thiện kiến trúc.<br>Bắt đầu ngay
2. **Milestone 0 – Foundation**<br>Tạo project, cấu trúc thư mục, Git, logging, scene manager.
3. **Milestone 1 – HD-2D Prototype**<br>Xây dựng thế giới 3D, nhân vật pixel 2D, camera, ánh sáng và di chuyển.
4. **Milestone 2 – Creature System**<br>Xây dựng database, bắt Pokémon tương đương, đội hình và tiến hóa.
5. **Milestone 3 – Battle Engine**<br>Xây dựng chiến đấu hoàn chỉnh.
6. **Milestone 4 – RPG Systems**<br>Quest, NPC, dialogue, inventory, save/load.
7. **Milestone 5 – Vertical Slice**<br>Có một khu vực hoàn chỉnh để chơi từ đầu đến cuối.
8. **Milestone 6–7 – Massive Production**<br>Mở rộng thế giới, nội dung, hậu game và phát hành đa nền tảng.

## 8. Một quyết định cuối cùng về phạm vi dự án

Mình khuyên bạn không nên ép Claude cam kết số lượng bản đồ hay Pokémon cụ thể ngay lúc này. Chúng ta nên xác định chất lượng kiến trúc, chất lượng gameplay và tốc độ sản xuất nội dung trước.

Mục tiêu đầu tiên không phải tạo ra một game có 500 sinh vật. Mục tiêu là tạo ra một engine đủ tốt để việc thêm sinh vật thứ 501 cũng không cần sửa lại kiến trúc.

Sau khi Claude trả về Technical Review, bạn gửi nguyên văn kết quả cho mình. Mình sẽ cùng bạn và Claude phản biện kiến trúc trước khi cho phép triển khai Milestone 0.

If you want, I can:

- Phát triển chi tiết kịch bản chương
- Mô tả chi tiết hệ thống chiến đấu
- Lập kế hoạch sản xuất Phase 1
