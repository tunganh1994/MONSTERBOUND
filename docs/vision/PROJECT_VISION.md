# PROJECT VISION

## One-sentence vision
MONSTERBOUND là một game nhập vai phiêu lưu thu thập sinh vật nguyên bản, nơi người chơi khám phá một thế giới rộng lớn, xây dựng đội hình sinh vật và vượt qua các thử thách chiến thuật theo lượt.

## Product pillars
1. **Explore** — khám phá vùng đất, thị trấn, hang động, tuyến đường và bí mật.
2. **Collect** — gặp gỡ, thu phục, huấn luyện và phát triển bộ sưu tập sinh vật.
3. **Strategize** — xây dựng đội hình, lựa chọn kỹ năng và khai thác tương tác hệ.
4. **Progress** — hoàn thành nhiệm vụ, thử thách vùng, giải đấu và nội dung hậu truyện.

## Product boundaries
- Game đơn, offline trong giai đoạn đầu. PvP online đến sau Vertical Slice (ADR-0012).
- Windows, Android và iOS là ba nền tảng phát hành chính thức, dùng chung một codebase.
- HD-2D là định hướng hình ảnh: nhân vật và sinh vật là 2D sprite cel shading, không dùng nhân vật 3D (G29), outline rõ, màu đậm trong môi trường 3D (ADR-0009, ADR-0011), cần prototype sớm để kiểm chứng hiệu năng và khả năng đọc hình.
- Massive là tầm nhìn dài hạn; nội dung được phát triển theo vùng và milestone.
- Không dùng tài sản, tên gọi, nhân vật, cốt truyện, bản đồ, âm nhạc hoặc dữ liệu Pokémon.

## Success criteria for the first playable slice
Người chơi có thể:
- di chuyển trong một khu vực nhỏ,
- tương tác với NPC,
- nhận một nhiệm vụ đơn giản,
- gặp một sinh vật hoang dã,
- tham gia trận chiến theo lượt,
- thu phục sinh vật,
- lưu và tải lại tiến trình.

Vertical slice phải chạy được trên Windows và có bản kiểm thử Android trước khi mở rộng sản xuất nội dung. Bản iOS được build và kiểm thử khi có môi trường macOS/Xcode, và bắt buộc phải đạt iOS Release Gate trước khi phát hành.
