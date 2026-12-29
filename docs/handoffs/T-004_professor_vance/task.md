# T-004: CHAR-002 PROFESSOR_VANCE — Character Concept & 2D Reference Package

- **Trạng thái:** REVISION_REQUIRED
- **Người ghi hiện tại:** Nexus (Asset Specification)
- **Số vòng review:** 2/2
- **Asset:** CHAR-002 — PROFESSOR_VANCE
- **Version:** v01
- **Ngày lập:** 2026-12-29

## 1. Mục tiêu và phạm vi

Thiết kế nhân vật Professor Vance thành một nhân vật nguyên bản của MONSTERBOUND, thống nhất với Visual Style Guide và các định hướng đã được Product Owner duyệt.

Đây là nhân vật 2D sprite-first theo G23. Không tạo model 3D, rig hoặc animation trong task này.

> **Cập nhật 2026-12-29:** ChatGPT tạo ảnh chính diện, theo lời Product Owner ở mục 10. Ở những chỗ bên dưới nói về ảnh concept hoặc ảnh chính diện, "Antigravity" được hiểu là ChatGPT. Phần sản xuất sau khi ảnh chính diện được duyệt vẫn thuộc Antigravity (cách đọc của Claude).

**Quy trình sản xuất có cổng duyệt:**
1. ChatGPT tạo **một front-view concept toàn thân** trước.
2. Gửi front view vào review để Product Owner duyệt nhận diện, tỷ lệ, outfit, màu sắc và phụ kiện.
3. Chỉ sau khi front view được Product Owner duyệt mới tiếp tục ba góc còn lại và hai sheets.
4. Bàn giao đủ sáu deliverables theo Visual Style Guide 4.1; không tự chuyển bất kỳ file nào vào `approved/`.

## 2. Asset Specification (Nexus)

| Mục | Giá trị |
|---|---|
| Asset ID, tên, phiên bản | CHAR-002 — PROFESSOR_VANCE — v01 |
| Loại asset | Character concept / 2D character reference package |
| Vai trò trong game | Professor: nhà nghiên cứu về Eidolon và mối quan hệ giữa con người với Eidolon (STORY_DESIGN_GUIDE.md, mục 3.2) |
| Định hướng tính cách | Giáo sư trung niên, năng động, nhiệt huyết và say mê nghiên cứu; đồng thời có phong thái của một nhà thám hiểm |
| Bí mật cốt truyện | Có mối liên hệ với các nguồn năng lượng cổ đại/nguyên thủy. Bản chất bí mật và thời điểm tiết lộ: MISSING_CONTEXT; không tự viết lore hoặc biểu tượng phe phái |
| Region | MISSING_CONTEXT — registry hiện để trống; không tự gán region_01 hoặc shared |
| Ảnh tham chiếu phong cách | `docs/art/references/MASTER_CHARACTER_REFERENCE.png` — chỉ dùng phong cách, tỷ lệ, linework, cel shading; không sao chép nhận diện Aris |
| Ảnh tham chiếu bố cục | `docs/art/references/CHARACTER_IN_SCENE_REFERENCE.png` — chỉ dùng kích thước nhân vật trong gameplay và camera, không dùng để thiết kế ngoại hình |
| Ảnh tham chiếu outfit của Product Owner | Hình fantasy scholar/explorer do Product Owner gửi trong cuộc trò chuyện ngày 2026-12-29. Dùng làm cảm hứng tổng thể về academic/explorer silhouette, cape, màu xanh-trắng-vàng; không sao chép nhân vật, khuôn mặt, họa tiết, phụ kiện hoặc thiết kế đặc trưng. Hình chưa được lưu trong repository |
| Phải giữ nguyên | Tỷ lệ chubby khoảng 2.5 heads; tóc bạc/trắng dài; outfit academic explorer xanh navy – trắng ngà – vàng kim; vẻ trung niên, thân thiện, thông thái và nhiệt huyết; thiết bị nghiên cứu năng lượng cổ đại là phụ kiện nhận diện |
| Cỡ trên màn hình | Mục tiêu khoảng 27% chiều cao màn hình (26–28%), theo STYLE-07/G25 |
| Thư mục giao concept tạm | `docs/handoffs/T-004_professor_vance/concept/` — chỉ là bản concept xem xét tạm thời vì Region chưa xác định; không phải thư mục asset chính thức |
| Thư mục asset chính thức | MISSING_CONTEXT — chỉ tạo sau khi Region được xác định; theo `assets/art/characters/<region>/CHAR-002_PROFESSOR_VANCE/` |
| Lời cho phép sản xuất của Product Owner | 2026-12-29: “ok duyệt làm tiếp đi đừng hỏi thêm gì nữa, hoàn thiện hẳn đi rồi còn giao cho gravity nó làm nốt”. Phạm vi duyệt trước đó: outfit direction theo ảnh tham chiếu và hướng tóc bạc dài. |

