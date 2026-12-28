# T-002 — PART A, PART C (Art Scope) & PART D: Art Production Cost & Reusability Analysis

- **Author:** Antigravity (Art Production)
- **Date:** 2026-12-28
- **Scope:** Art Production only (per `C14`, `C15`, `C16`, `G21`, `G22`). Technical Godot/shader/retargeting evaluation belongs to Claude Code ([`claude_report.md`](claude_report.md), [`skeleton_contract.md`](skeleton_contract.md), [`technical_findings.md`](technical_findings.md)).
- **Restrictions honored:** No 3D models created, no animations created, no tools purchased, no cost incurred, no existing assets/skeleton/gameplay modified.

---

## PART A — Antigravity: Art Production Cost

### 1. Công cụ hiện có để tạo model, topology, UV, texture *(Đã đo)*
- **Môi trường VM Antigravity hiện tại (`command -v`, `python3 -c` — đã kiểm chứng trong T-001):**
  - **Có sẵn:** `generate_image` (2D đa ảnh tham chiếu), `Python 3.12.16`, `Node v22.23.5`, `Pillow 13.0.0`.
  - **Không có:** `blender`, `godot`, `assimp`, `gltf-transform`, `meshlab`, `fbx2gltf`, `bpy`, `trimesh`, `pygltflib`, `numpy`, `open3d`, `pymeshlab`.
- **Kết luận năng lực thực tế:** Antigravity làm trực tiếp được 2D concept, turnaround (4 góc), expression sheet, outfit sheet, texture màu phẳng, hậu kỳ ảnh và quản lý `metadata.json`/Registry/PR; **không làm trực tiếp được** mesh 3D, retopology, UV 3D, weight painting hay xuất `.glb` đạt `Visual Style Guide` mục 4.3.
- **Công cụ ngoài dự kiến cho nhánh Hybrid (chưa mua/chưa cài, xem giá ngày 2026-12-28):**
  - **Blender:** `0 USD` (GPL, miễn phí thương mại).
  - **Meshy Pro (tùy chọn base mesh 3D):** `20 USD/tháng` trả từng tháng (`1.000 credits/tháng`, `20 credits`/lượt Image-to-3D, có quyền thương mại riêng — [meshy.ai/pricing](https://www.meshy.ai/pricing), [docs.meshy.ai](https://docs.meshy.ai/en/webapp/pricing)).
  - **Tripo Pro (tùy chọn base mesh 3D):** `20 USD/tháng` nhưng trả theo năm `240 USD` (`3.000 credits/tháng`; bản Free cấm thương mại — [tripo3d.ai/pricing](https://www.tripo3d.ai/pricing), [3daistudio comparison](https://www.3daistudio.com/3d-generator-ai-comparison-alternatives-guide/ai-3d-generator-pricing-compared)).

### 2. Khả năng rigging và animation *(Đã đo)*
- **Antigravity:** **Không làm được trực tiếp** trong môi trường hiện tại (thiếu hoàn toàn công cụ DCC 3D).
- **Artist 3D (trong Blender):** Làm hoàn chỉnh được weight painting tối đa 4 xương/đỉnh, giữ đúng 27 tên xương & quan hệ cha–con của [`skeleton_contract.md`](skeleton_contract.md) (`HUM27` v1), kiểm tra biến dạng vai/khuỷu/hông/gối/khăn/túi và xuất `.blend` + `.glb`.

### 3. Khả năng sử dụng lại Skeleton 27 xương (`HUM27` v1)
- **17 xương thân & tứ chi** (`root`, `hips`, `spine`, `chest`, `head`, `thigh/shin/foot/toe` L/R, `arm/fore` L/R): tái sử dụng trực tiếp cho mọi nhân vật humanoid 4–5 đầu (`STYLE-03`), chỉ điều chỉnh vị trí khớp theo chiều cao nhân vật và tuân thủ quy tắc trục rotation = 0, scale = 1 trong [`skeleton_contract.md`](skeleton_contract.md).
- **10 xương phụ kiện** (`bag`, `hair`, `coat_f`, `coat_b`, `sa1..sa3`, `sb1..sb3`): giữ đủ trong file GLB với weight = 0 khi nhân vật mới không dùng phụ kiện tương ứng, hoặc tái ánh xạ sang phụ kiện cùng vùng (ví dụ vạt áo dài dùng `coat_f`/`coat_b`, đuôi tóc dài dùng `hair`).
- **Hạn chế thẩm mỹ cần lưu ý từ bộ 27 xương:** không có xương vai/cổ/bàn tay/ngón tay/mặt → cần topology vai sạch, khăn/cổ áo che khéo khớp cổ, bàn tay 5 ngón giữ dáng mở tự nhiên cố định, và biểu cảm khuôn mặt thực hiện bằng đổi texture UV phẳng (`Style Guide` mục 4.3).

### 4. Khả năng tạo Template cho nhân vật humanoid tiếp theo *(Ước tính cao)*
- Hoàn toàn khả thi ngay từ nhân vật #1 (`CHAR-001 – Aris`) vì toàn bộ dàn nhân vật đều chia sẻ phong cách *Cute Stylized Anime Fantasy + Cel Shading* (`STYLE-01`..`STYLE-06`).
- Tách từ Aris thành bộ **Humanoid Master Kit** gồm:
  1. `CHAR_HUMANOID_BASE_v01.blend`: base body sạch (đầu, mặt, tai, thân, tay 5 ngón dáng cố định, chân) đã gắn đúng `HUM27` v1 + weight cơ bản chuẩn + normal vùng mặt mượt.
  2. `FACE_EXPRESSION_UV_TEMPLATE.png`: khung UV mặt phẳng thống nhất để mọi nhân vật vẽ đè bộ 6 biểu cảm.
  3. `CHARACTER_3D_HANDOFF_SPEC.md`: mẫu bàn giao chuẩn kèm đường dẫn 6 ảnh `approved/`, bảng HEX sRGB, ràng buộc [`skeleton_contract.md`](skeleton_contract.md) (12k/8k tam giác, tối đa 3 mesh / 2 material, texture không vẽ sẵn bóng, giao bản xám đã rig trước khi làm texture).

### 5. Những phần PHẢI làm lại cho mỗi nhân vật mới
1. **Bộ 2D định danh (Antigravity):** 6 sheet 2D (`front` duyệt trước → `three_quarter`, `side`, `back`, `expressions`, `outfit`), bảng màu sRGB, `metadata.json`, `CHARACTER_ASSET_REGISTRY.md` *(tuyệt đối không sao chép mặt, tóc, trang phục Aris — `STYLE-02`)*.
2. **Khối hình học riêng (Artist 3D):** Tóc, trang phục, giày, phụ kiện đặc trưng và tinh chỉnh nhẹ tỷ lệ đầu–thân theo độ tuổi/vai trò.
3. **UV & Texture màu gốc riêng:** Tô màu phẳng + nét trong (không vẽ sẵn bóng đổ/ánh sáng theo `skeleton_contract.md` mục 6.8) và bộ texture biểu cảm riêng.
4. **Weight Painting cục bộ & QA:** Gán và dọn weight cho vùng tóc/áo/phụ kiện mới, nộp bản xám đã rig kiểm tra trước khi làm texture.

### 6. Những phần CÓ THỂ tái sử dụng
1. **Base Humanoid Topology** (đầu, tai, thân, tứ chi, bàn tay 5 ngón) — tiết kiệm ~40–50% công dựng mesh.
2. **Armature `HUM27` (27 xương) & weight cơ bản vùng thân/tứ chi** (Transfer Weights từ Base Mesh).
3. **Bố cục UV khuôn mặt phẳng & vật liệu cel-shaded lì.**
4. **Animation `idle` (3,0s) & `walk` (0,60s)** sau khi Claude Code tách lớp dáng tay tránh túi của Aris và áp bù `motion_scale` theo [`claude_report.md`](claude_report.md).
5. **Quy trình 2D Prompt Template + script Python kiểm tra căn thẳng 4 góc & silhouette `STYLE-12`.**

### 7. Phân tách 5 loại chi phí riêng biệt *(Không quy đổi sang token)*

| Loại chi phí | Chi tiết phát sinh (Art Production) | Phân loại số liệu |
|---|---|---|
| **1. Chi phí token AI** | Gọi Antigravity lập spec, đối chiếu 2D–3D, cập nhật metadata/registry/PR | **Đã đo cơ chế:** dùng gói thuê bao sẵn có, `0 USD` phí API ngoài (`C7`). Số token chính xác trong gói thuê bao: *chưa đo được*. |
| **2. Chi phí credit tạo hình** | **2D (Antigravity `generate_image`):** đã đo thực tế Aris = **8 lượt tạo ảnh** cho 6 sheet `approved/` (`0 USD` thêm).<br>**3D AI (tùy chọn):** Meshy Pro `20 credits`/lượt Image-to-3D (`1.000 credits/tháng`); Tripo Pro `3.000 credits/tháng`. | **2D:** Đã đo (`8 lượt` cho Aris).<br>**3D AI:** Giá niêm yết (`2026-12-28`); số lượt cần thiết cho 1 model đạt khối: *chưa thể xác định*. |
| **3. Chi phí phần mềm** | Blender `0 USD`; Meshy Pro `20 USD/tháng` (trả tháng); Tripo Pro `20 USD/tháng` trả năm (`240 USD`). | **Giá niêm yết** (xem `2026-12-28`). |
| **4. Chi phí artist** | Freelancer 3D VN trên [Upwork](https://www.upwork.com/hire/3d-freelancers/vn/) `15–25 USD/giờ`, senior `30–45 USD/giờ` ([UpworkMRR](https://www.upworkmrr.com/skills/3D%20Animation/vietnam), xem `2026-12-28`). Quốc tế trọn gói nhân vật + rig: `1.900–7.500 USD` (nguồn từ T-001 `claude_report.md`). | **Ước tính** theo đơn giá công khai. *Chưa có báo giá thực tế từ artist cụ thể.* |
| **5. Thời gian lao động** | Antigravity 2D + QA + PR: ~0,5–1h/nhân vật *(đã đo ~20 phút thao tác cho 6 ảnh Aris, chưa tính thời gian PO xem)*. Artist 3D & PO review: xem mục 8–9. | **Antigravity 2D:** Đã đo.<br>**Artist & PO:** Ước tính. |

### 8 & 9. Ước tính thời gian thực hiện *(Ước tính)*
- **Nhân vật #1 — Aris (gồm xây Base Humanoid Template):**
  - Antigravity 2D: **Đã xong** (`G20`, ~20 phút thao tác).
  - Artist 3D: **~5–8 ngày làm việc (~35–50 giờ)** nếu dựng sạch từ 6 ảnh + tách Base Kit; hoặc **~3–5 ngày (~16–28 giờ)** nếu dùng base AI sạch được một phần.
- **Nhân vật #2 (tái sử dụng Base Kit từ Aris):**
  - Antigravity 2D: ~0,5–1 giờ.
  - Artist 3D: **~3–4,5 ngày (~22–32 giờ)** *(giảm ~30–35%)*.
- **Nhân vật #5 (pipeline & thư viện trang phục/weight ổn định):**
  - Antigravity 2D: ~0,5 giờ.
  - Artist 3D: **~2–3 ngày (~16–24 giờ)** *(giảm ~45–55%)*.

---

## PART C — Cost Comparison (Phạm vi Art Production)

> Chỉ tính chi phí **Art Production** (chưa gộp công sức tích hợp Godot/shader của Claude Code ở PART B). Không quy đổi các loại chi phí sang token.

- **Kịch bản 1 — Tiết kiệm chi phí:** Antigravity 2D (`0 USD` thêm) + Meshy Pro (`20 USD/tháng`) tạo base mesh + Artist 3D VN (`~15–20 USD/giờ`) retopo gọn, chỉnh mặt/tay, UV & gắn `HUM27`.
- **Kịch bản 2 — Cân bằng chất lượng & chi phí *(Khuyến nghị, khớp G22)*:** Antigravity 2D + Artist 3D VN tầm trung (`~20–25 USD/giờ`) dựng sạch Aris & tạo `CHAR_HUMANOID_BASE_v01.blend` ngay từ nhân vật #1; các nhân vật sau tái sử dụng Base Kit (không mua gói năm AI-3D).
- **Kịch bản 3 — Ưu tiên chất lượng cao:** Antigravity 2D + Senior Stylized Character Artist (`~30–45 USD/giờ` tại VN, hoặc trọn gói quốc tế) dựng thủ công toàn bộ đạt chuẩn phát hành thương mại.

| Nhân vật | Kịch bản 1: Tiết kiệm | Kịch bản 2: Cân bằng *(Khuyến nghị)* | Kịch bản 3: Chất lượng cao |
|---|---|---|---|
| **#1 — Aris** *(kèm Base Kit)* | Artist: ~250–500 USD (16–28h)<br>Phần mềm/Credit: 20 USD (Meshy Pro 1 tháng) + Blender 0 USD<br>AI 2D/Token: 8 lượt *(đã đo)*, 0 USD thêm | Artist: ~700–1.200 USD (35–50h)<br>Phần mềm/Credit: 0 USD (Blender)<br>AI 2D/Token: 8 lượt *(đã đo)*, 0 USD thêm | Artist: ~1.600–3.000 USD (45–70h VN; quốc tế 2.000–7.500 USD)<br>Phần mềm/Credit: 0 USD (Blender)<br>AI 2D/Token: 8 lượt *(đã đo)*, 0 USD thêm |
| **#2 — Nhân vật thứ 2** | Artist: ~200–380 USD (14–22h)<br>Phần mềm/Credit: 0–20 USD<br>AI 2D/Token: ~6–10 lượt, 0 USD thêm | Artist: ~450–750 USD (22–32h)<br>Phần mềm/Credit: 0 USD<br>AI 2D/Token: ~6–10 lượt, 0 USD thêm | Artist: ~1.100–2.000 USD (32–48h)<br>Phần mềm/Credit: 0 USD<br>AI 2D/Token: ~6–10 lượt, 0 USD thêm |
| **#5 — Nhân vật thứ 5** | Artist: ~160–300 USD (10–18h)<br>Phần mềm/Credit: 0–20 USD<br>AI 2D/Token: ~6–8 lượt, 0 USD thêm | Artist: ~320–550 USD (16–24h)<br>Phần mềm/Credit: 0 USD<br>AI 2D/Token: ~6–8 lượt, 0 USD thêm | Artist: ~850–1.500 USD (24–36h)<br>Phần mềm/Credit: 0 USD<br>AI 2D/Token: ~6–8 lượt, 0 USD thêm |
| **#10 — Nhân vật thứ 10** | Artist: ~140–260 USD (9–15h)<br>Phần mềm/Credit: 0–20 USD<br>AI 2D/Token: ~6–8 lượt, 0 USD thêm | Artist: ~260–450 USD (13–20h)<br>Phần mềm/Credit: 0 USD<br>AI 2D/Token: ~6–8 lượt, 0 USD thêm | Artist: ~750–1.300 USD (20–30h)<br>Phần mềm/Credit: 0 USD<br>AI 2D/Token: ~6–8 lượt, 0 USD thêm |

### Phân biệt độ tin cậy số liệu
- **Số liệu đã đo:** VM Antigravity có 0 công cụ 3D; `Python 3.12.16`, `Node v22.23.5`, `Pillow 13.0.0`; 6 sheet 2D Aris `approved/` tốn đúng **8 lượt `generate_image`** (~20 phút thao tác, 0 USD phí API ngoài gói); cấu trúc 27 xương `HUM27` và giá niêm yết công cụ/sàn Upwork VN xem ngày `2026-12-28`.
- **Ước tính:** Giờ công Artist 3D cho từng nhân vật, mức tiết kiệm 35–55% từ nhân vật #2 đến #10 nhờ Base Kit, và số lượt tạo 2D (~6–10 lượt) cho nhân vật mới.
- **Giả định:** Nhân vật #2..#10 nằm trong tỷ lệ 4–5 đầu (`STYLE-03`), không mặc váy dài/áo choàng phức tạp phá khung `HUM27`, hợp đồng artist bao gồm chuyển giao bản quyền & file `.blend`, và PO giữ nguyên gói thuê bao AI hiện có.
- **Chưa thể xác định:** Báo giá khoán thực tế của artist 3D VN chuyên anime cel-shading/Godot GLB; hiệu quả tiết kiệm thật của base mesh AI-3D trên nhân vật 4 đầu nhiều phụ kiện; giới hạn tam giác/texture thực tế sau khi đo điện thoại (`G16`); mức tiêu thụ quota gói Antigravity khi làm liên tiếp >10 nhân vật.

---

## PART D — Recommendation (Art Production & Pipeline Reusability)

1. **Pipeline nên chọn:** **Kịch bản 2 — Cân bằng (Hybrid, khớp G22)** — Antigravity 2D + Artist 3D dựng sạch trong Blender theo [`skeleton_contract.md`](skeleton_contract.md) + Claude Code tích hợp Godot/shader (`C16`). Chỉ dùng AI-3D (`Meshy Pro` 20 USD theo tháng) làm công cụ phụ trợ cho props/môi trường hoặc sinh vật nếu cần, không làm khuôn mẫu gốc cho nhân vật người.
2. **Thành phần cần chuẩn hóa ngay trên Aris (#1):** Khớp ngân sách lưới của PART B (`12.000` tam giác cho Aris, tối đa `15.000`; NPC `8.000`, tối đa `10.000`; texture `1024×1024`), tối đa 3 mesh / 2 material, texture phẳng không vẽ sẵn bóng, lưới kín & normal mượt cho outline, bàn giao bản xám đã gắn xương trước khi làm texture.
3. **Template cần xây dựng:** `CHAR_HUMANOID_BASE_v01.blend` (Artist tạo cùng Aris), `FACE_EXPRESSION_UV_TEMPLATE.png`, và `CHARACTER_3D_HANDOFF_SPEC.md`.
4. **Thời điểm đầu tư Artist / công cụ trả phí:** Không mua gói năm 240 USD. Chỉ thuê làm **duy nhất Aris (#1) + Base Template** sau khi PO chốt `skeleton_contract.md` và nhận 2–3 báo giá thực tế từ artist VN; đo hiệu năng trên điện thoại thật (`G16`) và nghiệm thu 7 tình huống (`TDD 7.1`) rồi mới sản xuất nhân vật #2..#10 (`R2`).
5. **Cách giảm chi phí AI khi số lượng nhân vật tăng:** Khóa Front View trước khi sinh 5 sheet còn lại (`Style Guide 4.2`); dùng lại chuẩn khung `832×1248`/`1248×832` nền `#E7EAEF`; phân tầng NPC phụ (chỉ cần 2D Front + Back hoặc chỉnh trực tiếp trên `CHAR_HUMANOID_BASE_v01.blend`); dùng Python cục bộ (0 chi phí AI) kiểm tra căn thẳng turnaround, silhouette `STYLE-12`, SHA-256 và `metadata.json`.
