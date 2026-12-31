# Vị trí dữ liệu và báo cáo sao lưu

Dành cho Product Owner, ChatGPT, Claude và Antigravity. Sao lưu và kiểm tra ngày 2026-12-28; vị trí file cập nhật ngày 2026-12-29.

- **Repository:** `tunganh1994/MONSTERBOUND` (Public).
- **Nhánh dùng chung và mới nhất:** `claude/project-thread-g454ap`. Nhánh mặc định trên GitHub cũ hơn, đừng đọc nhầm.
- **Thư mục trên máy của Product Owner** không phải là bản Git.

## 1. Đã sao lưu và khôi phục thử

| Việc | Kết quả |
|---|---|
| Sao lưu toàn bộ thư mục dự án | 552 file, 324 MB |
| Số bản sao | 2 bản, trên hai ổ đĩa khác nhau |
| So từng file với bản gốc bằng SHA-256 | 0 file lệch, cả hai bản |
| Khôi phục thử vào một thư mục mới | 552 file khớp |
| Mở prototype từ bản khôi phục bằng Godot 4.7.2 (headless) | Mở được |
| Chạy test GUT trên bản khôi phục | 6/6 đạt |
| File gốc bị sửa, xóa hoặc đổi tên | Không có |

Đây là **khôi phục thử** để chắc chắn bản sao dùng được. Dự án không bị mất dữ liệu.

Không nằm trong bản sao lưu: bộ công cụ phát triển và khóa ký ứng dụng. Product Owner tự giữ khóa ký; không bao giờ đưa khóa lên repository.

## 2. Ảnh nằm ở đâu

| Nhóm | Thư mục | Trạng thái | Trên GitHub |
|---|---|---|---|
| Ảnh mẫu gốc (nhân vật, môi trường) | [`docs/art/references/`](../art/references/) | Không được thay đổi nếu Product Owner chưa yêu cầu; bản cũ ở `archive/` | Có |
| Aris, CHAR-001: 6 ảnh | [`.../CHAR-001_ARIS/approved/`](../../assets/art/characters/region_01/CHAR-001_ARIS/approved/) | **Đã duyệt** (G20) | Có |
| Aris: sheet đứng và đi | `CHAR-001_ARIS_walk_sheet_v01.png` trong `approved/`; game nạp từ `assets/characters/aris/` | **Đã duyệt** (G28) | Có |
| Giáo sư Vance, CHAR-002: hoạt ảnh đứng và nói chuyện | `assets/characters/vance/`; tấm gốc ở [`T-004_professor_vance/concept/`](../handoffs/T-004_professor_vance/concept/) | **Đã duyệt** (G28), chờ Region | Có |
| Embercub, CREATURE-001: front v02 và v03 | [`.../CREATURE-001_EMBERCUB/review/`](../../assets/art/creatures/region_01/CREATURE-001_EMBERCUB/review/) | Chờ duyệt | Có |
| Ảnh tham khảo ban đầu | [`docs/design/visual_references/`](../design/visual_references/) | Tham khảo | Có |
| Cinderkit (pixel art cũ) | [`docs/design/cinderkit/`](../design/cinderkit/) | Không phải mẫu phong cách, chưa quyết định giữ hay vẽ lại | Có |
| Hình tạm của prototype | `assets/placeholder/` | Tạm, không phải art chính thức | Có |
| Ảnh chụp và số đo M0.2 | `docs/reports/m0_2/` | Báo cáo kỹ thuật | Có |

Ảnh mẫu nhân vật bản cũ (trong `archive/`) có một quả bóng đỏ trắng. Không vẽ lại chi tiết này (Style Guide, mục 1.3).

Trạng thái chính xác của từng ảnh: [Character Registry](../art/CHARACTER_ASSET_REGISTRY.md), [Creature Registry](../art/CREATURE_ASSET_REGISTRY.md), [Environment Registry](../art/ENVIRONMENT_ASSET_REGISTRY.md).

## 3. Tài liệu nằm ở đâu

| Cần gì | Đọc |
|---|---|
| Quy tắc chung cho mọi AI | [`AGENTS.md`](../../AGENTS.md), [`CLAUDE.md`](../../CLAUDE.md) |
| Ai làm gì, khi nào gọi AI nào | [`docs/WORKFLOW.md`](../WORKFLOW.md) |
| Quyết định đã duyệt | [`DECISION_REGISTER.md`](../decisions/DECISION_REGISTER.md), chi tiết trong [`ADR/`](../decisions/ADR/) |
| Quyết định đang chờ, hoãn, cần thử | [`M0.1_DECISION_MATRIX.md`](../planning/M0.1_DECISION_MATRIX.md) |
| Phiếu giao việc giữa các AI | [`docs/handoffs/`](../handoffs/) |
| Phong cách hình ảnh | [`MONSTERBOUND_VISUAL_STYLE_GUIDE.md`](../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md) |
| Thiết kế game và cốt truyện | [`GDD.md`](../design/GDD.md), [`STORY_DESIGN_GUIDE.md`](../design/STORY_DESIGN_GUIDE.md) |
| Kỹ thuật và kiến trúc | [`TDD.md`](../technical/TDD.md), [`ARCHITECTURE.md`](../architecture/ARCHITECTURE.md) |
| Lộ trình và danh sách việc | [`ROADMAP.md`](../planning/ROADMAP.md), [`TASKS.md`](../planning/TASKS.md) |
| Tiến độ | [`PROGRESS.md`](PROGRESS.md) |

## 4. Code

Prototype Godot M0.2 và bản demo DEMO-001 (`project.godot`, `scenes/`, `scripts/`, `shaders/`, `tests/`, `tools/`, `addons/gut/`) nằm ở thư mục gốc của repository. Phần prototype là bản chụp từ máy của Product Owner ngày 2026-12-28; hai script trong `tools/benchmark/` nhận đường dẫn công cụ và khóa ký qua tham số thay vì ghi sẵn. Cảnh đo và demo dùng Aris 2D đã duyệt (G28, G29); sinh vật còn là hình tạm. Thư mục trên máy của Product Owner có thể cũ hơn GitHub.

## 5. Việc cần ChatGPT và Antigravity lưu ý

1. Đọc nhánh `claude/project-thread-g454ap`, và lấy bản mới nhất trước khi ghi.
2. File mới đặt đúng thư mục ở mục 2 và 3. Hình mới chỉ vào `concept/` hoặc `review/`.
3. Không xóa, ghi đè, di chuyển hoặc đổi tên file có sẵn khi Product Owner chưa duyệt đích danh (C6).
4. Antigravity: nếu còn thay đổi chưa push, hãy báo Product Owner trước khi lấy bản mới.
5. Task đang mở: xem [TASKS.md](../planning/TASKS.md). T-001 và T-002 (nhân vật 3D) đã dừng theo G29.
