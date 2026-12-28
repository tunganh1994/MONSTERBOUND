---
task_id: T-001
status: done
cited_decisions: [G1, G6, G10, G16, G19, G20, C2, C7]
needs_approval: true
reviewed_commit: d9c294e
---

## Đề xuất

Dùng bản tự dựng cho prototype M0.2 nếu Product Owner chấp nhận ngoại hình. Nếu chưa đạt, thử công cụ tạo model từ ảnh trước khi nghĩ tới thuê artist.

| | Tự dựng bằng code | Công cụ tạo từ ảnh | Thuê artist |
|---|---|---|---|
| Chi phí | 0 đồng, chỉ tốn hạn mức Claude | [Tripo Pro 20 USD/tháng](https://tripo3d.ai/pricing), có nhận nhiều góc ảnh. Meshy Pro cũng [khoảng 20 USD/tháng](https://blog.technoa5bar.com/2026/12/meshy-7-5-review.html) | Khoảng [2.000 đến 7.500 USD](https://framesixty.com/3d-character-modeling-services/) gồm gắn xương; nguồn khác ghi [1.900 đến 10.000 USD](https://www.freelancerates.net/3d-artist). Đây là giá quốc tế, chưa hỏi giá ở Việt Nam |
| Thời gian | Đã có bản thử | Chưa thử. Phần sửa và gắn lại xương là chính | 10 đến 20 ngày làm việc |
| Giấy phép thương mại | Không phụ thuộc công cụ tạo model | Gói trả phí cho dùng thương mại. Gói miễn phí của Tripo ghi không thương mại trên trang giá, nhưng blog của họ lại ghi CC BY, nên không dùng cho game | Phải ghi trong hợp đồng: chuyển giao bản quyền và file nguồn |
| Dùng lại chuyển động G19 | Có, cùng 27 xương và tên xương | Phải gắn lại vào 27 xương. Khăn, túi, tóc, áo cần làm tay, và phải kiểm tra lại trượt chân | Có, nếu giao bộ xương làm yêu cầu |
| Giống ảnh đã duyệt | Đúng màu và phụ kiện, còn thô ở bàn tay, tóc và viền | Chưa biết | Khả năng cao nhất, tùy artist |
| Làm tiếp NPC, sinh vật | Mỗi con phải viết lại nhiều phần | Có thể nhanh nhất | Đắt nhất |

**Bản tự dựng** (đo từ file GLB): 64.376 tam giác, 27 xương, có animation idle và walk. Kiểm tra 7 tình huống: chân không trượt, thời gian xoay như bản đã duyệt. Nét viền vẽ phần thân thêm một lần. Chưa đo trên điện thoại (G16).

**Công cụ mã nguồn mở** không hợp lúc này. [Hunyuan3D 2.1](https://github.com/Tencent-Hunyuan/Hunyuan3D-2.1) cấm dùng cả kết quả ở EU, Anh và Hàn Quốc, trong khi game định phát hành trên Steam. [TRELLIS.2](https://github.com/microsoft/TRELLIS.2) dùng giấy phép MIT nhưng cần card NVIDIA 24 GB và mới thử trên Linux.

## Lý do (kèm ID quyết định)
- G19 đã duyệt chuyển động, nên cách giữ nguyên bộ xương ít rủi ro nhất.
- C7: hai cách sau tốn tiền, chỉ làm khi được đồng ý.
- G10: bản tự dựng không được dùng làm lý do hạ tiêu chuẩn hình ảnh.

## Rủi ro
- Claude vừa làm bản tự dựng vừa viết so sánh này. Theo C2, Product Owner là người nghiệm thu ngoại hình.
- Model từ công cụ AI thường có lưới khó biến dạng; cần thử ở vai, khăn và túi.
- Giá và điều khoản xem ngày 2026-12-28, có thể đổi. Phải đọc lại trước khi trả tiền.
- Ảnh gốc của Aris do AI tạo, nên theo [quy định của Steam](https://partner.steamgames.com/doc/gettingstarted/contentsurvey) có thể phải khai báo nội dung AI khi phát hành, dù chọn cách nào.

## Câu hỏi còn mở
1. Ngoại hình bản tự dựng có đủ cho prototype không?
2. Nếu chưa, có cho thử Tripo Pro một tháng (20 USD) không? Kiểm tra nhỏ: tạo Aris từ 4 góc ảnh, gắn vào 27 xương, quay lại 7 tình huống của TDD 7.1, rồi đặt cạnh bản tự dựng.
