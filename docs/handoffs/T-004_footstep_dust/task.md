# T-004: FX-001_FOOT_DUST — Footstep Dust

- Trạng thái: PROPOSED
- Người ghi hiện tại: Nexus
- Số vòng review: 0/2

## 1. Asset Specification (Nexus)

| Mục | Giá trị |
|---|---|
| Asset ID, tên, phiên bản | `FX-001_FOOT_DUST`, Footstep Dust, `v01` |
| Dùng ở đâu trong game | Hiệu ứng bụi xuất hiện mỗi lần bàn chân nhân vật chạm đất khi đi bộ. Không kích hoạt khi đứng yên. Sau khi kích hoạt, hiệu ứng ở lại vị trí chân chạm đất, không bám theo nhân vật. |
| Ảnh tham chiếu đã duyệt | Không có reference hiệu ứng riêng. Antigravity được phép tự thiết kế theo mô tả trong specification này; tuân thủ Visual Style Guide. |
| Phải giữ nguyên | 2–3 cụm bụi tròn màu kem; viền rõ; màu phẳng; cạnh cứng. Bụi phồng lên, sau đó nhỏ dần và tan biến. Không vẽ bóng trên đất. Dùng một hình ảnh/animation chung cho mọi hướng di chuyển. |
| Cỡ trên màn hình | Kích thước nguồn: mỗi frame 192 × 128 px. Kích thước hiển thị runtime sẽ do Claude đề xuất sau khi import và kiểm thử trong Godot. |
| Thư mục giao | `assets/art/effects/shared/FX-001_FOOT_DUST/review/` |
| Lời cho phép sản xuất của Product Owner | PO đã chốt nội dung đặc tả trong hội thoại ngày 2026-12-29. Trạng thái hiện tại vẫn là `PROPOSED`; chưa có lời cho phép chuyển sang `IN_PRODUCTION`. |

| Animation | Hàng | Hướng | Số khung | FPS | Lặp |
|---|---:|---|---:|---:|---|
| `footstep_dust` | 0 | Dùng chung mọi hướng di chuyển | 6 | 15 | Không |

- **Bố cục sheet:** 6 cột × 1 hàng.
- **Kích thước mỗi ô:** 192 × 128 px.
- **Kích thước toàn sheet:** 1152 × 128 px.
- **Thời lượng:** 0,4 giây (6 frame × 1/15 giây).
- **Chiều cao hình:** Không áp dụng; đây là hiệu ứng bụi, không phải hình nhân vật.
- **Đường chân:** y = 112 px, tương ứng điểm chân chạm đất.
- **Điểm gốc:** x = 96 px, y = 112 px; giữ chính xác giống nhau ở cả 6 frame.
- **Thứ tự khung:** diễn tiến một lần: bụi bắt đầu xuất hiện → phồng lên → đạt độ phồng lớn → nhỏ dần → tan biến. Không tạo chu kỳ lặp. Hình thái cụ thể từng frame do Antigravity thiết kế trong phạm vi mô tả đã chốt.
- **Độ trong suốt:** PNG RGBA 8 bit, nền trong suốt thực, alpha thường (không premultiplied), theo K1.

**Tiêu chí riêng của asset này**

1. Có đúng 2–3 cụm bụi tròn màu kem trong các frame thể hiện bụi; silhouette rõ, viền nét, màu phẳng và cạnh cứng.
2. Animation diễn tiến theo thứ tự xuất hiện, phồng lên, thu nhỏ và tan; frame cuối gần như tan hoàn toàn.
3. Animation chỉ phát một lần, không lặp.
4. Sử dụng cùng một animation cho cả bốn hướng di chuyển; không tạo bốn bộ hướng riêng.
5. Hiệu ứng được đặt tại vị trí bàn chân chạm đất khi kích hoạt và không di chuyển theo nhân vật sau thời điểm đó.
6. Không xuất hiện khi nhân vật đứng yên; logic xác định thời điểm tiếp đất theo chuyển động đi bộ sẽ do Claude tích hợp.
7. Không vẽ bàn chân, nhân vật hoặc bóng trên mặt đất trong asset.
8. Không tự thêm glow, ánh sáng theo giờ trong ngày, khói photorealistic hoặc hạt bụi ngoài mô tả.
9. Đảm bảo viền không tạo quầng trắng khi compositing trên nền sáng và nền tối.
10. Kích thước runtime được Claude đề xuất sau khi import và kiểm thử trong Godot; không tự coi kích thước nguồn 192 × 128 px là kích thước hiển thị cuối cùng.

