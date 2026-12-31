# T-XXX: [ID và tên asset, phần cần làm]

- Trạng thái: PROPOSED
- Giai đoạn: [ảnh ban đầu, ChatGPT làm | asset sản xuất, Antigravity làm]
- Người ghi hiện tại: [Nexus | Antigravity | Claude]
- Số vòng review: 0/2

Bỏ dòng không áp dụng, ghi "không áp dụng". Thiếu thông tin thì ghi `MISSING_CONTEXT`. Giá trị trong ngoặc vuông phải được thay.

## 1. Asset Specification (Nexus)

| Mục | Giá trị |
|---|---|
| Asset ID, tên, phiên bản | [CHAR-001 ARIS, walk sheet, v01] |
| Dùng ở đâu trong game | |
| Ảnh tham chiếu đã duyệt | [đường dẫn] |
| Ảnh ban đầu do ChatGPT dựng, đã được Product Owner duyệt | [đường dẫn, phiên bản; bắt buộc trước khi Antigravity bắt đầu] |
| Phải giữ nguyên | [mặt, tóc, trang phục, bên đeo phụ kiện, tỉ lệ] |
| Cỡ trên màn hình | [người: khoảng 27% chiều cao, theo G25] |
| Thư mục giao | [`assets/art/.../review/`] |
| Lời cho phép sản xuất của Product Owner | [nguyên văn, ngày] |

| Animation | Hàng | Hướng | Số khung | FPS | Lặp |
|---|---|---|---|---|---|
| [walk] | [0] | [down] | [6] | [10] | [có] |

- Ô: [rộng × cao] px. Chiều cao hình: [px]. Đường chân: [y]. Điểm gốc: [x].
- Thứ tự khung: [ví dụ chân phải chạm đất, trụ, đẩy, rồi chân trái].
- Độ trong suốt: [cạnh cứng | bán trong suốt].
- Tiêu chí riêng của asset này:

**Tiêu chí kỹ thuật chung** (đề xuất của Claude). Ảnh ban đầu chỉ áp dụng K9 (trừ manifest) và K10, cùng quy cách ở Style Guide mục 4.2.

| # | Tiêu chí |
|---|---|
| K1 | PNG RGBA 8 bit, sRGB, nền trong thật, alpha thường (không premultiplied). Không nền caro, không chữ, không watermark |
| K2 | Kích thước sheet = số cột × ô rộng và số hàng × ô cao. Mỗi cạnh tối đa 4096 px. Cạnh ô chia hết cho 4 |
| K3 | Hình cách mép ô ít nhất 4 px, không lấn sang ô bên cạnh |
| K4 | Mọi khung cùng tỉ lệ, đường chân và điểm gốc; chân trụ lệch tối đa 1 px so với đường chân |
| K5 | Đủ số khung, đúng thứ tự; khung cuối nối được về khung đầu |
| K6 | Không vẽ sẵn bóng trên đất hoặc ánh sáng theo giờ trong ngày; Godot làm phần này |
| K7 | Trái và phải là hai bộ riêng nếu trang phục hoặc phụ kiện không đối xứng; không lật ảnh |
| K8 | Không có quầng sáng hoặc viền trắng khi đặt trên nền tối và nền sáng |
| K9 | Tên file theo Asset Naming Convention; có manifest cùng tên; `metadata.json` và registry đã cập nhật |
| K10 | Nguồn hình rõ ràng, được dùng thương mại; file không chứa thông tin cá nhân |

**Manifest** (JSON, cùng tên với sheet):

```json
{
  "schema_version": 1,
  "asset_id": "CHAR-001",
  "version": 1,
  "sheet": "CHAR-001_ARIS_walk_sheet_v01.png",
  "cell": [400, 480],
  "figure_px": 390,
  "baseline_px": 428,
  "origin_x": 200,
  "animations": [
    {"name": "walk", "direction": "down", "row": 0, "start": 0, "frames": 6, "fps": 10, "loop": true}
  ]
}
```

Các số là ví dụ. Với animation đi lại, thêm `cycle_length`: quãng đường một vòng bước, tính theo chiều cao hình.

## 2. Bàn giao (ChatGPT với ảnh ban đầu, Antigravity với asset sản xuất)

- File và SHA-256:
- Commit:
- Công cụ và nguồn hình:
- Tự kiểm tra K1 đến K10 (chưa phải nghiệm thu):
- Từ vòng 2, danh sách ô đã đổi:

## 3. Asset Review Report (Claude)

- **Kết quả: PASS | REVISION_REQUIRED**
- Vòng, ngày, commit đã xem:
- Token của Claude: [số | not available]

| Nhóm | Đạt hoặc lỗi |
|---|---|
| Kỹ thuật K1 đến K10 | |
| Import thử vào Godot | |
| Hình ảnh theo Style Guide mục 7 và ảnh tham chiếu | |
| Animation chạy ở cỡ thật trong game | |

| Lỗi | Ô hoặc chi tiết | Tiêu chí | Cần sửa thành | Bắt buộc hay góp ý |
|---|---|---|---|---|

Phần còn lại giữ nguyên từng pixel. PASS không phải lời duyệt của Product Owner.

## 4. Quyết định của Product Owner

- APPROVED | REJECTED | cần sửa:
- Lời nguyên văn, ngày, phiên bản:

## 5. Tích hợp (Claude)

- File trong game, pull request, kết quả test runtime:
- Lời nghiệm thu trong game:
