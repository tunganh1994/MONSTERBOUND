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

- **File và SHA-256:**
  - `assets/art/effects/shared/FX-001_FOOT_DUST/review/FX-001_FOOT_DUST_footstep_dust_sheet_v01.png` (`1152×128` px, PNG RGBA 8-bit, `24,846` B, SHA-256: `17326a4984333b0ebd333af405e1f1e3a43308c6c3cfdfab76f64fa0eda6042b`)
  - `assets/art/effects/shared/FX-001_FOOT_DUST/review/FX-001_FOOT_DUST_footstep_dust_sheet_v01.json` (manifest)
  - `assets/art/effects/shared/FX-001_FOOT_DUST/metadata.json` (`approval_status: "in_review"`)
  - Đã cập nhật `docs/art/ENVIRONMENT_ASSET_REGISTRY.md` (đăng ký `FX-001`).
- **Commit / nhánh:** nhánh `antigravity/t-004-fx-001-foot-dust-v01` (tạo từ `nexus/fx-001-foot-dust-spec` tại `0f7d169`), nộp qua Pull Request vào `claude/project-thread-g454ap`.
- **Công cụ và nguồn hình:** Vẽ nguyên bản hoàn toàn bằng Python 3.12 + Pillow 13.0.0 (supersampling 4× rồi hạ về 1× với cạnh cứng hard-edge alpha), màu bám bảng màu Style Guide (`#1A0E10` outline, `#F4E9D3` cream base, `#D4C3A8` warm cel shadow). Không dùng ảnh bên thứ ba, không AI watermark.
- **Tự kiểm tra K1 đến K10 *(chưa phải nghiệm thu — chờ Claude review)*:**
  - **K1:** Đạt — PNG RGBA 8-bit, sRGB, nền trong suốt thật, straight alpha nhị phân `{0, 255}`, RGB của pixel `alpha=0` bằng `(0,0,0)`. Không nền caro, không chữ, không watermark.
  - **K2:** Đạt — `1152×128` px = `6 × 192` rộng × `1 × 128` cao; cạnh ô chia hết cho 4; ≤ 4096 px.
  - **K3:** Đạt — Khoảng cách tối thiểu tới mép ô trong cả 6 frame: Frame 0 `(62/62/88/14)`, Frame 1 `(40/40/59/14)`, Frame 2 `(24/24/42/15)`, Frame 3 `(20/20/45/23)`, Frame 4 `(19/19/45/34)`, Frame 5 `(21/21/69/44)` px (tất cả ≥ 4 px, không lấn ô).
  - **K4:** Đạt — Mọi frame căn đối xứng tuyệt đối theo `origin_x = 96` (`center_x = 95.5`), đường chân `baseline_px = 112` (Frame 0–1 có nét viền dưới `y = 113`, lệch 1 px đúng ngưỡng).
  - **K5:** Đạt — Đủ 6 frame đúng diễn tiến một lần (`emerge → inflate → peak → separate → shrink → nearly dissipated`), `loop = false`.
  - **K6:** Đạt — Không vẽ bóng trên đất, không ánh sáng theo giờ trong ngày, không glow/painterly.
  - **K7:** Không áp dụng (hiệu ứng đối xứng dùng chung 4 hướng).
  - **K8:** Đạt — Đã kiểm tra trực quan trên nền tối (`#20242E`), nền sáng (`#F5F7FA`) và nền cỏ xanh (`#71B838`): không quầng sáng, không viền trắng.
  - **K9:** Đạt — Đúng quy ước tên, có manifest cùng tên, đã cập nhật `metadata.json` và `ENVIRONMENT_ASSET_REGISTRY.md`.
  - **K10:** Đạt — Nguồn vẽ nguyên bản 100%, dùng thương mại an toàn, không chứa thông tin cá nhân.
- **Từ vòng 2, danh sách ô đã đổi:** Không áp dụng (vòng bàn giao đầu tiên, `v01`).

## 3. Asset Review Report (Claude)

Chưa review. Claude chỉ điền sau khi nhận đủ task file, manifest và asset files.

## 4. Quyết định của Product Owner

Chưa có quyết định duyệt hoặc từ chối asset. `PROPOSED` chỉ xác nhận specification đã được viết, không phải `APPROVED`.

## 5. Tích hợp (Claude)

Chưa tích hợp. Chỉ thực hiện sau khi asset được PO phê duyệt.
