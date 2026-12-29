# MONSTERBOUND

Dự án game Monster Collecting RPG quy mô lớn: nhân vật và sinh vật 2D trong môi trường 3D.

## Định hướng đã chốt
- Engine: Godot 4.7.2 cho prototype; phiên bản cho Foundation chốt khi đóng Milestone 0
- Ngôn ngữ: GDScript
- Nền tảng phát hành chính thức: Windows, Android và iOS (build và kiểm thử iOS chờ môi trường macOS/Xcode)
- Đồ họa: nhân vật và sinh vật là 2D sprite, không dùng nhân vật 3D (G29); người có dáng mũm mĩm khoảng 2,5 đầu; môi trường 3D cel shading, outline rõ. "HD-2D" chỉ là tên gọi nội bộ
- Chế độ: single-player, offline trước; PvP online là dự án riêng sau Vertical Slice (ADR-0012)
- Tên dự án và thuật ngữ hiện tại là provisional

## Bắt đầu nhanh
1. Lấy nhánh dùng chung mới nhất: `claude/project-thread-g454ap`.
2. Cài công cụ theo `docs/planning/M0.2_SETUP_GUIDE.md`.
3. Mở `project.godot` bằng Godot 4.7.2. Cảnh mặc định là cảnh đo M0.2; bản chơi thử là `scenes/demo/demo_main.tscn`.
4. AI đọc `AGENTS.md`, `CLAUDE.md` và Decision Register trước khi làm việc.

## Nguồn sự thật
- `docs/decisions/DECISION_REGISTER.md`: mọi quyết định đã duyệt và lý do. Mục đang chờ hoặc hoãn: `docs/planning/M0.1_DECISION_MATRIX.md`.
- `AGENTS.md`: quy tắc và vai trò chung cho mọi AI. `CLAUDE.md`: phần bổ sung cho Claude Code. `docs/WORKFLOW.md`: quy trình làm việc.
- `docs/art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md`: nguồn duy nhất về phong cách hình ảnh.
- `docs/design/GDD.md`: game cần trở thành sản phẩm gì.
- `docs/design/STORY_DESIGN_GUIDE.md`: tài liệu định hướng cốt truyện và thiết kế do Product Owner cung cấp; khi khác với quyết định đã duyệt thì theo Decision Register.
- `docs/technical/TDD.md`: hệ thống dự kiến được xây dựng như thế nào.
- `docs/architecture/ARCHITECTURE.md`: ranh giới và nguyên tắc kiến trúc.
- `docs/planning/ROADMAP.md` và `docs/planning/MILESTONES.md`: các giai đoạn phát triển. `docs/planning/MASTER_DEVELOPMENT_ROADMAP.md` là bản tổng hợp để dễ đọc.
- `docs/planning/TASKS.md`: công việc hiện tại.
- `docs/reports/PROGRESS.md`: trạng thái thực tế.
- `docs/decisions/ADR/`: quyết định kiến trúc đã được chấp thuận.

Nếu tài liệu mâu thuẫn, Claude phải dừng và báo Product Owner, không tự chọn cách hiểu.

## Quan trọng
MONSTERBOUND là IP nguyên bản. Chỉ lấy cảm hứng ở cấp độ thể loại và trải nghiệm chung; không sao chép Pokémon, nhân vật, tên, tạo hình, bản đồ, cốt truyện, âm nhạc, UI hoặc dữ liệu có bản quyền.
