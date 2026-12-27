# ADR-0004: Four-layer Architecture

- Status: Accepted (2026-12-27)
- Date: 2026-12-26
- Decision owners: Product Owner

## Context
MONSTERBOUND là game dài hạn, do một người phát triển cùng Claude. Luật chiến đấu, thu phục và quest sẽ thay đổi nhiều lần, nên phải kiểm thử được mà không cần mở scene. Battle AI và người chơi phải dùng cùng một bộ luật.

## Options considered
1. **Kiến trúc 4 lớp.** Luật chơi tách khỏi giao diện và file. Cần nhiều file hơn.
2. **Đặt logic ngay trong node và scene.** Nhanh lúc đầu, nhưng khó test và dễ hỏng luật chơi khi sửa giao diện.
3. **Entity Component System.** Mạnh khi có rất nhiều thực thể cùng lúc, nhưng không khớp với cách làm của Godot và quá phức tạp cho game theo lượt.

## Decision
Chọn phương án 1.

| Lớp | Trách nhiệm | Không được làm |
|---|---|---|
| Presentation | Scene, UI, animation, input | Tính sát thương, tự đổi trạng thái game |
| Application | Điều phối các use case | Chứa công thức hoặc luật chơi |
| Domain | Luật chơi, entity, value object | Dùng Node, Scene Tree, UI hoặc đọc ghi file |
| Infrastructure | Persistence, file system, dịch vụ kỹ thuật | Quyết định luật chơi |

Hướng phụ thuộc: Presentation → Application → Domain. Infrastructure hiện thực interface mà Application hoặc Domain yêu cầu.

Giới hạn để tránh over-engineering:
- Chỉ tạo interface khi có ít nhất hai cách hiện thực, hoặc khi cần thay thế để test.
- Không tạo service, event hay adapter trước khi có tính năng dùng đến.
- Không tạo một GameManager quản lý mọi thứ.
- Code thử nghiệm trong `prototype/` không bắt buộc theo 4 lớp, và không được dùng lại làm nền gameplay.

## Rationale
Luật chơi test được nhanh và không phụ thuộc hình ảnh. AI dùng chung Battle Engine với người chơi nên chỉ có một nơi cần kiểm tra. Phần riêng của từng nền tảng nằm ngoài Domain, nên Windows, Android và iOS dùng chung một bộ luật chơi (ADR-0008).

## Consequences
- Positive: Dễ test, dễ thay giao diện, ít lỗi lan giữa các phần.
- Negative: Nhiều file hơn và cần giữ kỷ luật về hướng phụ thuộc.
- Risks: Trừu tượng hóa quá mức, hoặc luật chơi dần lọt vào UI.
- Follow-up work: Thêm kiểm tra hướng phụ thuộc ở Foundation.

## Validation
- Test Domain chạy headless mà không mở scene.
- Kiểm tra tự động báo lỗi khi `scripts/domain/` tham chiếu tới Node, presentation hoặc infrastructure.
- Trong Vertical Slice, người chơi và Battle AI đi qua cùng một hàm xử lý hành động.
