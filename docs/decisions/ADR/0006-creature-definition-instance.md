# ADR-0006: Creature Definition/Instance

- Status: Accepted (2026-12-27). Danh sách thuộc tính đầy đủ: Deferred
- Date: 2026-12-26
- Decision owners: Product Owner

## Context
Game sẽ có nhiều loài sinh vật, và người chơi có thể sở hữu nhiều cá thể cùng loài. Cần thêm và cân bằng loài mà không sửa code hoặc làm hỏng save.

## Options considered
1. **Definition/Instance, data-driven.** Dữ liệu loài và dữ liệu cá thể tách riêng. Cần công cụ kiểm tra dữ liệu.
2. **Mỗi loài là một class hoặc scene.** Dễ làm vài loài đầu, nhưng code tăng theo số loài.
3. **Chép toàn bộ dữ liệu loài vào từng cá thể.** Đơn giản khi đọc, nhưng save lớn và thay đổi cân bằng không áp dụng cho cá thể cũ.

## Decision
Chọn phương án 1.

| | CreatureDefinition | CreatureInstance |
|---|---|---|
| Là gì | Mô tả một loài | Một cá thể trong save |
| Thay đổi khi chơi | Không, chỉ đọc | Có |
| Ví dụ trong Vertical Slice | ID, tên, hệ, chỉ số chiến đấu cố định, danh sách đòn | ID cá thể, ID loài, HP hiện tại, trạng thái |
| Nằm ở đâu | Nội dung đóng gói cùng game | File save JSON |

- CreatureInstance tham chiếu loài bằng stable ID, không chép chỉ số.
- *Bổ sung 2026-12-29 (O7, ADR-0012):* ID cá thể là duy nhất toàn cục, không phải số đếm theo từng save.
- Level, XP, nature và evolution chưa có trong Vertical Slice.
- ID đã phát hành không được đổi nghĩa hoặc dùng lại.

## Rationale
Thêm loài chỉ cần thêm dữ liệu. Cân bằng một loài áp dụng cho mọi cá thể, và save gọn hơn.

## Consequences
- Positive: Mở rộng số loài mà không tăng code.
- Negative: Cần kiểm tra dữ liệu, và phải tra Definition khi cần chỉ số.
- Risks: Xóa hoặc đổi ID loài đã phát hành làm hỏng save.
- Follow-up work: Viết công cụ kiểm tra dữ liệu ở Foundation. Chốt thuộc tính theo từng tính năng.

## Validation
- Thêm một loài thử nghiệm chỉ bằng dữ liệu, không sửa code.
- Công cụ kiểm tra báo lỗi khi trùng ID, thiếu tham chiếu hoặc chỉ số ngoài khoảng cho phép.
- Đổi chỉ số một loài rồi tải save cũ: cá thể dùng chỉ số mới.
