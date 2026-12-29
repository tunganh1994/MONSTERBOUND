# T-004: CHAR-002 PROFESSOR_VANCE — Character Concept & 2D Reference Package

- **Trạng thái:** INTEGRATED cho hoạt ảnh đứng và nói chuyện (G28); REVIEW_PASSED cho ảnh `front_v02`; bộ sáu ảnh tham chiếu chưa có
- **Người ghi hiện tại:** Nexus (Asset Specification)
- **Số vòng review:** 3 (vòng 3 do Product Owner yêu cầu)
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

## 8. Bàn giao (ảnh chính diện: ChatGPT tạo, Product Owner tải lên; phần sau: Antigravity)

Antigravity chỉ ghi phần này khi đã hoàn tất từng giai đoạn được phép:

- File và SHA-256:
- Commit / pull request:
- Công cụ và nguồn hình:
- Quyền sử dụng thương mại / license:
- Tự kiểm tra theo Style Guide mục 7:
- Các đề xuất cần Product Owner quyết định:
- Các mục MISSING_CONTEXT còn lại:
- Từ vòng 2, liệt kê chính xác vùng/chi tiết đã thay đổi:

## 9. Asset Review Report (Claude)

### Vòng 4: tấm tách lớp

Một tấm tách lớp thay cho kế hoạch 7 ảnh ở vòng 3. Product Owner đồng ý ngày 2026-12-29: "Hợp lý đó".

| Tấm | Kết quả | Lý do |
|---|---|---|
| Vance thứ nhất, PNG 1536×1024 (`concept/CHAR-002_PROFESSOR_VANCE_front_layers_v01.png`) | **PASS** cho đứng và nói chuyện | Hình to, nét sắc, viền đậm như Aris. Trong game dùng nguyên hình mẫu bên trái tấm, chỉ lấy thêm lớp mắt và miệng |
| Vance thứ hai, JPG 1344×756, bốn khung | **REVISION_REQUIRED** | Các lớp chỉ bằng nửa cỡ hình ghép sẵn nên phải phóng khoảng 2 lần; viền mảnh hơn Aris; vai áo, vạt áo và ống tay bị cắt thẳng ở mép; mắt và miệng nằm trên ô hồng; JPG có nhiễu. Thiết kế gần tấm concept hơn |
| Aris, PNG 1536×1024 | **Không dùng cho Aris đi lại** | Hình sắc, nhưng Product Owner từ chối dáng đi ghép từ tấm này. Aris giữ bộ 40 khung hiện có |

PASS không phải Product Owner approval.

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

### Vòng 3: PR 22

- **Kết quả: PASS** cho `CHAR-002_PROFESSOR_VANCE_front_v02.png`, dùng làm ảnh gốc. PASS không phải lời duyệt của Product Owner.
- 2026-12-29, commit `2a73354`. SHA-256 của hai ảnh khớp với phần bàn giao. Token của Claude: not available.
- Đo lại: canvas 2048×2560, nhân vật cao 2002 px, đế giày y = 2400, viền ngoài khoảng 30 px (1,5%). Đặt cạnh Aris ở cỡ trong game thì nét viền khớp.
- Phần thân không đổi ngoài hai chỗ được yêu cầu sửa. Đã có mã HEX.
- Góp ý, sửa khi bỏ nền: mép ngoài của viền hơi lồi lõm; còn chấm xám và trắng li ti trong viền; mép dải xanh ở vai trái chưa gọn. Ở cỡ trong game không thấy.
- Còn mở: quyền dùng thương mại của tấm concept (ChatGPT) và của `generate_image` chưa được xác nhận; Region.

**Bộ 37 lớp: chưa giao.** Antigravity báo công cụ không làm được các lớp khớp vị trí. Đây là báo cáo đúng quy định, không phải lỗi.

Đề xuất của Claude thay cho 37 lớp, chờ Product Owner: một ảnh đã bỏ nền, bốn miếng dán mắt và miệng, hai ảnh tư thế. Thở, tóc, áo choàng và đèn lồng do Godot làm bằng cách biến dạng một ảnh. Đã thử cách biến dạng này bằng Python trên `front_v02`, chưa làm trong Godot.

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
- Hoạt ảnh đứng và nói chuyện, 2026-12-29: "cho hoạt ảnh của cả 2 vào bản chính thức luôn tôi duyệt nhé". Áp dụng cho hình mẫu trong `concept/CHAR-002_PROFESSOR_VANCE_front_layers_v01.png` và các file ở `assets/characters/vance/`.
- Lời duyệt nguyên văn cho bộ sáu ảnh, ngày:

## 11. Tích hợp (Claude)

- Chỉ thực hiện sau Product Owner approval.
- File gốc chờ chuyển vào `assets/art/characters/<region>/CHAR-002_PROFESSOR_VANCE/approved/` khi Product Owner chọn Region.
- File game: `assets/characters/vance/`; pull request 23; GUT 53/53 trên Linux, chưa chạy trên Windows và điện thoại.
- Lời nghiệm thu trong game, 2026-12-29, sau khi xem video quay trong game: "cho hoạt ảnh của cả 2 vào bản chính thức luôn tôi duyệt nhé".
