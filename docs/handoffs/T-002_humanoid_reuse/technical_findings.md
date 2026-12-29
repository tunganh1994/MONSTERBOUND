# T-002 PART B: số liệu, ngân sách và benchmark

Đo ngày 2026-12-28 trong container Linux, Godot 4.7.2, GPU mô phỏng bằng CPU, Blender 5.3.1 (bpy). **Không có số nào đo trên điện thoại.** Bộ xương 5 đầu chỉ là các con số tạm trong bộ nhớ; không tạo model và không sửa file nào của Aris.

Nhãn: **Đã đo** (chạy thật trong container), **Tính ra** (suy từ số đã đo), **Giả định** (chưa có số đo).

## 1. Skeleton (Đã đo)
- 27 xương, đúng danh sách T-001. Mọi rotation nghỉ bằng 0. Skin có đủ 27 xương; lưới dùng 26, `root` không có weight.
- Tối đa 4 xương mỗi đỉnh, tổng weight bằng 1.
- Bản khối thô duyệt chuyển động (G19) và bản Aris thử có cùng 27 tên nhưng khác vị trí khớp, ví dụ đoạn `spine` đến `chest` là 0,10 và 0,07. "Cùng 27 xương" vì vậy chưa đủ để dùng chung clip.

Nhập rồi xuất lại Aris qua Blender:

| Cách làm | Kết quả |
|---|---|
| Bone Dir mặc định | Rotation nghỉ vẫn 0, clip gốc chạy đúng |
| Bone Dir Fortune / Temperance | Rotation nghỉ tới 169 / 180 độ. Clip gốc làm khớp lệch tới 87% / 83% chiều cao |
| Chỉ xuất xương deform, 10 xương phụ kiện tắt deform | Mất 10 xương phụ kiện, thêm xương lạ `neutral_bone` |
| Mọi cách | Thứ tự xương đổi. Đường dẫn trong clip đổi từ `Skeleton3D` thành `Armature/Skeleton3D`, nên phải thống nhất khi import |
| Xuất ở 30 khung/giây | Chuyển động lệch tối đa 0,36% chiều cao so với clip gốc |

## 2 và 3. Tỉ lệ 4 đầu, 5 đầu, hông và trượt chân (Đã đo bằng mô phỏng)
Chạy code di chuyển đã duyệt với 7 tình huống của TDD 7.1, 60 FPS. Đầu giữ nguyên, phần dưới cổ dài ra. Các lượt này có đặt lại tư thế xương mỗi khung hình, vì lỗi ở mục 5.

| Cơ thể | Cách dùng clip | Đế giày khi đứng | Bước sửa khi đi thẳng 4 giây | Trượt ở chân trụ |
|---|---|---|---|---|
| Aris, 4 đầu | Gốc | Chạm đất | 0 | 0,000% |
| 5 đầu, giãn đều | Chép nguyên | **Lún khoảng 11% chiều cao** | **16** | 0,000% |
| 5 đầu, giãn đều | `motion_scale` | Hở 0,3% | 0 | 0,000% |
| 5 đầu, giãn đều | `motion_scale` và số đo riêng | Chạm đất | 0 | 0,000% |
| 5 đầu, chân dài hơn thân | `motion_scale` và số đo riêng | Chạm đất | 0 | 0,000% |
| 5 đầu, đùi và cẳng chân 55:45 | `motion_scale` và số đo riêng | Chạm đất | 0 | 0,000% |

- **Hip height:** clip ghi chiều cao hông tuyệt đối của Aris (0,405 đến 0,419). Người chân dài vẫn bị kéo hông xuống mức đó. `Skeleton3D.motion_scale` sửa được.
- **Root motion:** clip đi tại chỗ, `root` đứng yên. Tốc độ do code quyết định, nên phải nhân theo chiều dài chân: 0,643 thành 0,857 đơn vị/giây khi chân dài 1,33 lần. Đi cùng tốc độ thế giới với Aris thì clip chạy chậm lại còn 75%.
- **Trượt chân:** bằng 0 vì code giữ bàn chân trên đất. Con số này che việc chân đang phải sửa, nên phải xem cả độ lún và số bước sửa. Khi tắt phần giữ chân, tỉ lệ 55:45 làm tốc độ chân trụ dao động gần gấp đôi (0,161 so với 0,091).
- **Ngực:** idle ghi vị trí tuyệt đối của `chest`. Khi chân dài 1,45 lần và thân 1,2 lần, đoạn ngực bị kéo dài 19% trong idle; ở 1,6 và 1,0 lần là 54%. Giãn đều thì không bị.
- Kết quả giữ nguyên ở 30, 60 và 120 FPS với cách dùng số đo riêng.
- **Chưa kiểm chứng:** lưới 5 đầu thật, tay chạm hông rộng, áo và khăn xuyên người.

