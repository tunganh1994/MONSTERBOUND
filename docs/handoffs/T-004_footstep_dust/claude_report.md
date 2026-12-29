# T-004 FX-001_FOOT_DUST v02: Asset Review Report (Claude)

- **Kết quả: REVISION_REQUIRED**
- Vòng 1/2, 2026-12-29. Đã xem commit `1f44359` (PR 13). Token: not available.
- `task.md` và các file asset đang nằm trong PR 13, nên báo cáo này để thành file riêng.

![Ảnh kiểm tra](review_v02_trial.png)

| Nhóm | Kết quả |
|---|---|
| K1 đến K6, K8 đến K10 (đo bằng script và đọc manifest) | Đạt: 1152×128 RGBA, ô 192×128, cách mép ô ít nhất 7 px, 6 khung rời trùng từng pixel với sheet, SHA-256 khớp, không có quầng trắng, không có bóng nền. K7 không áp dụng |
| Import thử vào Godot 4.7.2 | Đạt: chạy đúng 6 khung, 15 FPS, một lần, ở lại chỗ đặt chân |
| Hướng hình ảnh | Đúng hướng Product Owner chọn ngày 2026-12-29 (bụi dẹt, không viền đậm). Việc khác đặc tả cũ **không phải lỗi** |
| Hình và animation ở cỡ thật | Chưa đạt, ba lỗi bên dưới |

| Lỗi | Khung | Tiêu chí | Cần sửa thành | Mức |
|---|---|---|---|---|
| Phần nâu bên dưới bị cắt bằng một đường ngang thẳng, trông như cái đĩa hoặc vũng nước. Ở khung 2 và 3, đường này dài khoảng 90 đến 100 px | 1, 2, 3, và cụm bên phải của khung 4 | STYLE-05, "tuân thủ Visual Style Guide" | Ranh giới sáng tối lượn theo từng cụm bụi, mép dưới gợn không đều | Bắt buộc |
| Bụi chỉ lan ngang, chưa phồng lên | 2, 3 | Tiêu chí riêng 2 | Có 2 đến 3 cụm bụi nổi rõ, cao thấp khác nhau, vẫn dẹt và lệch hai bên | Bắt buộc |
| Quá mờ trên cỏ: độ tương phản trung vị với `#71B838` chỉ 1,07 đến 1,09 ở khung 1 đến 3 (1,00 là không thấy gì), 1,04 ở khung 4, 1,02 ở khung 5 | 1 đến 5 | STYLE-12 | Màu kem sáng và đặc hơn ở khung 1 đến 3 (alpha đang có trung vị 142 đến 164 trên 255). Khung 4 còn thấy rõ, chỉ khung 5 mới mờ | Bắt buộc |

Giữ nguyên: kích thước sheet, gốc (96, 112), khung 6 rỗng, tông màu đất ấm, không viền đậm. Bản sửa là `v03`; giữ `v01` và `v02`.

**Cỡ hiển thị đã thử:** 0,0055 và 0,0085 m mỗi pixel, tức bụi rộng khoảng 0,95 và 1,5 m (Aris cao 2,55 m). Sẽ chốt cùng `v03`.

**Cần chỉnh trong tài liệu:** mục 1 của `task.md` còn ghi "2–3 cụm bụi tròn màu kem; viền rõ; cạnh cứng". Người viết đặc tả sửa lại theo hướng mới. Mã T-004 đang dùng cho cả việc này và giáo sư Vance.

REVISION_REQUIRED không thay quyết định của Product Owner. Báo cáo này không sửa asset nào.
