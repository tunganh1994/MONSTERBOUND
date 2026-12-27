# ADR-0003: Windows và Android, màn hình ngang

- Status: Superseded by [ADR-0008](0008-cross-platform-strategy.md) (2026-12-27)
- Date: 2026-12-26
- Decision owners: Product Owner

> Nội dung dưới đây được giữ để tra cứu. Phần nói iOS nằm ngoài cam kết **không còn hiệu lực**: iOS là nền tảng phát hành chính thức theo ADR-0008.

## Context
Product Owner xác nhận hiện chỉ có máy Windows và một điện thoại Android thật (Redmi K100 Pro Max). Chưa có Mac hoặc iPhone. Trước đó trong ngày 2026-12-27 có yêu cầu code chạy được trên iOS; quyết định này thu hẹp yêu cầu đó.

## Options considered
1. Nghiệm thu Windows và Android, giữ code sẵn sàng cho iOS
2. Nghiệm thu cả ba nền tảng
3. Chỉ làm Windows và Android, không quan tâm iOS

Về hướng màn hình: ngang, dọc, hoặc cả hai.

## Decision
- Windows và Android là hai nền tảng được kiểm thử và nghiệm thu.
- Màn hình ngang là hướng mặc định và duy nhất trên Android trong initial scope.
- iOS không nằm trong cam kết nghiệm thu, không tạo build iOS khi chưa có môi trường Apple, và không được ghi là nền tảng đã hỗ trợ.
- Code dùng chung không gọi API riêng của một nền tảng. Phần riêng đặt sau adapter, chỉ tạo khi cần.
- Mức Android tối thiểu tạm là arm64 và Android 10 (API 29), cần prototype kiểm chứng.

## Rationale
Không thể nghiệm thu một nền tảng khi không có thiết bị. Godot cũng bắt buộc export iOS trên macOS có Xcode. Màn hình ngang dùng chung bố cục với Windows. API 29 là mức Godot ghi là tối thiểu nên dùng cho Vulkan 1.1.

## Consequences
- Positive: Phạm vi nghiệm thu khớp với thiết bị đang có, chỉ cần một bố cục.
- Negative: Lỗi riêng của iOS sẽ chỉ lộ ra khi bắt đầu làm iOS.
- Risks: K100 Pro Max là máy cao cấp, kết quả có thể quá lạc quan so với máy phổ thông.
- Follow-up work: Thêm máy Android tầm trung hoặc yếu trước khi chốt mức tối thiểu. Mở ADR mới khi có môi trường Apple.

## Validation
Bản export chạy trên Windows và Redmi K100 Pro Max, màn hình không xoay sang dọc, giao diện không bị safe area che.
