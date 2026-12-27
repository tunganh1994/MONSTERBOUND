# ADR-0009: Phong cách vẽ 2D nét rõ trong môi trường 3D

- Status: Accepted (2026-12-27), **thay một phần bởi [ADR-0010](0010-3d-cel-shaded-characters.md)**: nhân vật và sinh vật là model 3D, không còn là sprite 2D. Art Direction mục tiêu: Approved (2026-12-27). Cách vẽ sprite và chi phí trên máy thật: Prototype Required
- Date: 2026-12-27
- Decision owners: Product Owner
- Thay thế: phần pixel art trong quyết định G1 cũ

> Từ 2026-12-28, mọi chỗ bên dưới nói nhân vật hoặc sinh vật là sprite 2D chỉ để tra cứu. Outline, màu, cel shading, phạm vi phê duyệt và các quy định đi kèm vẫn có hiệu lực. Riêng cụm "DOF nổi bật" được thay bằng DOF nhẹ (G17, [Visual Style Guide](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md)).

## Context
G1 cũ chọn sprite pixel art. Sau khi xem các ảnh tham khảo, Product Owner muốn đường nét rõ, màu đậm và không nhợt nhạt. Môi trường 3D, ánh sáng và DOF vẫn giữ nguyên.

## Options considered
1. **Người, NPC và sinh vật đều vẽ 2D nét rõ, đặt trong cảnh 3D.** Cả game cùng một phong cách.
2. **Sinh vật nét rõ, người giữ pixel art.** Ít thay đổi hơn, nhưng hai kiểu vẽ đứng cạnh nhau dễ bị lệch.
3. **Dựng nhân vật và sinh vật bằng model 3D.** Mỗi con cần model và chuyển động riêng, tốn công và nặng máy hơn.

## Decision
Chọn phương án 1.

- Người, NPC và sinh vật là sprite 2D có viền rõ, màu đậm và bóng đổ thành mảng.
- Môi trường 3D, ánh sáng và DOF nổi bật.
- Màu nhân vật không được nhợt nhạt dưới ánh sáng, sương và tonemapping của cảnh.
- Hình ảnh phải nguyên bản hoặc có license phù hợp. Ảnh tham khảo của bên khác không được đưa vào repository hoặc tài liệu.
- Chưa có thiết kế nhân vật hoặc sinh vật nào được duyệt là art chính thức (G7 vẫn Deferred).

### Art Direction được duyệt (2026-12-27)
Product Owner đã xem hai hình prototype `canh_nguoi_va_sinh_vat.png` và `canh_goc_nhin_xa.png`, và duyệt phong cách của chúng làm mục tiêu:
- 3D Stylized và Cel Shading.
- Cartoon Fantasy cho nhân vật và sinh vật.
- Outline rõ ràng.
- Môi trường 3D nhiều lớp chiều sâu.
- Ánh sáng và bóng đổ mang phong cách hoạt hình.

Trong hai hình này, nhân vật và sinh vật là sprite 2D, còn môi trường là 3D dùng cel shading.

**Phạm vi phê duyệt:** chỉ Art Direction và việc tiếp tục M0.2. Chưa phê duyệt Foundation, gameplay hoặc chất lượng đồ họa cuối cùng.

**Quy định đi kèm:**
- Prototype phải là cảnh 3D thật trong Godot, không dùng ảnh minh họa tĩnh thay thế.
- Có thể tinh chỉnh cây cỏ và môi trường, nhưng không tự đổi Art Direction.
- Nếu Android không đạt được phong cách này, báo phương án và đánh đổi để Product Owner quyết định. Không tự hạ tiêu chuẩn mỹ thuật.

## Rationale
Người và sinh vật luôn đứng cạnh nhau, nên cùng một kiểu nét và màu sẽ đồng bộ. Sprite 2D vẫn dùng được pipeline đang thử, không phải làm model 3D cho từng con.

## Consequences
- Positive: Hình rõ và nổi khỏi nền. Kiến trúc, dữ liệu và luật chơi không đổi.
- Negative: Sprite cần độ phân giải cao hơn pixel art, nên tốn bộ nhớ và dung lượng hơn. Mỗi khung hình chuyển động cũng tốn công vẽ hơn.
- Risks:
  - Viền mảnh dễ bị răng cưa hoặc nhấp nháy khi camera di chuyển.
  - DOF có thể làm mờ sprite. Trong một cảnh mẫu chạy Mobile renderer, cách vẽ có alpha làm DOF mờ mặt sinh vật; cắt cứng phần trong suốt thì hết mờ nhưng viền hơi răng cưa. Mẫu này chỉ chạy trên GPU giả lập bằng phần mềm, chưa đo trên máy thật.
  - Cel shading, outline và cỏ dày của môi trường có thể nặng trên điện thoại; chưa có số đo.
  - Sprite không nhận ánh sáng thì giữ màu tốt, nhưng có thể trông tách khỏi cảnh ban đêm.
- Follow-up work: Kiểm chứng trong M0.2. Chọn độ phân giải chuẩn và số khung hình cho sprite trước khi sản xuất art.

## Validation
- Product Owner xem trên Windows và điện thoại thật, xác nhận nét rõ và màu không nhợt ở cả Day và Night.
- Đo RAM và thời gian khung hình với sprite nét rõ, không dùng số đo của sprite pixel.
