# MONSTERBOUND — Starter Package

Bộ khởi tạo dự án cho một game Monster Collecting RPG quy mô lớn, phong cách HD-2D.

## Định hướng đã chốt
- Engine: Godot 4.x (minor version sẽ được pin tại Milestone 0)
- Ngôn ngữ: GDScript
- Nền tảng phát hành chính thức: Windows, Android và iOS (build và kiểm thử iOS chờ môi trường macOS/Xcode)
- Đồ họa: hybrid HD-2D — nhân vật và sinh vật ưu tiên 2D sprite, dáng mũm mĩm khoảng 2,5 đầu, trong môi trường 3D cel shading, outline rõ (tên gọi nội bộ)
- Chế độ: single-player, offline trước
- Repository: GitHub repository mới
- Tên dự án và thuật ngữ hiện tại là provisional, có thể đổi qua ADR

## Bắt đầu nhanh
1. Tạo repository GitHub mới tên `MONSTERBOUND` (hoặc tên bạn muốn).
2. Giải nén package này vào thư mục gốc repository.
3. Commit lần đầu: `docs: add MONSTERBOUND project starter package`.
4. Cài Git, Godot 4.x stable và Claude Code.
5. Mở Claude Code tại thư mục repository.
6. Gửi prompt trong `docs/handoffs/MILESTONE_0_HANDOFF.md`.
7. Yêu cầu Claude trình bày kế hoạch trước; chỉ triển khai sau khi bạn duyệt.

## Nguồn sự thật
- `CLAUDE.md`: quy tắc làm việc dành cho Claude Code.
- `docs/design/GDD.md`: game cần trở thành sản phẩm gì.
- `docs/design/STORY_DESIGN_GUIDE.md`: tài liệu định hướng cốt truyện và thiết kế do Product Owner cung cấp; khi khác với quyết định đã duyệt thì theo Decision Register.
- `docs/technical/TDD.md`: hệ thống dự kiến được xây dựng như thế nào.
- `docs/architecture/ARCHITECTURE.md`: ranh giới và nguyên tắc kiến trúc.
- `docs/planning/ROADMAP.md`: các giai đoạn phát triển.
- `docs/planning/TASKS.md`: công việc hiện tại.
- `docs/reports/PROGRESS.md`: trạng thái thực tế.
- `docs/decisions/ADR/`: quyết định kiến trúc đã được chấp thuận.

Nếu tài liệu mâu thuẫn, Claude phải dừng và báo Product Owner, không tự chọn cách hiểu.

## Quan trọng
MONSTERBOUND là IP nguyên bản. Chỉ lấy cảm hứng ở cấp độ thể loại và trải nghiệm chung; không sao chép Pokémon, nhân vật, tên, tạo hình, bản đồ, cốt truyện, âm nhạc, UI hoặc dữ liệu có bản quyền.
