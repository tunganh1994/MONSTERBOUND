# T-004: FX-001_FOOT_DUST — Footstep Dust

- Trạng thái: READY_FOR_REVIEW
- Người ghi hiện tại: Antigravity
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

### Phiên bản `v02` (Thiết kế lại — đang trình duyệt `READY_FOR_REVIEW`)
- **Lý do tạo `v02`:** `v01` bị PO từ chối về mặt thị giác (trông giống đá/bóng kem, viền đen dày, đối xứng). `v01` vẫn được giữ nguyên trong `review/` để đối chiếu cho đến khi PO quyết định.
- **File bàn giao và SHA-256 (`review/`):**
  - Sprite sheet: `FX-001_FOOT_DUST_footstep_dust_sheet_v02.png` (`1152×128` px, PNG RGBA 8-bit straight alpha, `28,584` B, SHA-256: `125f2133fe79dc2e9dc86610f7e9cd562dcaa3aeed1e3be0617334460e3a270e`)
  - Manifest: `FX-001_FOOT_DUST_footstep_dust_sheet_v02.json` (`15 FPS`, `loop: false`, `origin_x: 96`, `baseline_px: 112`)
  - 6 PNG frame rời (`192×128` px RGBA):
    - `FX-001_FOOT_DUST_footstep_dust_frame_01_v02.png` (`2,298` B, SHA-256: `38fef259fa6a7056b01719ba2341fcfe03dda45d4e5f4c20b532368b4b657a23`)
    - `FX-001_FOOT_DUST_footstep_dust_frame_02_v02.png` (`5,793` B, SHA-256: `60ee19c3d4915d53f9e6e7cbeb40d2065c9ccc8df0e14f68ff1695d284942178`)
    - `FX-001_FOOT_DUST_footstep_dust_frame_03_v02.png` (`9,169` B, SHA-256: `bcea49af63db162cf76cc7c300ef7bcabcdcdb6fd89da4857f6eae016ecc0096`)
    - `FX-001_FOOT_DUST_footstep_dust_frame_04_v02.png` (`7,521` B, SHA-256: `9d3414be5c24f7aa4f332e879908bfbb75709c2d8e4fed06bc2205d8d21c6d5b`)
    - `FX-001_FOOT_DUST_footstep_dust_frame_05_v02.png` (`3,900` B, SHA-256: `ccfd609ec2cc9a847ab644f931d9e5116b17eb79d944e0d81d69c3aaf959d38b`)
    - `FX-001_FOOT_DUST_footstep_dust_frame_06_v02.png` (`175` B, rỗng trong suốt hoàn toàn — tan hết không còn dư lượng, SHA-256: `ecb776a99ba0f7c8c013d795f6942f6f903aaa2d25e0fb11d3a9ccb0e543988d`)
- **Công cụ & bảng màu `v02`:** Python 3.12 + Pillow 13.0.0 (supersampling 4×, bụi phẳng hữu cơ bất đối xứng, dải bụi mờ mềm & hạt bay tự nhiên). Màu đất/beige ấm cel-shaded nhẹ: `#F8EFDC`, `#E2CDAB`, `#B69670`, viền đất mỏng nhẹ `#8C6E4E` (không viền đen dày, không glow, không bóng đất).
- **Tự kiểm tra `v02` *(chưa phải nghiệm thu — chờ Claude review & PO duyệt)*:**
  - `K1` Đạt: PNG RGBA 8-bit, sRGB, straight alpha mềm `0..255` sạch, không nền màu, không crosshair/chữ/watermark.
  - `K2` Đạt: `1152×128` px (`6×1` ô `192×128` px).
  - `K3–K4` Đạt: Cả 5 frame có nội dung đều cách mép ô ≥ `7 px`, căn quanh gốc `(96, 112)`; Frame 6 trong suốt hoàn toàn.
  - `K5–K6, K8–K10` Đạt: Kiểm tra trực quan đạt trên nền tối, nền cỏ xanh sáng (`#71B838`), nền sáng và ở kích thước gameplay thực tế cạnh Aris (`ARIS-2D-001/scene.png`).
- **Bản đối chiếu `v01` (đã giữ nguyên, không xóa):** `FX-001_FOOT_DUST_footstep_dust_sheet_v01.png` (`24,846` B, SHA-256: `17326a4984333b0ebd333af405e1f1e3a43308c6c3cfdfab76f64fa0eda6042b`) + manifest `v01`.

## 3. Asset Review Report (Claude)

Chưa review. Claude chỉ điền sau khi nhận đủ task file, manifest và asset files.

## 4. Quyết định của Product Owner

Chưa có quyết định duyệt hoặc từ chối asset. `PROPOSED` chỉ xác nhận specification đã được viết, không phải `APPROVED`.

## 5. Tích hợp (Claude)

Chưa tích hợp. Chỉ thực hiện sau khi asset được PO phê duyệt.
