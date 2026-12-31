# ADR-0005: JSON Save System

- Status: Accepted (2026-12-27). Schema đầy đủ: Deferred
- Date: 2026-12-26
- Decision owners: Product Owner

## Context
Người chơi giữ save qua nhiều bản cập nhật. Trên điện thoại, game có thể bị tắt giữa lúc đang ghi file. Schema chi tiết chưa thể chốt vì chưa có tính năng.

## Options considered
1. **JSON có phiên bản.** Dễ đọc, dễ kiểm tra và migration. File lớn hơn và phải tự kiểm tra kiểu dữ liệu.
2. **Godot Resource (`.tres`, `.res`).** Ít code hơn, nhưng Resource có thể kèm script nên không an toàn với file người dùng sửa được. Save cũng bị gắn với cấu trúc class.
3. **Định dạng nhị phân riêng.** Nhỏ và nhanh, nhưng khó kiểm tra và khó sửa khi hỏng.

## Decision
Chọn JSON làm định dạng save chính.

- **Phiên bản:** mỗi save có `save_version`. Migration đi từng bước, từ N lên N+1. *Bổ sung 2026-12-29 (O7, ADR-0012): save có thêm `content_version`.*
- **Tham chiếu:** chỉ dùng stable ID dạng chuỗi. Không lưu Node reference, array index hoặc absolute path.
- **Nội dung:** chỉ lưu Runtime Instance. Definition nằm trong nội dung game.
- **Validation:** kiểm tra cấu trúc, kiểu, khoảng giá trị và ID trước khi đưa dữ liệu vào Domain.
- **Atomic write:** ghi file tạm, đọc lại và kiểm tra, chuyển save hiện tại thành bản sao lưu, rồi đổi tên file tạm thành save chính.
- **Khôi phục:** nếu save chính hỏng hoặc thiếu, thử bản sao lưu và báo cho người chơi. Không âm thầm tạo save mới.
- **Đường dẫn:** chỉ dùng `user://` và dấu `/`. Không ghi cứng đường dẫn của Windows hoặc nền tảng khác.
- **Khi app bị tạm dừng:** ghi save phải ngắn. iOS chỉ cho khoảng 5 giây sau khi app bị tạm dừng, quá thời gian đó app bị tắt. Không dùng thời điểm này làm điểm lưu duy nhất.
- **Phiên bản mới hơn:** từ chối tải và không ghi đè.

## Rationale
JSON đủ cho một game theo lượt, dễ tìm lỗi trong quá trình phát triển, và không chạy code khi tải. Khóa schema sớm sẽ phải sửa lại nhiều lần.

## Consequences
- Positive: Cập nhật game không làm mất tiến trình. Lỗi save dễ tìm.
- Negative: Mỗi thay đổi schema cần migration và test. Người chơi có thể tự sửa save.
- Risks: JSON của Godot chuyển mọi số thành float, nên số nguyên phải được kiểm tra và đổi lại khi tải.
- Follow-up work: Chốt schema theo từng tính năng ở Foundation và Vertical Slice.

## Validation
Test bắt buộc:
- Save hỏng: khôi phục từ bản sao lưu.
- Ghi bị ngắt ở từng bước: luôn còn một save đọc được.
- Migration từ từng phiên bản cũ, dùng file mẫu lưu trong repo.

Test thêm (thời gian ghi khi app bị tạm dừng đo trên máy Android thật, rồi trên iOS khi có bản build): save từ phiên bản mới hơn, số nguyên giữ đúng kiểu, và tải lại đúng sau khi khởi động lại game.
