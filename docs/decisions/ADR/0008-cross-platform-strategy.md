# ADR-0008: Chiến lược đa nền tảng Windows, Android và iOS

- Status: Accepted (2026-12-27). Build và kiểm thử iOS: Deferred
- Date: 2026-12-27
- Decision owners: Product Owner
- Thay thế: ADR-0003

## Context
MONSTERBOUND sẽ phát hành trên cả Windows, Android và iOS. Product Owner có máy Windows, một điện thoại Android, một iPhone và một iPad, nhưng chưa có máy Mac. Godot chỉ export iOS được trên macOS có Xcode, nên hiện chưa thể tạo bản build iOS.

## Options considered
1. **Godot, một codebase cho ba nền tảng, thiết kế đa nền tảng từ đầu.** iOS chỉ chờ môi trường build.
2. **Godot, làm Windows và Android trước, tính iOS sau.** Ít việc hơn lúc đầu, nhưng dễ phải sửa lại UI, save và input.
3. **Flutter hoặc React Native.** Đây là framework giao diện ứng dụng, không thay thế được game engine cho môi trường 3D, ánh sáng, bóng, DOF, sprite, animation và gameplay.

## Decision
Chọn phương án 1.

- Windows, Android và iOS đều là **nền tảng phát hành chính thức**, dùng chung một codebase Godot 4.x và GDScript.
- Chỉ việc build và kiểm thử iOS được hoãn, cho tới khi có macOS và Xcode. Trước lúc đó không được ghi là iOS đã được kiểm thử.
- Từ M0.3 (nay là milestone M1, Foundation), mọi tính năng tuân theo các yêu cầu đa nền tảng ở mục 9 của [TDD](../../technical/TDD.md). M0.2 giữ nguyên phạm vi Windows và Android.
- Chất lượng hình ảnh và hiệu năng được kiểm chứng riêng trên từng nền tảng. Kết quả của Android không dùng để kết luận cho iOS.
- Không phát hành iOS khi chưa qua **iOS Release Gate** trong [ROADMAP](../../planning/ROADMAP.md).
- Chỉ tạo adapter khi có tính năng thật sự cần API riêng của một nền tảng.

Giữ nguyên từ ADR-0003:
- Màn hình ngang là hướng duy nhất trên Android trong initial scope. Product Owner duyệt áp dụng màn hình ngang cho cả iPhone và iPad (P12, 2026-12-27).
- Mức Android tối thiểu tạm là arm64 và Android 10 (API 29), cần kiểm chứng.

## Rationale
Sửa UI, save, input và tên file từ đầu rẻ hơn nhiều so với sửa sau khi đã có nội dung. Godot đã che phần lớn khác biệt giữa các nền tảng, nên chỉ cần quy tắc rõ ràng và rất ít code riêng.

## Consequences
- Positive: Một codebase, một bộ luật chơi, một định dạng save cho ba nền tảng.
- Negative: UI phải hoạt động từ tỷ lệ 4:3 của iPad tới màn hình điện thoại rất dài, và phải kiểm tra ngay từ Foundation.
- Risks:
  - Lỗi riêng của iOS không lộ ra cho tới khi có bản build đầu tiên. Đã có báo cáo lỗi còn mở với Godot 4.7.2: [treo khi chuyển sang scene 3D](https://github.com/godotengine/godot/issues/125817), [văng khi iPadOS cấp cửa sổ mới](https://github.com/godotengine/godot/issues/125807), [văng lúc mở trên chip A10](https://github.com/godotengine/godot/issues/124881).
  - Từ iPadOS 26, Apple bỏ dần chế độ bắt buộc toàn màn hình. App build bằng iOS 27 SDK có thể bị đổi kích thước cửa sổ trên cả iPhone và iPad ([TN3192](https://developer.apple.com/documentation/technotes/tn3192-migrating-your-app-from-the-deprecated-uirequiresfullscreen-key)). Khóa màn hình ngang không bảo đảm game luôn có khung hình ngang.
  - Mỗi năm Apple có thể nâng phiên bản Xcode và SDK bắt buộc.
- Follow-up work: Chạy một bản iOS rút gọn ngay khi có macOS/Xcode hoặc dịch vụ build macOS, trước khi sản xuất nội dung (P13, đã duyệt 2026-12-27), rồi cập nhật ADR-0002 với kết quả renderer trên iOS.

## Validation
- Windows và Android: build, cài và chạy trên máy thật ở mỗi milestone.
- iOS: đạt đủ iOS Release Gate, trên iPhone và iPad thật.
- Trước khi có Mac: kiểm tra UI ở nhiều tỷ lệ màn hình trên Windows, kiểm tra tự động tên file, và test lưu khi app bị tạm dừng trên Android. Các kiểm tra này giảm rủi ro nhưng không thay thế việc thử iOS thật.