### 2.1. Ngoại hình và silhouette

- Tỷ lệ tổng thể khoảng **2.5 heads**, tính cả tóc; working range cho NPC là 2.3–2.8 heads (STYLE-03).
- Thân hình chubby/cute: đầu lớn, má tròn, thân ngắn gọn, tay chân ngắn và dày, bàn tay bo tròn, boots có khối rõ.
- Trông là một người đàn ông trung niên có kinh nghiệm, nhưng vẫn năng động và gần gũi; không già nua, không nghiêm nghị quá mức.
- Silhouette phải nhận ra được ở kích thước gameplay. Cape/coat có thể tạo đường bao riêng nhưng không được che mất hình dáng thân người.

### 2.2. Khuôn mặt và tóc

- Gương mặt phải là identity mới, khác rõ Aris và không lấy mặt từ ảnh outfit tham khảo.
- Giữ ngôn ngữ tạo hình chung của master: mắt anime lớn, má tròn, mũi nhỏ, miệng đơn giản, biểu cảm thân thiện; điều chỉnh nét mặt để thể hiện tuổi trung niên.
- **Tóc đã chốt:** bạc/trắng, dài qua vai, có khối tóc lớn rõ ràng và silhouette dễ nhận biết; tạo kiểu tự nhiên nhưng chỉn chu.
- Màu mắt, màu da, râu/ria và chi tiết nhận diện khuôn mặt: MISSING_CONTEXT. Antigravity được đề xuất phương án trong concept; chưa coi là quyết định đã duyệt cho tới khi Product Owner duyệt front view.

### 2.3. Trang phục — hướng đã được Product Owner duyệt

**Fantasy Academic Explorer / Distinguished Scholar**

- Áo trong trắng hoặc trắng ngà, cổ cao/sơ mi và lớp waistcoat hoặc lớp áo học giả có cấu trúc.
- Áo khoác/choàng dài xanh navy, form được cắt may có chủ đích, tạo dáng học giả quý phái và nhà thám hiểm; viền vàng kim và một số họa tiết học viện nguyên bản.
- Có thể dùng một lớp cape hoặc mantle xanh tạo chuyển động và silhouette; phải gọn, đọc được khi nhân vật chỉ cao khoảng 27% màn hình.
- Chi tiết vai: huy hiệu hoặc ornament học viện có thiết kế riêng. Có thể dùng motif lông vũ như một gợi ý về hình khối nhưng không sao chép chính xác ornament trong ảnh tham khảo.
- Quần sáng màu và boots cao cổ thanh lịch, thiết kế phù hợp hình thể chubby; không phải giày lao động.
- Một vài chi tiết belt/pouch/tài liệu nghiên cứu có chọn lọc. Không chất quá nhiều túi và dây đeo khiến nhân vật trông như NPC mang đồ nghề.
- **Tuyệt đối tránh:** áo vải thô, quần áo vá víu, khăn quàng tùy tiện, túi vải lớn, mũ rơm, giày lao động hoặc bất kỳ silhouette nào khiến nhân vật giống nông dân.

### 2.4. Phụ kiện nhận diện

- Phải có **một thiết bị nghiên cứu năng lượng cổ đại** làm signature accessory.
- Thiết bị nên nhỏ gọn, có hình khối rõ và đọc được ở gameplay distance; có thể tích hợp vào belt/handheld instrument.
- Antigravity đề xuất hình dáng nguyên bản (ví dụ: dụng cụ đo/quan sát với lõi tinh thể hoặc mặt số cơ khí). Đây là gợi ý thiết kế, không phải lore hoặc công nghệ đã chốt.
- Không dùng quả cầu đỏ-trắng, Poké Ball-like shape, biểu tượng franchise, rune/faction chưa được duyệt, hoặc glow halo quanh nhân vật.
- Hình thức cuối, cách đeo/cầm và màu lõi: đề xuất trong front concept để Product Owner duyệt.