## 4. Xương phụ kiện weight 0 (Đã đo)
- `root` đang có weight 0 ở mọi đỉnh và không gây lỗi.
- Chạy walk trên bộ xương bỏ hẳn 10 xương phụ kiện: 17 xương còn lại trùng khớp hoàn toàn, không có cảnh báo. Vẫn nên giữ đủ 27 để mọi file cùng một chuẩn.
- Chi phí CPU của 27 và 17 xương đều khoảng 5 đến 7 micro giây mỗi nhân vật, chênh lệch nằm trong nhiễu đo. Đo trong container, không đại diện cho điện thoại.

## 5. Animation retargeting
| Cách | Đánh giá |
|---|---|
| **A. Dùng chung clip theo tên xương, `motion_scale`, số đo riêng** | **Đề xuất.** Đã thử trong mô phỏng, giữ đúng góc xoay của chuyển động đã duyệt |
| B. Retarget khi import bằng `SkeletonProfileHumanoid` | Chưa cần. Hồ sơ này đòi 17 xương, bộ của ta thiếu 4: hai vai và hai bàn tay. Chỉ xét khi muốn dùng animation mua ngoài |
| C. Xuất lại clip riêng cho từng nhân vật | Dự phòng cho nhân vật có dáng đi riêng |

- **Idle 3,0 giây:** dùng lại được, trừ track `chest` nêu trên.
- **Walk 0,60 giây:** dùng lại được. Trong bản đã duyệt, tốc độ đi là 1,25 lần tốc độ gốc nên một chu kỳ thực tế là 0,48 giây.
- **Tay phải:** nghiêng khoảng 11 độ, tay trái 1 đến 2 độ, vì tránh túi của Aris.
- **Import:** nạp bằng code và import qua editor cho số track khác nhau (idle 20 và 28). Editor không bật lặp sẵn. Phải chốt một đường import và kiểm tra lại theo mục 7 của contract.

**Lỗi cần sửa trong code di chuyển:** scale của xương chân tích lũy sai số qua từng khung hình. Lặp lại 7 tình huống liên tục, xương chân lệch 1% sau khoảng 2 phút (Aris: 123 giây) rồi vỡ hẳn. Gọi `reset_bone_poses()` trước khi cập nhật animation thì chạy hơn 10 phút, sai số dưới 0,0001%.

## 6. Shader
Đo ở góc camera G13 trên cả Mobile và Compatibility.

**Cel shading.** Ban ngày: màu rõ, hai renderer gần giống nhau. Ban đêm chưa đạt:
- Shader không dùng màu và cường độ của đèn. Đổi mặt trời thành ánh trăng xanh yếu, màu trung bình của nhân vật gần như không đổi (lệch khoảng 1%).
- Mỗi đèn cộng thêm phần màu tối, kể cả đèn rất yếu ở xa. Trên Mobile, phần điểm ảnh bị cháy sáng tăng từ 10% lên 30% với một đèn và 46% với bốn đèn. Cảnh Night của M0.2 có bốn đèn điểm, nên lỗi này sẽ lộ ra và trái STYLE-06.

**Outline.**
- Dày khoảng 1,35 đến 1,45% chiều cao nhân vật, gấp đôi working target 0,6 đến 0,8% của STYLE-04. Target này viết cho tranh nhân vật; độ dày trong game cần Product Owner chọn bằng ảnh.
- Độ dày tối thiểu là hằng số không tính theo độ phân giải và góc nhìn camera. Ở G13 nó cho khoảng 1,7 px (720p), 2,5 px (1080p), 2,7 px (1200p).
- Viền vẽ lưới thêm một lần và **đang bị vẽ cả vào bóng đổ**. Một nhân vật 64.376 tam giác thành 385.350 tam giác mỗi khung hình, gấp 6 lần; không viền thì gấp 3.
- Hướng sửa: tắt đổ bóng cho lớp viền. Theo số trên, còn khoảng 4 lần (**Tính ra**).

