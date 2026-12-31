# ADR-0010: Nhân vật và sinh vật là model 3D cel shading

- Status: **Superseded** bởi [ADR-0011](0011-hybrid-2d-sprite-first.md) từ 2026-12-29 (G29: không dùng nhân vật 3D). Nội dung bên dưới giữ làm lịch sử. Trước đó: Accepted (2026-12-28). Hiệu năng và cách vẽ outline trên điện thoại: Prototype Required. Với nhân vật và sinh vật làm mới, phần "model 3D" được thay bởi [ADR-0011](0011-hybrid-2d-sprite-first.md)
- Date: 2026-12-28
- Decision owners: Product Owner
- Thay thế: phần "sprite 2D" trong [ADR-0009](0009-clean-line-art-direction.md). Art Direction trong ADR-0009 vẫn giữ nguyên.

## Context
Product Owner không chấp nhận mẫu đi bộ 2D đầu tiên. Yêu cầu mới là đầu, thân và mắt cùng quay theo hướng đi, xoay mượt, phối hợp được các animation và không trượt chân.

## Options considered
1. **Model 3D có khung xương, giữ outline và màu.** Xoay mượt mọi hướng. Giáo sư và sinh vật cũng phải dựng lại.
2. **Vẽ 2D riêng từng hướng.** Giữ đúng nét vẽ, nhưng đổi hướng là nhảy tranh, và mỗi động tác phải vẽ khoảng 5 hướng.

## Decision
Chọn phương án 1.

- Nhân vật chính, NPC và sinh vật là model 3D cel shading, giữ outline rõ và màu đậm. Nhân vật chính làm trước, giáo sư và sinh vật dựng lại sau.
- Phong cách theo [Visual Style Guide](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md) và hai ảnh chuẩn trong đó.
- Hình vẽ trước, bên và sau có thể dùng làm mẫu để dựng model, không phải hình dùng trực tiếp trong game.
- **Ngoại hình cuối cùng của nhân vật chính chưa được duyệt.** Model đưa vào prototype sau khi Product Owner duyệt mẫu.
- Yêu cầu chuyển động nằm ở mục 7.1 của [TDD](../../technical/TDD.md).

## Rationale
Theo đề xuất đã được chọn, chỉ khối 3D đáp ứng được yêu cầu xoay mượt và phối hợp animation.

## Consequences
- Positive: Một model dùng được cho mọi hướng và mọi góc camera. Animation có thể dùng lại giữa các nhân vật có khung xương giống nhau.
- Negative: Mỗi sinh vật cần model, khung xương và animation riêng. ADR-0009 từng loại cách này vì tốn công và nặng máy hơn; nay Product Owner chọn để có chuyển động đúng.
- Risks:
  - Model dựng từ ảnh có thể không đẹp sát ảnh gốc; chưa kiểm chứng.
  - Số đo M0.2 với nhân vật 2D không đại diện cho nhân vật 3D.
  - Khối lượng dựng sinh vật có thể giới hạn quy mô bộ sưu tập. Cần đo công sức trên vài con đầu tiên trước khi đặt số lượng.
- Follow-up work: Đo lại trên Redmi K100 Pro Max với nhân vật 3D. Đặt giới hạn số đa giác, xương và vật liệu từ kết quả đo.

## Validation
- Video đủ 7 tình huống ở mục 7.1 của TDD, do Product Owner đánh giá. **Đã duyệt 2026-12-28 (G19), chỉ phần chuyển động.**
- Product Owner duyệt ngoại hình nhân vật chính so với ảnh chuẩn.
- Đo FPS, thời gian khung hình và RAM trên máy thật.