### 2.5. Bảng màu định hướng

Định hướng màu đã duyệt: **navy blue – ivory/white – gold**. Có thể thêm silver hair và một accent xanh lam/cyan dịu trên thiết bị nghiên cứu.

- 3–5 mảng màu lớn, một accent chính; cân bằng, không quá bão hòa, không nhợt (STYLE-06).
- Bảng màu cụ thể và HEX: Antigravity đề xuất trong concept; ghi rõ base/shadow/highlight, sau đó Product Owner duyệt.
- Không dùng bảng màu nhận diện của Aris (teal jacket + orange scarf + navy trousers + brown satchel).

### 2.6. Những điều không được sao chép

- Không sao chép Aris: không tóc navy/cyan streak, khăn cam, áo khoác teal, knee patch, satchel nâu hoặc boot cuffs cam.
- Không sao chép nguyên nhân vật trong ảnh outfit tham khảo. Chỉ lấy cảm hứng tổng thể từ phong cách học giả/nhà thám hiểm, cấu trúc áo choàng và bảng màu.
- Không sao chép bất kỳ nhân vật, logo, trang phục, biểu tượng hoặc thiết kế có bản quyền nào khác (STYLE-11).

## 3. Yêu cầu hình ảnh và deliverables

### 3.1. Deliverable đầu tiên — Front View Concept

Tên file đề xuất: `CHAR-002_PROFESSOR_VANCE_front_v01.png`

- Một nhân vật toàn thân, chính diện, neutral standing pose.
- Đầu, thân và mắt cùng hướng thẳng về trước; hai tay hơi tách thân; hai chân hơi tách.
- Thấy trọn tóc, cape/coat, hai tay, thiết bị nghiên cứu và boots; không crop.
- Nền phẳng xám sáng, không chữ, không watermark, không ground shadow.
- Figure cao mục tiêu ít nhất 2000 px nếu công cụ cho phép.
- Nét viền ngoài đậm, đều, near-black; interior lines ít và mảnh hơn.
- Cel shading rõ: base colour + một mảng shadow chính + highlight có kiểm soát; không painterly/airbrush, không glossy, không glow quanh nhân vật.
- Bản concept phải thể hiện rõ tỷ lệ 2.5 heads; không dùng tỷ lệ người cao gầy của ảnh outfit tham khảo.

**Không tạo ba góc còn lại hoặc sheets trước khi Product Owner duyệt front view.**

### 3.2. Sau khi front view được Product Owner duyệt

Hoàn thiện đúng sáu deliverables trong Visual Style Guide 4.1:

1. Full-body front view.
2. Three-quarter view.
3. Exact side view.
4. Exact back view.
5. Expression sheet.
6. Outfit and accessory sheet.

Bốn view phải cùng scale/height, chân thẳng hàng, không crop, cùng outfit, màu và accessory side. Expression sheet và outfit/accessory sheet phải giữ đúng identity đã duyệt. Mọi thay đổi sau duyệt phải được ghi thành revision, không tự redesign.

### 3.3. Kỹ thuật và naming

- PNG, nền phẳng đúng yêu cầu của concept; file nguồn có thể chỉnh sửa phải được giữ lại nếu công cụ hỗ trợ.
- Tên file theo `ASSET_NAMING_CONVENTION.md`, version tăng khi sửa; không dùng `final`, `new` hoặc ngày trong tên file.
- Khi chuyển sang asset folder chính thức, tạo `metadata.json` theo schema_version 1 và cập nhật Character Asset Registry. Không làm các thay đổi này trước khi Region được xác định.
- Không tạo sprite animation, 3D model, rig hoặc game-ready runtime asset trong T-004.

## 4. Tiêu chí nghiệm thu

