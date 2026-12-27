# PROJECT PROGRESS

**Last updated:** 2026-12-27  
**Overall status:** PRE-PRODUCTION

## Completed
- [x] Product direction selected: massive scope, HD-2D, Windows + Android. *(nền tảng nay gồm cả iOS, xem bên dưới)*
- [x] Initial GDD draft prepared.
- [x] Initial TDD draft prepared.
- [x] Starter repository documentation package prepared.
- [x] Kế hoạch tổng thể 4 bước được Product Owner duyệt (2026-12-26).
- [x] M0.1: duyệt Godot 4.7.2 cho prototype, GUT 9.7.1, bài đo renderer, phạm vi Vertical Slice chính và quy tắc dùng tên "HD-2D" (2026-12-27).
- [x] M0.1: duyệt kiến trúc 4 lớp, save bằng JSON, màn hình ngang và phạm vi Vertical Slice (2026-12-27).
- [x] Chiến lược nền tảng chính thức: Windows, Android và iOS đều là nền tảng phát hành, một codebase Godot (ADR-0008, 2026-12-27). Chỉ việc build và kiểm thử iOS được hoãn.
- [x] Tạo `docs/decisions/DECISION_REGISTER.md`.
- [x] Hoàn thiện ADR-0004, 0005, 0006; đồng bộ Decision Matrix, GDD và TDD.
- [x] Bổ sung chỉ số đo cho M0.2 và viết hướng dẫn cài đặt.
- [x] **M0.1 đã đóng.** Final Review và kế hoạch M0.2 được duyệt (2026-12-27).

## In progress
- [ ] Đưa tài liệu lên GitHub repository `tunganh1994/MONSTERBOUND` (Private).
- [ ] Review and approve GDD/TDD.
- [ ] M0 technical validation.
- [ ] M0.2: kế hoạch đã duyệt, chưa bắt đầu; chờ xác nhận bản cuối của Setup Guide.

## Current blockers / unknowns
- Renderer và phiên bản Godot cho Foundation chờ kết quả prototype.
- Android minimum device tier not defined; hiện chỉ có một máy cao cấp (Redmi K100 Pro Max).
- Chưa build hoặc kiểm thử iOS: có iPhone và iPad, chưa có macOS/Xcode.
- HD-2D rendering pipeline not yet proven.
- Combat formulas and type chart not finalized.
- Project/world/creature names are provisional.

## Next action
Product Owner xác nhận `docs/planning/M0.2_SETUP_GUIDE.md`. Chưa tải, cài công cụ hoặc viết code trước khi được duyệt.