Hai lỗi này sửa trong shader, không yêu cầu artist bù bằng model hoặc texture (C16).

## 7. Ngân sách đề xuất

| Số liệu | Giá trị | Nhãn |
|---|---|---|
| Bản Aris thử | 64.376 tam giác, 41.783 đỉnh, 3 mesh | Đã đo |
| Diện tích Aris ở G13, màn hình cao 1200 px | cao 202 px, khoảng 10.500 px | Đã đo |
| Điểm ảnh trên mỗi tam giác nhìn thấy, 64.376 tam giác | 0,33 | Tính ra |
| Như trên, 15.000 / 12.000 / 8.000 tam giác | 1,4 / 1,75 / 2,6 | Tính ra |
| Albedo 2048 không nén / nén 8 bit mỗi điểm | khoảng 21 / 5,3 MB, gồm mipmap | Tính ra |
| Albedo 1024 nén 8 bit mỗi điểm | khoảng 1,3 MB, gồm mipmap | Tính ra |
| Tốc độ prototype trên K100 Pro Max với nhân vật **2D** | 107 đến 120 FPS, bản debug hoặc camera cũ | Đã đo ở M0.2, không đại diện cho nhân vật 3D |

[Android](https://developer.android.com/games/optimize/geometry) khuyên giữ tam giác trên 10 px. Ở khoảng cách G13, mức đó chỉ còn khoảng 2.100 tam giác, quá ít khi nhìn gần. Vì vậy đề xuất dùng LOD. Tất cả mức dưới đây là **Giả định**, chờ benchmark:

| | LOD0 mục tiêu | LOD0 tối đa | LOD1 | Texture thân | Texture mặt |
|---|---|---|---|---|---|
| Aris | 12.000 | 15.000 | khoảng 6.000 | 1024 | 1 atlas 1024 cho mọi biểu cảm |
| NPC humanoid | 8.000 | 10.000 | khoảng 4.000 | 1024, hoặc 512 nếu đơn giản | 1 atlas 512 |

- Khớp với mức 8.000 đến 15.000 mà Antigravity nêu ở T-001.
- Artist giữ file texture gốc 2048 để có thể xuất lại. LOD1 có thể do Godot tự tạo khi import; phải xem lại viền.
- Không cần normal map, roughness hoặc metallic.
- Nếu mức này làm hỏng silhouette hoặc nét đã duyệt, báo Product Owner phương án và đánh đổi, không tự hạ mỹ thuật (G10).

## 8. Benchmark trên thiết bị thật
Điều kiện: model được duyệt đã vào prototype (G16), bản release, camera G13, cùng quy trình M0.2 (3 lượt, làm nóng 30 giây, đo 60 giây). Chạy cả Mobile và Compatibility.

| # | Hạng mục | Tiêu chí | Nguồn |
|---|---|---|---|
| B1 | Aris trong 12 cấu hình M0.2 | Trung bình từ 60 FPS, P95 dưới 16,7 ms, ghi 1% Low và RAM | G4, G8, đã duyệt |
| B2 | 20 phút liên tục, DOF HIGH, Night | FPS 5 phút cuối giảm không quá 10% | G4, đã duyệt |
| B3 | 1, 5, 10, 20 nhân vật cùng bộ xương | Tìm số lượng tối đa còn đạt B1; mục tiêu 10 | Giả định |
| B4 | Chi phí outline: tắt, bật, bật nhưng không đổ bóng | Outline tốn không quá 2 ms GPU với 10 nhân vật | Giả định |
| B5 | LOD0 ở 8.000, 12.000, 15.000 tam giác | Chọn mức cao nhất còn đạt B1; ảnh cạnh nhau | Giả định |
| B6 | Texture 512, 1024, 2048 nén | Chọn mức nhỏ nhất Product Owner không thấy khác ở G13 và cận cảnh | Giả định |
| B7 | Night với 0, 1, 4 đèn, sau khi sửa shader | Nhận ra màu tóc, áo, khăn; không cháy trắng mặt | STYLE-06 |
| B8 | 7 tình huống và 10 phút đi liên tục, người 4 và 5 đầu | Chân trụ trượt không quá 0,5% chiều cao mỗi khung hình; xương lệch không quá 0,1% | TDD 7.1; ngưỡng là giả định |
| B9 | Outline ở 720p, 1080p, 1200p | Không nhấp nháy, không mất viền khi đi; Product Owner chọn độ dày | STYLE-04 |

- K100 Pro Max khóa ở 120 Hz, nên phải tăng tải (B3) để thấy phần còn dư. Compatibility không trả thời gian GPU trên máy này, nên B4 dùng FPS khi máy đã quá tải.
- Đây là máy cao cấp. Cần thêm một máy tầm trung trước khi chốt ngân sách.
- B3 và B5 cần các bản lưới và nhân vật được duyệt để thử. Không tạo chúng trong T-002.

## 9. Kết quả sửa hai lỗi (2026-12-28)
Product Owner cho phép sửa lỗi chân (mục 5) và lỗi sáng ban đêm (mục 6): "2. có cho phêp". File đã sửa nằm ở thư mục chung của dự án, `code_fixes/2026-12-28_leg_and_night_shader/`; file gốc giữ nguyên. **Chưa đưa vào prototype, chưa thử trên điện thoại.** Mọi số dưới đây đo trong container, GPU mô phỏng.

**Chân (`hero_walker.gd`):** đặt lại tư thế xương trước mỗi lần cập nhật animation.

| Bài thử | Trước | Sau |
|---|---|---|
| Đi thẳng liên tục 10 phút, sai số chiều dài và scale xương chân | Quá 1% ở giây 23 | Tối đa 0,0001% |
| Lặp 7 tình huống 10 phút | Quá 1% ở giây 47 đến 103 tùy lượt, sau đó vỡ hẳn | Tối đa 0,0001% |
| Trượt chân trụ trong 7 tình huống | 0,000% | 0,000% |

Lần đo ở mục 5 chỉ xét chiều dài xương nên ra 123 giây; lần này xét cả scale. Trong 27 giây đầu của bài 7 tình huống, chuyển động giống bản đã duyệt (G19), trừ khoảng 1 giây ở đoạn đổi hướng liên tục, khi chân chọn bước sửa khác đi.

**Ánh sáng (`hero.gdshader`):** nhân vật nhận màu và cường độ của mặt trời hoặc mặt trăng; đèn chỉ chiếu phần nó với tới; tổng ánh sáng trong một lượt vẽ không vượt màu gốc. Độ tối ban đêm lấy theo nhân vật trong ảnh prototype chụp trên điện thoại.

| Điểm ảnh bị cháy sáng | Mobile trước | Mobile sau | Compatibility trước | Compatibility sau |
|---|---|---|---|---|
| Ban ngày | 11,7% | 11,7% | 11,3% | 11,3% |
| Trăng và 4 đèn yếu ở xa | 51,2% | 0% | 86,5% | 0% |
| Trăng và 4 đèn gần, 2 đèn có bóng | 51,3% | 0% | 96,7% | 13,8% |
| Như trên, đèn mạnh gấp 3 | 51,3% | 7,5% | 96,7% | 26,0% |

- Ban ngày không đổi: Mobile lệch tối đa 1/255; Compatibility có 2 điểm ảnh lệch nhiều hơn 2/255.
- **Giới hạn còn lại:** Compatibility cộng từng đèn có bóng thành lượt vẽ riêng, nên nhiều đèn mạnh ở sát vẫn có thể làm nhân vật quá sáng. Kiểm tra lại bằng B7 với đèn thật của prototype.
- Chưa sửa: viền bị vẽ vào bóng đổ (mục 6), vì nằm ngoài phạm vi được cho phép.

## Nguồn
- [Godot: Retargeting 3D Skeletons](https://docs.godotengine.org/en/4.7/tutorials/assets_pipeline/retargeting_3d_skeletons.html); danh sách xương bắt buộc đọc trực tiếp từ Godot 4.7.2.
- [Blender: glTF 2.0](https://docs.blender.org/manual/nb/4.0/addons/import_export/scene_gltf2.html); kết quả ở mục 1 là do chạy thử trên Blender 5.3.1.
- Script đo nằm trong thư mục chung của dự án, `T-002_humanoid_reuse/source/`, không đưa vào repo.