- [ ] Đúng CHAR-002 PROFESSOR_VANCE, không nhầm với demo professor hoặc nhân vật khác.
- [ ] Thể hiện được giáo sư trung niên, năng động, nhiệt huyết nghiên cứu và có phong thái explorer.
- [ ] Tỷ lệ khoảng 2.5 heads, chubby/cute theo STYLE-03.
- [ ] Tóc bạc/trắng dài qua vai, silhouette rõ.
- [ ] Outfit academic explorer xanh navy – trắng ngà – vàng kim, quý phái và chỉn chu; không giống nông dân.
- [ ] Có thiết bị nghiên cứu năng lượng cổ đại làm signature accessory, thiết kế nguyên bản.
- [ ] Không sao chép Aris hoặc ảnh tham khảo; tuân thủ STYLE-11.
- [ ] Đúng linework, cel shading, màu và độ chi tiết theo STYLE-04/05/06.
- [ ] Nhận diện được ở gameplay size theo STYLE-07 và STYLE-12.
- [ ] Front view được Product Owner duyệt trước khi làm các sheet còn lại.
- [ ] Không tự chuyển file sang approved; không sửa master references.
- [ ] Nguồn hình/công cụ và quyền sử dụng thương mại được ghi trong báo cáo.

## 5. MISSING_CONTEXT — không tự suy đoán

1. Region chính thức của Professor Vance: cần Product Owner xác định; không gán `region_01` hoặc `shared`.
2. Exact age, eye colour, skin tone, facial hair và chi tiết khuôn mặt: Antigravity đưa ra đề xuất hình ảnh, Product Owner duyệt qua front view.
3. Hình thức cuối cùng và màu lõi của thiết bị nghiên cứu: Antigravity đề xuất, Product Owner duyệt.
4. Nature/timing của bí mật năng lượng cổ đại: không thuộc phạm vi thiết kế hình ảnh; không tự sáng tác lore.
5. Hình outfit reference của Product Owner hiện chỉ có trong cuộc trò chuyện, chưa có file repository. Nếu Antigravity không truy cập được ảnh gốc, dùng mô tả trong mục 2.3 và tuyệt đối không thay bằng ảnh khác.

Các mục 2–4 không ngăn tạo front concept nếu Antigravity trình bày chúng dưới dạng đề xuất để Product Owner duyệt. Mục 1 chỉ chặn việc tạo asset folder chính thức và metadata cho đến khi Region được xác định.

## 6. Visual Generation Pre-Flight (bắt buộc trước lần tạo ảnh đầu tiên)

Antigravity phải tự đọc và mở các file thật trong repository, không chỉ dựa vào mô tả trong task:

- `AGENTS.md`
- `docs/art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md`, đặc biệt mục 1, STYLE-03, STYLE-04–07, STYLE-11, mục 4, 7 và 8.
- `docs/art/references/MASTER_CHARACTER_REFERENCE.png` — style only.
- `docs/art/references/CHARACTER_IN_SCENE_REFERENCE.png` — gameplay size/camera only.
- `docs/art/CHARACTER_ASSET_REGISTRY.md`, CHAR-002 và lưu ý về demo professor.
- `docs/art/ASSET_NAMING_CONVENTION.md`
- Task này.

**PRE-FLIGHT SUMMARY**
- Art style: Cute Stylized Anime Fantasy + 3D Cel-Shaded Environment.
- Reference: MASTER_CHARACTER_REFERENCE.png (style only); CHARACTER_IN_SCENE_REFERENCE.png (size/camera only); Product Owner's outfit image in the originating conversation (outfit direction only).
- Asset ID and name: CHAR-002 PROFESSOR_VANCE.
- Preserve: chubby 2.5-head proportions; long silver/white hair; middle-aged energetic scholar/explorer identity; navy–ivory–gold academic explorer outfit; ancient-energy research device.
- First output: one full-body front concept, neutral standing, plain light-grey background, no shadow, no crop, PNG.
- Temporary target: docs/handoffs/T-004_professor_vance/concept/ (not official asset folder; Region remains MISSING_CONTEXT).

Không bắt đầu tạo ảnh nếu master reference hoặc registry không truy cập được. Ghi rõ file thiếu và dừng; không tự thay bằng ảnh khác.

## 7. Ngoài phạm vi và giới hạn

- Không tạo model 3D, rig, animation, sprite sheet hoặc tích hợp Godot.
- Không thay đổi GDD, STORY_DESIGN_GUIDE, Decision Register, Visual Style Guide hoặc master references.
- Không chỉnh sửa demo professor hoặc bất kỳ asset đã tồn tại.
- Không mua công cụ, đăng ký dịch vụ, dùng API trả phí hoặc phát sinh chi phí ngoài các công cụ/thuê bao hiện có nếu chưa được Product Owner cho phép.
- Antigravity không tự duyệt asset của mình.

## 8. Bàn giao (Antigravity)

