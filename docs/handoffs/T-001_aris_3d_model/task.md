# T-001: Chọn cách làm model 3D cho Aris

- Trạng thái: MISSING_CONTEXT (xem Giả định)
- Người ghi hiện tại: Claude
- Lượt đã dùng: ChatGPT 0/2, Antigravity 0/2

## Mục tiêu và tiêu chí đạt
Chọn một cách làm model 3D có khung xương cho Aris (CHAR-001) để đưa vào prototype M0.2. Task này chỉ chọn cách làm, chưa làm model.

- [ ] So sánh ít nhất ba cách: tự dựng, công cụ tạo model từ ảnh, thuê artist.
- [ ] Mỗi cách có chi phí, công sức, giấy phép sử dụng thương mại, và khả năng dùng lại chuyển động đã duyệt.
- [ ] Có một khuyến nghị và một cách kiểm tra nhỏ trước khi làm thật.

## Quyết định liên quan
Nội dung đầy đủ ở [Decision Register](../../decisions/DECISION_REGISTER.md).

- **G1:** "Người, NPC và sinh vật là model 3D cel shading, giữ outline rõ và màu đậm, không nhợt nhạt"
- **G10:** "Không tự ý hạ tiêu chuẩn mỹ thuật."
- **G16:** "Tạm dừng đo hiệu năng trên điện thoại, chờ nhân vật chính 3D"
- **G19:** "Chỉ duyệt chuyển động, chưa duyệt ngoại hình."
- **G6:** "Dùng placeholder có license phù hợp"
- **C7:** không phát sinh chi phí khi chưa được đồng ý.

## File cần đọc
- [ADR-0010](../../decisions/ADR/0010-3d-cel-shaded-characters.md)
- [Visual Style Guide](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md)
- [Character Asset Registry](../../art/CHARACTER_ASSET_REGISTRY.md), mục CHAR-001, và 6 ảnh trong `approved/`
- [TDD](../../technical/TDD.md), mục 7.1

## Ngoài phạm vi
Sinh vật, NPC, gameplay, cài công cụ, mua dịch vụ.

## Giả định
- `MISSING_CONTEXT`: Character Asset Registry ghi bộ 6 ảnh Aris đã được duyệt ngày 2026-12-28, nhưng G1 và ADR-0010 ghi ngoại hình cuối chưa duyệt. Câu hỏi cho Product Owner: bộ 6 ảnh này có phải ngoại hình chính thức để dựng model 3D không?

## Tổng hợp

## Quyết định của Product Owner
