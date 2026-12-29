# Hướng dẫn dựng dáng đi 2D

Dành cho Claude, ChatGPT và Antigravity. Đọc trước khi dựng nhân vật biết đi.

**Chuẩn để so:** dáng đi của Aris trong demo, sheet [`aris_placeholder_sheet_v02.png`](../../assets/placeholder/characters/aris_placeholder_sheet_v02.png). Product Owner, ngày 2026-12-29: "nhân vật chính đang di chuyển rất đẹp và tự nhiên" (dáng đi) và "bản nét hơn đẹp quá" (bản xuất nét). Các con số dưới đây lấy từ [`build_sheet.py`](../../prototypes/aris_2d_001/tools/build_sheet.py). Chúng mới được chứng minh trên **một** nhân vật; người có dáng khác hoặc mặc áo choàng dài có thể phải chỉnh.

## Chọn cách làm

| Nhân vật | Cách làm |
|---|---|
| Đi lại | Từ ảnh nguyên người của từng hướng, cắt lớp, uốn theo bảng dáng bên dưới, xuất sprite sheet |
| Đứng yên, nói chuyện | Giữ **nguyên hình ghép sẵn**, chỉ uốn nhẹ và dán thêm mí mắt, miệng: `StandingFigure`, xem mục 6 |

## 1. Ảnh cần có

- Ảnh nguyên người, vẽ liền: **trước, ba phần tư, bên phải, sau**. Trang phục không đối xứng thì cần thêm bên trái, hoặc sửa lớp khi lật như Aris (đổi chân có miếng vá, đưa túi ra sau).
- PNG, nhân vật cao từ 1080 px, nền phẳng một màu, các ảnh cùng chiều cao và cùng đường chân.
- Đứng thẳng, tay tách khỏi thân, hai chân tách nhau, không cầm gì.
- Tỷ lệ khoảng 2,5 đầu (STYLE-03). Nếu ảnh cao hơn, phải đổi tỷ lệ từng phần trước khi uốn; vẽ đúng tỷ lệ ngay từ đầu thì sạch hơn.

## 2. Cắt lớp

- Lớp: đầu, khăn, thân, tay, chân, bàn chân, phụ kiện. **Tay và chân mỗi bên là một hình liền**, không rời thành đùi, cẳng và giày.
- Uốn hình liền quanh khớp vai, khuỷu, cổ tay, hông, gối, cổ chân, và chuyển mềm qua mỗi khớp. Nhờ vậy không thấy vết nối.
- Phần khuất sau lớp khác được vẽ bù để không hở khi cử động.
- Tay và chân phía xa tối còn 80%.
- Viền ngoài đậm được thêm **sau khi ghép xong cả người**, không thêm cho từng lớp. Đây là điều làm các lớp trông như một hình vẽ.

## 3. Dáng đi

Sáu khung cho một vòng hai bước. Hai chân lệch nhau ba khung.

| Khung | Bàn chân | Góc bàn chân | Vị trí so với hông (1 = nửa bước) | Thân |
|---|---|---|---|---|
| 1 | Gót chạm đất, mũi hếch lên | -20° | 1, phía trước | Thấp nhất |
| 2 | Cả bàn chân trên đất | 0° | 1/3 | Giữa |
| 3 | Trụ | 0° | -1/3 | Cao nhất |
| 4 | Đẩy bằng mũi chân, gót nhấc | 34° | -1, phía sau | Thấp nhất |
| 5 | Nhấc lên, gối gập | 30° | -0,22 | Giữa |
| 6 | Đưa ra trước | -4° | 0,72 | Cao nhất |

- **Gối** được tính từ hông và cổ chân, nên luôn gập đúng.
- **Tay** vung ngược chân cùng bên khoảng ±24°, khuỷu gập 14 đến 38°.
- **Thân** ngả về trước 3° khi đi ngang. Khi đi dọc, thân lắc nhẹ sang chân trụ và xoay khoảng 2°.
- **Đi về phía camera hoặc ra xa:** chân phía gần thấp hơn và to hơn một chút, tay đưa về phía người xem ngắn lại. Chỉ nhấc chân thẳng lên xuống là sai.
- **Khăn, túi** đến chậm hơn thân một nhịp.
- **Đầu và mắt** nhìn về hướng đi, không nhìn camera.
- Đứng yên có 4 khung thở nhẹ, giữ hướng cuối cùng.

