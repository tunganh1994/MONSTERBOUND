# T-001: Chọn cách làm model 3D cho Aris

- Trạng thái: **DỪNG** từ 2026-12-29 (G29: không dùng nhân vật 3D). Giữ làm lịch sử
- Trạng thái trước khi dừng: chờ báo cáo của Antigravity
- Người ghi hiện tại: Antigravity, chỉ file `antigravity_report.md`
- Lượt đã dùng: ChatGPT 0/2, Antigravity 0/2

## Mục tiêu và tiêu chí đạt
Chọn một cách làm model 3D có khung xương cho Aris (CHAR-001) để đưa vào prototype M0.2. Task này chỉ chọn cách làm, chưa làm model.

- [x] So sánh ít nhất ba cách: tự dựng, công cụ tạo model từ ảnh, thuê artist.
- [x] Mỗi cách có chi phí, công sức, giấy phép sử dụng thương mại, và khả năng dùng lại chuyển động đã duyệt.
- [x] Có một khuyến nghị và một cách kiểm tra nhỏ trước khi làm thật.

## Quyết định liên quan
Nội dung đầy đủ ở [Decision Register](../../decisions/DECISION_REGISTER.md).

- **G1:** "Người, NPC và sinh vật là model 3D cel shading, giữ outline rõ và màu đậm, không nhợt nhạt"
- **G10:** "Không tự ý hạ tiêu chuẩn mỹ thuật."
- **G16:** "Tạm dừng đo hiệu năng trên điện thoại, chờ nhân vật chính 3D"
- **G19:** chuyển động của nhân vật chính đã duyệt. Phần "chưa duyệt ngoại hình" đã được G20 thay.
- **G20:** "Duyệt bộ 6 ảnh Aris (CHAR-001) trong `approved/` ngày 2026-12-28 làm ngoại hình chính thức của nhân vật chính"
- **G6:** "Dùng placeholder có license phù hợp"
- **G21:** hướng Hybrid; chưa phải quyết định thuê artist hoặc mua công cụ.
- **C7:** không phát sinh chi phí khi chưa được đồng ý.

## File cần đọc
- [ADR-0010](../../decisions/ADR/0010-3d-cel-shaded-characters.md)
- [Visual Style Guide](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md)
- [Character Asset Registry](../../art/CHARACTER_ASSET_REGISTRY.md), mục CHAR-001, và 6 ảnh trong `approved/`
- [TDD](../../technical/TDD.md), mục 7.1

## Ràng buộc kỹ thuật
Theo báo cáo của Claude khi làm chuyển động G19, chưa đo lại trong task này:

- Model phải dùng được bộ xương hiện có: 27 xương, gồm hông, cột sống, ngực, đầu, hai chân có khớp ngón, hai tay, túi, tóc, đuôi khăn và áo khoác.
- Animation trong file GLB: đứng yên 3,0 giây, đi 0,60 giây. Code Godot xử lý xoay người và giữ bàn chân.
- Model dùng bộ xương khác phải gắn lại xương và kiểm tra lại lỗi trượt chân.
- Model tạm có khoảng 63.000 tam giác, chưa từng được đo trên điện thoại.
- Bản Aris tự dựng có 64.376 tam giác, cùng 27 xương, chưa đo trên điện thoại. Chưa đưa vào repo, chờ Product Owner xem.

## Ngoài phạm vi
Sinh vật, NPC, gameplay, cài công cụ, mua dịch vụ.

## Giả định
Chưa có. Ngoại hình Aris đã được duyệt (G20).

## Tổng hợp
Báo cáo: [claude_report.md](claude_report.md). ChatGPT và Antigravity chưa được gọi khi viết báo cáo này.

Khuyến nghị: dùng bản tự dựng cho prototype nếu Product Owner chấp nhận ngoại hình. Nếu chưa đạt, thử Tripo Pro một tháng. Thuê artist chỉ xem xét cho bản phát hành.

**Lưu ý:** báo cáo được viết trước C14 và G21. Khuyến nghị dùng bản tự dựng không còn hiệu lực.

**Hướng đi: Hybrid (G21).** Bước tiếp theo là Antigravity khảo sát năng lực theo [antigravity_brief.md](antigravity_brief.md). Sau khi có báo cáo, Claude tổng hợp và so sánh các lựa chọn, rồi chờ Product Owner quyết định trước khi làm model chính thức.

## Quyết định của Product Owner
- 2026-12-28, thẻ "Duyệt Aris 3D này để đưa vào bản thử?": "Chờ so sánh cách làm khác". Bản tự dựng chưa được duyệt.
- 2026-12-28: "Đồng ý giao Antigravity đánh giá khả năng sản xuất model 3D Aris và đề xuất pipeline. Chưa cho phép tạo model, mua công cụ hoặc phát sinh chi phí."
- 2026-12-28 (13:41): "Chọn PHƯƠNG ÁN D – HYBRID làm hướng ưu tiên cho T-001 Aris 3D. Đây là quyết định chọn hướng công nghệ, chưa phải quyết định thuê artist hoặc mua công cụ." Đồng thời giao Antigravity khảo sát năng lực, chưa tạo model.
