# Architecture Decision Records

Create one ADR for each significant technical or architectural decision.

Suggested filename: `0001-pin-godot-version.md`

Use `ADR_TEMPLATE.md`. Accepted ADRs are authoritative unless superseded by a later accepted ADR.

## Danh sách ADR

| ADR | Nội dung | Trạng thái |
|---|---|---|
| [0001](0001-pin-godot-4-7-2-gdscript.md) | Godot 4.7.2 và GDScript | Accepted cho M0.2. Phiên bản cho Foundation: Prototype Required |
| [0002](0002-renderer-selection.md) | Cách chọn renderer | Cách so sánh đã duyệt. Renderer cuối cùng: Prototype Required |
| [0003](0003-target-platforms.md) | Windows và Android, màn hình ngang | Superseded by 0008 |
| [0004](0004-layered-architecture.md) | Four-layer Architecture | Accepted |
| [0005](0005-save-system-principles.md) | JSON Save System | Accepted. Schema đầy đủ: Deferred |
| [0006](0006-creature-definition-instance.md) | Creature Definition/Instance | Accepted. Danh sách thuộc tính đầy đủ: Deferred |
| [0007](0007-testing-and-build.md) | GUT và build tự động | Accepted |
| [0008](0008-cross-platform-strategy.md) | Chiến lược đa nền tảng Windows, Android và iOS | Accepted. Build và kiểm thử iOS: Deferred. Mức Android và iOS tối thiểu: Prototype Required |
| [0009](0009-clean-line-art-direction.md) | Phong cách vẽ 2D nét rõ trong môi trường 3D | Accepted, đã duyệt Art Direction mục tiêu. Phần sprite 2D từng bị 0010 thay, nay có hiệu lực lại theo 0011 |
| [0010](0010-3d-cel-shaded-characters.md) | Nhân vật và sinh vật là model 3D cel shading | Superseded by 0011 (G29) |
| [0011](0011-hybrid-2d-sprite-first.md) | Đồ họa Hybrid, ưu tiên 2D Sprite Animation | Accepted. Hiệu năng và chất lượng chuyển động: Prototype Required |
| [0012](0012-offline-first-online-pvp-later.md) | Offline trước, PvP online sau | Accepted. Chi tiết máy chủ và phiên kết nối: Proposed |
| [0013](0013-replaceable-feature-rules.md) | Luật tính năng thay được: chiến đấu, thu phục, AI, tiến hóa | Accepted. Tiến hóa và vật phẩm vẫn Deferred (V2) |

Tóm tắt và lý do của mọi quyết định đã duyệt: [DECISION_REGISTER.md](../DECISION_REGISTER.md).