**Tiêu chí kỹ thuật chung** (đề xuất của Claude trong template)

| # | Tiêu chí |
|---|---|
| K1 | PNG RGBA 8 bit, sRGB, nền trong thật, alpha thường (không premultiplied). Không nền caro, không chữ, không watermark |
| K2 | Kích thước sheet = số cột × ô rộng và số hàng × ô cao. Mỗi cạnh tối đa 4096 px. Cạnh ô chia hết cho 4 |
| K3 | Hình cách mép ô ít nhất 4 px, không lấn sang ô bên cạnh |
| K4 | Mọi khung cùng tỉ lệ, đường chân và điểm gốc; với asset này, giữ origin (96,112) nhất quán trên mọi frame |
| K5 | Đủ số khung và đúng thứ tự. Không yêu cầu frame cuối nối về frame đầu vì animation này không lặp (`loop=false`) |
| K6 | Không vẽ sẵn bóng trên đất hoặc ánh sáng theo giờ trong ngày; Godot làm phần này |
| K7 | Không áp dụng: hiệu ứng bụi không có trang phục hoặc phụ kiện trái/phải bất đối xứng |
| K8 | Không có quầng sáng hoặc viền trắng khi đặt trên nền tối và nền sáng |
| K9 | Tên file theo Asset Naming Convention; có manifest cùng tên. `metadata.json` và registry được cập nhật ở bước bàn giao theo quy trình, không phải trong specification này |
| K10 | Nguồn hình rõ ràng, được dùng thương mại; file không chứa thông tin cá nhân |

**Tên file dự kiến**

- Sprite sheet: `FX-001_FOOT_DUST_footstep_dust_sheet_v01.png`
- Manifest: `FX-001_FOOT_DUST_footstep_dust_sheet_v01.json`

**Manifest dự kiến** (cần đối chiếu schema khi Antigravity bàn giao; chưa phải file đã được tạo)

```json
{
  "schema_version": 1,
  "asset_id": "FX-001",
  "version": 1,
  "sheet": "FX-001_FOOT_DUST_footstep_dust_sheet_v01.png",
  "cell": [192, 128],
  "origin_x": 96,
  "baseline_px": 112,
  "animations": [
    {
      "name": "footstep_dust",
      "row": 0,
      "start": 0,
      "frames": 6,
      "fps": 15,
      "loop": false
    }
  ]
}
```

Không bổ sung `figure_px` hoặc `cycle_length`: template nêu đây là trường dùng cho sprite nhân vật/animation đi bộ, không áp dụng cho hiệu ứng bụi này.

## 2. Bàn giao (Antigravity)

Chưa bắt đầu. Chỉ điền phần này sau khi PO cho phép sản xuất và Antigravity bàn giao file.

## 3. Asset Review Report (Claude)

Chưa review. Claude chỉ điền sau khi nhận đủ task file, manifest và asset files.

## 4. Quyết định của Product Owner

Chưa có quyết định duyệt hoặc từ chối asset. `PROPOSED` chỉ xác nhận specification đã được viết, không phải `APPROVED`.

## 5. Tích hợp (Claude)

Chưa tích hợp. Chỉ thực hiện sau khi asset được PO phê duyệt.