> **PRE-FLIGHT SUMMARY (2026-12-29):** Đã đọc `AGENTS.md`, `docs/art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md` (STYLE-01..12, mục 4, 7, 8), `docs/art/CHARACTER_ASSET_REGISTRY.md` (CHAR-002), `docs/handoffs/T-004_professor_vance/task.md` (gồm review vòng 1 & 2 ở mục 9), và mở trực tiếp `MASTER_CHARACTER_REFERENCE.png`, `CHARACTER_IN_SCENE_REFERENCE.png`, `CHAR-002_CONCEPT_v01.png`. Asset: `CHAR-002 PROFESSOR_VANCE`. Region: `MISSING_CONTEXT`. Chưa tạo thư mục asset chính thức, không đưa gì vào `approved/`, không sửa master references.

### Phần A — Ảnh chính diện (`front_v01` & `front_v02`)

- **File và SHA-256:**
  - `docs/handoffs/T-004_professor_vance/concept/CHAR-002_PROFESSOR_VANCE_front_v01.png` — `864×1152 px`, PNG RGB 8-bit, chuyển trực tiếp (không nén lại, không chỉnh sửa) từ file gốc của `generate_image` (`char_002_professor_vance_front_v01_1798513647135.jpg`).
    - SHA-256: `62af4857bc90723a7f6442617fe34b6f24ed3c05e849805ac466f26846dc1718`
  - `docs/handoffs/T-004_professor_vance/concept/CHAR-002_PROFESSOR_VANCE_front_v02.png` — `2048×2560 px`, PNG RGB 8-bit, nhân vật cao **`2002 px`** (tâm `x = 1024`, đế giày `y = 2401`, nền phẳng `#D9D9D9`).
    - SHA-256: `ad9cb098d1b0a842c6d1d4b9d855a33b558d2ef3e9a582b568132f373af7300b`
- **Commit / pull request:** xem link PR gửi kèm bàn giao (nhánh `antigravity/char-002-professor-vance-front-v01` → `claude/project-thread-g454ap`, không tự merge).
- **Công cụ và nguồn hình:**
  - `front_v01`: tạo bởi công cụ `generate_image` trong Antigravity (model tạo ảnh tích hợp; đầu ra gốc dạng JPEG `864×1152`, sau đó lưu lossless thành PNG), dựa theo 2 ảnh tham chiếu:
    - `docs/handoffs/T-004_professor_vance/CHAR-002_CONCEPT_v01.png` (dựa theo hình `"Front"` trong mục Turnaround, không theo tỷ lệ hình lớn bên trái).
    - `docs/art/references/MASTER_CHARACTER_REFERENCE.png` (tham chiếu phong cách cel-shading, độ đậm viền và tỷ lệ ~2,5 đầu).
  - `front_v02`: xử lý xác định (deterministic) bằng Python `Pillow` trên `front_v01` để phóng chuẩn `2000 px`, tăng viền ngoài ra phía ngoài lên `30 px` (`#1A0E10`) và sửa 2 vệt xanh lem. Không vẽ lại nhân vật.
- **Quyền sử dụng thương mại / license:** Chưa thể tự xác nhận bằng văn bản pháp lý độc lập. Ảnh gốc được tạo qua `generate_image` (hạ tầng Antigravity) từ ảnh concept nội bộ của PO (`CHAR-002_CONCEPT_v01.png`, chưa ghi rõ license gốc trong repo). Product Owner cần đối chiếu điều khoản sử dụng thương mại hiện hành của các công cụ tạo ảnh đã dùng trước khi phát hành.
- **Bảng màu HEX lấy mẫu từ `front_v02.png` (sRGB):**

| Chất liệu | Base | Shadow | Highlight |
| :--- | :---: | :---: | :---: |
| Tóc (bạc) | `#E2DCDC` | `#ACA4B2` | `#FAF6F2` |
| Da | `#FCDABE` | `#D89680` | `#FEDCC0` |
| Mắt (tím) | `#9A80C2` | `#4C3A66` | `#FAF8F4` |
| Áo navy | `#344A7C` | `#222C50` | `#546C9C` |
| Áo trắng ngà | `#F4ECE0` | `#B4A8B4` | `#F8F4E8` |
| Vàng kim | `#E0B470` | `#AC7C4E` | `#EECC84` |
| Da thuộc (thắt lưng) | `#885842` | `#503228` | `#AC7254` |
| Quần (sáng) | `#ECE0C6` | `#B09C92` | — |
| Giày (boots) | `#704E3A` | `#50342C` | `#8E644C` |
| Tinh thể (xanh) | `#5AC2F4` | `#3E6CAA` | `#6CDEFC` |