Trong game ([`sprite_walker.gd`](../../scripts/presentation/world/sprite_walker.gd)): khung hình đổi theo **quãng đường đã đi**, không theo đồng hồ; mỗi bước nhún 0,09 m; tốc độ 3,7 m/s kéo sải chân 1,3 lần, nên bàn chân còn trượt nhẹ.

## 4. Xuất hình nét

```text
Z=1.5 SHARP=0.8 TRIM=192,16 python3 build_sheet.py <thư mục approved của Aris> <thư mục ra>
```

- Xuất lớn hơn cỡ trên màn hình: nhân vật cao 585 px trong sheet, khoảng 290 px ở màn hình 1080p.
- Xuất thẳng từ ảnh gốc. Mỗi lần thu nhỏ rồi phóng lại đều làm nhòe.
- `SHARP` chỉ làm rõ màu bên trong, không đổi viền và dáng.
- `TRIM` cắt lề trống, nên sheet lớn hơn mà bộ nhớ GPU gần như cũ (41 MB). Con số cắt phải tính lại cho nhân vật khác; script báo lỗi nếu cắt vào hình.
- Khi import: bật mipmaps, lọc anisotropic, không nén 3D.

## 5. Kiểm tra trước khi đưa Product Owner xem

1. Quay sheet mới và **sheet chuẩn của Aris** trên cùng một đường đi bằng [`record_walk.gd`](../../tests/demo/record_walk.gd), rồi đặt hai video cạnh nhau.
2. Xem đủ bốn hướng, lúc bắt đầu và lúc dừng, ở cả cỡ gần và cỡ thật trong game (`FOV=20`).
3. Trả lời từng câu: gối có gập không, gót có chạm trước không, tay có vung ngược chân không, có thấy vết nối hoặc khe hở không, tay chân có đúng tỷ lệ không, mặt có nhìn hướng đi không.
4. Kém hơn bản chuẩn ở bất kỳ câu nào thì sửa tiếp, chưa gửi.
5. Bản đang dùng trong demo giữ nguyên cho đến khi Product Owner thích bản thay thế.

## 6. Nhân vật đứng yên

Mẫu: giáo sư Vance ([`vance.py`](../../tools/characters/figures/vance.py), [`build_standing_figure.py`](../../tools/characters/build_standing_figure.py)).

- Cần một tấm ảnh có hình ghép sẵn chính diện, cao từ 560 px, cùng các lớp mắt (nửa nhắm, nhắm) và miệng (khép, mở nhỏ, mở to, tròn). Không cần tách tay, áo, tóc.
- Hình ghép sẵn giữ nguyên từng nét. Shader chỉ làm thân thở, tóc và vạt áo đung đưa, đồ vật treo lắc nhẹ, đầu và tay cử động khi nói.
- Mỗi lần xong, đặt hình trong game cạnh hình mẫu và đếm đủ: hai tay, đồ vật cầm tay, phụ kiện.

## Đã thử và hỏng

| Cách làm | Kết quả | Bài học |
|---|---|---|
| Ghép Aris từ tấm tách lớp rồi nhấc cả chân lên xuống (2026-12-29) | Bị từ chối: "đi như robot xong lại còn như dị tật thế kia" | Không gập gối, tay gần như không vung, các khối rời ghép cứng, tỷ lệ lệch. Hình sắc không bù được dáng đi sai |
| Ghép giáo sư Vance từ từng lớp (2026-12-29) | Product Owner: "tay bị khuất sau áo+ mất đi quyển sách rồi đó" | Tự ghép lại thì lệch so với hình mẫu. Dùng nguyên hình mẫu |
| Gửi video khi chưa so với dáng đi đang được thích | Product Owner phải tự phát hiện lỗi | Luôn làm mục 5 trước |
| Chỉ nhìn ảnh tĩnh để đánh giá | Ảnh tĩnh của bản hỏng trông ổn | Phải xem các khung liên tiếp của cả vòng đi |
| Mẫu đi đầu tiên (2026-12-27) | Bị từ chối vì đầu và mắt nhìn camera | Mặt theo hướng đi |