- **Tự kiểm tra theo Style Guide mục 7:**
  - Tỷ lệ ~2,5 đầu, chubby/cute, silhouette rõ khi đặt cạnh Aris (STYLE-03, STYLE-12): Đạt.
  - Viền ngoài đo thực tế ở các cạnh đứng hai bên tóc: `29–31 px` (**`~30 px` ≈ `1,50%`** chiều cao nhân vật `2002 px`), màu `#1A0E10`, đều nét, thêm ra phía ngoài nên không mất chi tiết trong hình (STYLE-04).
  - Cel shading sạch, không painterly, không glow quanh tinh thể, không bóng đất (STYLE-05, STYLE-08).
  - Chi tiết bắt buộc: đèn lồng tinh thể ở hông phải giáo sư (không la bàn), kính gọng vàng, cụm lông vũ xanh + huy hiệu vàng ở vai phải, vai trái chỉ có huy hiệu vàng.
- **Chính xác vùng/chi tiết đã thay đổi từ `front_v01` → `front_v02`:**
  1. Phóng `front_v01` lên canvas `2048×2560` (nhân vật cao `2002 px`, đáy giày `y = 2401`, nền phẳng `#D9D9D9`).
  2. Thêm viền ngoài tròn đều `18 px` ra phía ngoài đường biên (kết hợp viền gốc ~`12 px` → tổng **`~30 px`** = `1,5%`), màu `#1A0E10`, không hở mép xám.
  3. Xóa vệt xanh nhạt/giọt sáng lem cạnh huy hiệu vàng ở **vai trái của giáo sư** (bên phải ảnh) và tô lại dải xanh vai/nền áo trắng bằng màu sẵn có.
  4. Xóa mảng ám xanh nhạt trên **vạt áo trắng bên trái của giáo sư** (bên phải ảnh), đưa về tông bóng trắng ngà trung tính đồng nhất với tay áo.
  - Mọi phần còn lại (mặt, râu, kính, tóc, lông vũ, đèn lồng, áo, quần, giày, màu sắc) giữ nguyên 100%.
- **Các đề xuất cần Product Owner quyết định:**
  - Xác nhận duyệt `front_v02.png` (gồm các khác biệt nhỏ so với `CONCEPT_v01` đã nêu ở review vòng 2 lỗi #4: râu đầy, kính tròn lớn, quần be, giày nâu).
  - Chọn pipeline xử lý **Phần B (37 lớp tách rời)** bên dưới.
- **Các mục MISSING_CONTEXT còn lại:**
  - `Region` chính thức của `CHAR-002 PROFESSOR_VANCE`.
  - Xác nhận điều khoản thương mại của ảnh gốc `CHAR-002_CONCEPT_v01.png` và ảnh sinh từ `generate_image`.

### Phần B — Tách 37 lớp để làm hoạt ảnh (BÁO CÁO GIỚI HẠN CÔNG CỤ)

- **Trạng thái: CHƯA THỰC HIỆN (bị chặn bởi giới hạn công cụ).**
- **Lý do kỹ thuật cụ thể:**
  1. `generate_image` là mô hình sinh ảnh raster 2D một lớp phẳng (JPEG ~1K); **không hỗ trợ** xuất file nhiều layer (`.psd`/`.kra`/`.ora`) và **không đảm bảo khớp tọa độ pixel** qua 37 lần sinh ảnh riêng biệt. Nếu sinh lại từng bộ phận rồi ghép, các lớp sẽ lệch vị trí, sai độ dày nét và sai bảng màu.
  2. Môi trường hiện tại không có công cụ vẽ vector/rig 2D chuyên dụng (Krita/Photoshop/Spine/Live2D/Blender) để vẽ thủ công phần bị che (đầu khớp bo tròn chồng lấp ≥ 60 px, `torso` kín sau tay, `head` kín sau tóc mái) hay vẽ 5 trạng thái miệng, 3 trạng thái mắt, 3 thế tay (`open`/`point`/`hold`) và cuốn `book` hoàn chỉnh khớp pixel với `front_v02.png`.
  3. Theo `AGENTS.md` và yêu cầu của PO (*"Không giao các ảnh vẽ lại bị lệch nhau"*), Antigravity **không tạo thư mục `review/front_layers/` giả hoặc ảnh tách lớp kém chất lượng**.
- **Đề xuất phương án thay thế (khả thi thực tế):**
  1. **Phương án 1 (Khuyến nghị — chất lượng game-ready):** Artist 2D dùng trực tiếp `CHAR-002_PROFESSOR_VANCE_front_v02.png` (`2048×2560`) làm layer khóa gốc trong Photoshop / Krita / Clip Studio Paint để cắt lớp, vẽ bù phần bị che ở các khớp (≥ 60 px), vẽ các thế tay/mắt/miệng/sách và xuất đúng 37 PNG RGBA + file `.psd`/`.kra` gốc + `layers.json`.
  2. **Phương án 2 (Tối giản hơn nếu chưa thuê artist):** Giảm số lớp xuống bộ **cắt tối thiểu** cho Godot `Polygon2D` + `Skeleton2D` (thân, đầu, tóc, 2 tay, đèn lồng, áo choàng) + vẽ riêng các frame mắt/miệng nhỏ; khi đó công việc thủ công giảm đáng kể.
  3. Antigravity có thể hỗ trợ ngay việc chuẩn bị: file mẫu `CHAR-002_PROFESSOR_VANCE_front_layers_v01.json` (tọa độ pivot ước lượng trên `2048×2560`, thứ tự z-index từ sau ra trước) và ảnh tham chiếu rời cho các thế tay/sách để artist vẽ theo cho nhanh.

## 9. Asset Review Report (Claude)

### Vòng 2: ảnh chính diện

- **Kết quả: REVISION_REQUIRED** (lỗi nhỏ, không cần vẽ lại)
- 2026-12-29. Ảnh do Product Owner gửi, cho biết Antigravity làm: JPG 864×1152, nhân vật cao khoảng 1020 px. Bản gốc chưa có trên GitHub, nên chưa kiểm tra được file, nguồn hình và quyền sử dụng.
- Token của Claude: not available
- Đạt: tỷ lệ khoảng 2,5 đầu, silhouette, tư thế, nền, đèn lồng ở hông phải, kính, lông vũ ở vai phải, họa tiết sạch, đọc rõ ở cỡ 27% cạnh Aris.

| # | Lỗi | Tiêu chí | Cần sửa thành | Mức |
|---|---|---|---|---|
| 1 | Viền ngoài khoảng 0,6% chiều cao nhân vật; Aris trong ảnh mẫu cảnh khoảng 1,5%. Đặt cạnh nhau thấy rõ khác nét | STYLE-04 | Khoảng 1,5%, đều, `#1A0E10` | Bắt buộc |
| 2 | Hai vệt xanh nhạt bị lem ở vai trái cạnh huy hiệu và ở vạt áo trắng bên trái | STYLE-05 | Mảng màu sạch | Bắt buộc |
| 3 | Chưa có PNG gốc, mã HEX và phần bàn giao ở mục 8 | 3.3, 4 | Bổ sung | Bắt buộc |
| 4 | Khác concept v01: râu quai nón đầy thay vì râu ngắn, kính tròn to hơn, quần màu be, giày nâu | STYLE-09 | Product Owner chọn giữ hay đổi | Chờ quyết định |

Đã hết hai vòng review. Theo WORKFLOW, vòng tiếp theo cần Product Owner cho phép.

### Vòng 1: tấm concept

- **Kết quả: REVISION_REQUIRED**
- Vòng 1, 2026-12-29, commit `8d0b79b`, file `CHAR-002_CONCEPT_v01.png` (1536×1024, RGB, SHA-256 `dddeafc6…d15386`).
- Trial import: không áp dụng, vì đây là tấm concept tổng hợp chứ không phải asset game.
- Token của Claude: not available

| Mục | Kết quả |
|---|---|
| Tỷ lệ | Đạt. Hình chính diện cao khoảng 2,4 đầu; bốn góc gần cùng chiều cao và cùng đường chân |
| Silhouette | Đạt. Đặt cạnh Aris ở cỡ 27% vẫn nhận ra ngay nhờ tóc bạc và áo choàng |
| Outfit | Đúng hướng học giả và nhà thám hiểm, nhưng chưa nhất quán: lỗi 1 đến 4 |
| Palette | Đúng hướng navy, trắng ngà, vàng kim. Thiếu mã màu: lỗi 6 |
| Linework | Đạt ở bốn góc nhỏ: viền ngoài đậm, đều, gần đen |
| Cel shading | Khối chính rõ. Họa tiết áo ở bốn góc bị nhòe do hình quá nhỏ: lỗi 5 |
| Naming, metadata | Chưa đạt: lỗi 7. Chưa tạo `metadata.json` là đúng, vì Region còn MISSING_CONTEXT |
| Nguyên bản | Không giống Aris, không có vật giống Poké Ball. Không so được với ảnh outfit gốc vì ảnh đó không có trong repo |

| # | Lỗi | Tiêu chí | Cần sửa thành | Mức |
|---|---|---|---|---|
| 1 | Đèn lồng tinh thể có ở hình lớn nhưng không có ở cả bốn góc; bộ phụ kiện lại vẽ la bàn đeo ở thắt lưng | 2.4 | Đèn lồng đeo hông phải của ông, thấy rõ ở ảnh chính diện | Bắt buộc |
| 2 | Không có kính ở góc nghiêng và ở biểu cảm Happy, Thinking, Worried, Laughing | STYLE-09 | Luôn đeo kính gọng vàng | Bắt buộc |
| 3 | Lông vũ xanh ở vai phải chỉ có ở hình lớn và ô chi tiết; bốn góc không có rõ | 3.2 | Một cụm lông vũ gọn ở vai phải của ông, giống nhau ở mọi hình | Bắt buộc |
| 4 | Biểu tượng lưng áo ở ô chi tiết khác biểu tượng ở góc sau | 3.2 | Một mẫu duy nhất, khi vẽ góc sau | Bắt buộc, làm sau khi duyệt chính diện |
| 5 | Nhân vật ở bốn góc chỉ cao khoảng 260 px, nằm chung với chữ và khung | 3.1 | Ảnh chính diện riêng, cao ít nhất 2000 px, nền xám sáng phẳng; họa tiết áo ít và rõ hơn | Bắt buộc |
| 6 | Bảng màu thiếu tóc, da, mắt, giày và các màu shadow, highlight | 2.5 | Bổ sung mã HEX base, shadow, highlight | Bắt buộc |
| 7 | Tên và thư mục sai quy ước; mục 8 chưa ghi công cụ, nguồn hình, quyền sử dụng | 3.3, 4 | `concept/CHAR-002_PROFESSOR_VANCE_front_v01.png`; điền mục 8 | Bắt buộc |
| 8 | Hình lớn bên trái cao hơn 2,5 đầu và tô mềm hơn chuẩn game | STYLE-03, STYLE-05 | Chỉ dùng để tham khảo chi tiết, không dùng làm chuẩn tỷ lệ | Góp ý |

Giữ nguyên: khuôn mặt, râu, mắt tím, kiểu tóc, nơ sau tóc, cấu trúc áo và bảng màu chính. Vị trí đèn lồng và lông vũ ở lỗi 1 và 3 là đề xuất của Claude theo hình lớn; Product Owner quyết định khi duyệt ảnh chính diện.

PASS không phải Product Owner approval.

## 10. Quyết định của Product Owner

- Outfit direction: approved qua ảnh tham chiếu và xác nhận trong cuộc trò chuyện ngày 2026-12-29.
- Hair direction: long silver/white hair — approved ngày 2026-12-29.
- Overall concept direction: middle-aged, energetic researcher/explorer, secret related to ancient energy sources — approved as direction; exact story details remain MISSING_CONTEXT.
- Người tạo ảnh ban đầu, 2026-12-29: "tôi thấy chatgpt dựng khung hình ảnh rất đẹp nên từ giờ dựng ảnh ban đầu cứ để nó làm nhé".
- Kết quả review vòng 1, 2026-12-29: "ok tôi đồng ý với bạn". Gồm cả đề xuất đèn lồng ở hông phải và lông vũ ở vai phải của giáo sư. Đây chưa phải lời duyệt ảnh chính diện.
- Front concept / version:
- Full six-sheet package / version:
- Lời duyệt nguyên văn, ngày:

## 11. Tích hợp (Claude)

- Chỉ thực hiện sau Product Owner approval.
- File game, pull request và kết quả test runtime:
- Lời nghiệm thu trong game:
