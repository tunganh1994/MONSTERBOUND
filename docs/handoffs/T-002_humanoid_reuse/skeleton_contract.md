# Skeleton Contract: `HUM27` v1

- **Không còn áp dụng** từ 2026-12-29 (G29: không dùng nhân vật 3D). Giữ làm lịch sử
- Trạng thái trước đó: **Approved** làm yêu cầu kỹ thuật, 2026-12-28 (Product Owner merge pull request 4)
- Áp dụng: nhân vật dáng người cao 4 đến 5 đầu, bắt đầu từ Aris (CHAR-001). Không áp dụng cho sinh vật.
- Nguồn: đọc trực tiếp file GLB của bản Aris thử ngày 2026-12-28 (chỉ để tham khảo, chưa duyệt ngoại hình). Bộ xương trong tài liệu này không thay đổi gì so với bản đó.

## 1. Phần cố định
Tên, số lượng và quan hệ cha con của 27 xương. Vị trí khớp nghỉ của Aris, đơn vị model, tính từ mặt đất:

| Xương | Cha | X | Y | Z |
|---|---|---|---|---|
| `root` | không | 0 | 0 | 0 |
| `hips` | `root` | 0 | 0,420 | 0 |
| `spine` | `hips` | 0 | 0,500 | 0 |
| `chest` | `spine` | 0 | 0,570 | 0 |
| `head` | `chest` | 0 | 0,715 | -0,005 |
| `thigh_r` / `thigh_l` | `hips` | ∓0,060 | 0,405 | 0 |
| `shin_r` / `shin_l` | `thigh_*` | ∓0,060 | 0,240 | 0 |
| `foot_r` / `foot_l` | `shin_*` | ∓0,060 | 0,075 | 0 |
| `toe_r` / `toe_l` | `foot_*` | ∓0,060 | 0,012 | 0,058 |
| `arm_r` / `arm_l` | `chest` | ∓0,084 | 0,632 | -0,004 |
| `fore_r` / `fore_l` | `arm_*` | ∓0,122 | 0,538 | -0,004 |
| `bag` | `hips` | -0,120 | 0,500 | -0,040 |
| `hair` | `head` | 0 | 0,800 | -0,090 |
| `sa1` → `sa2` → `sa3` | `chest` | -0,045 → -0,088 → -0,126 | 0,690 → 0,690 → 0,703 | -0,070 → -0,105 → -0,138 |
| `sb1` → `sb2` → `sb3` | `chest` | -0,040 → -0,074 → -0,108 | 0,680 → 0,655 → 0,612 | -0,072 → -0,104 → -0,130 |
| `coat_f` / `coat_b` | `hips` | 0 | 0,500 | 0,090 / -0,090 |

- Trong GLB: trục Y hướng lên, mặt nhìn về +Z, bên phải nhân vật (`_r`) ở phía -X.
- Mọi xương có rotation nghỉ bằng 0 và scale bằng 1. Trong Blender, cả 27 xương sẽ chỉ thẳng lên trên. Trông lạ nhưng đúng, **không được sửa hướng hoặc roll**.
- Aris cao 0,963 đơn vị tính cả tóc; Godot phóng to 2,38 lần.
- Code tìm xương theo tên, không theo thứ tự, vì Blender đổi thứ tự khi xuất.

## 2. Phần được thay đổi theo từng nhân vật
Chỉ vị trí khớp, để vừa cơ thể:

- Đùi và cẳng chân dài bằng nhau. Tối đa lệch 55:45, và phải thử lại trượt chân.
- Hông, gối và cổ chân cùng X và Z khi đứng nghỉ. Hai bên đối xứng.
- Đế giày chạm Y = 0. `root` ở gốc tọa độ, giữa hai bàn chân.
- Chân và thân nên dài ra cùng tỉ lệ. Nếu khác nhau, Claude phải bù riêng cho ngực (mục 5).
- Nhân vật ngoài khoảng 4 đến 5 đầu, mặc váy dài hoặc áo choàng: phải đánh giá riêng.

## 3. Weight
- Tối đa 4 xương mỗi đỉnh. Tổng weight mỗi đỉnh bằng 1. Không đỉnh nào có tổng bằng 0.
- `root` không có weight.
- Xương phụ kiện không dùng (`bag`, `hair`, `sa*`, `sb*`, `coat_*`) vẫn có trong file, weight 0, đặt ở vị trí tương ứng trên cơ thể mới.
- Phụ kiện khác có thể dùng lại các xương này, ví dụ vạt áo dài dùng `coat_f` và `coat_b`.

## 4. Animation
- `idle` 3,0 giây, `walk` 0,60 giây, khung đầu trùng khung cuối, đi tại chỗ. `root` không di chuyển; code đẩy nhân vật.
- Chỉ `hips` có position track. Clip hiện tại còn track ở `chest` để tạo nhịp thở; bản do artist xuất nên thay bằng rotation.
- Không có scale track.
- Walk của Aris: mỗi chân chạm đất 56% chu kỳ, từ 0,108 đơn vị phía trước đến 0,108 phía sau.
- Clip gốc nên đối xứng hai tay. Dáng tránh túi của Aris là lớp riêng.
- Dùng 60 khung hình mỗi giây trong Blender: 0,60 giây là đúng 36 khung.
- Làm clip mới phải được Product Owner duyệt lại chuyển động (G19).

## 5. Số đo Claude phải có cho mỗi nhân vật
Đang là hằng số của Aris trong code. Khi dùng cho nhân vật khác, tính từ bộ xương nghỉ:

| Số đo | Aris | Ví dụ 5 đầu, giãn đều dưới cổ | Cách tính |
|---|---|---|---|
| Chiều cao hông | 0,420 | 0,560 | Đọc từ xương |
| `motion_scale` | 1,00 | 1,33 | Chiều cao hông / 0,420 |
| Chiều dài chân | 0,330 | 0,440 | Đùi + cẳng chân |
| Tốc độ gốc của walk, đơn vị/giây | 0,643 | 0,857 | 0,643 × chiều dài chân / 0,330 |
| Gót so với cổ chân (Y, Z) | -0,075; -0,045 | -0,100; -0,060 | Theo cỡ bàn chân |

Nếu chân và thân giãn khác nhau, `motion_scale` làm sai độ dài ngực trong idle, nên phải bù riêng track của `chest`.

## 6. Điều kiện artist phải tuân thủ
1. Mở file xương mẫu bằng importer glTF với Bone Dir mặc định, không dựng lại xương. Không dùng Fortune hoặc Temperance. File mẫu chỉ có xương và hai clip này **chưa được tạo**; cần Product Owner cho phép trước khi giao việc cho artist.
2. Xuất GLB: tắt "Export Deformation Bones Only", giữ đủ 27 xương.
3. Áp dụng (apply) rotation và scale của armature và mesh. Tên armature giữ là `Armature`.
4. Bàn giao `.blend` và `.glb`, texture gốc, danh sách phần mềm và nguồn bên thứ ba, quyền sử dụng thương mại và chuyển giao bản quyền trong hợp đồng.
5. Topology biến dạng sạch ở vai, khuỷu, hông, gối, cổ chân; khăn che chỗ nối cổ; bàn tay giữ dáng tự nhiên.
6. Lưới kín ở các phần có viền. Normal mượt liên tục, không tách cạnh cứng, vì viền được đẩy ra theo normal. Phần cần cạnh cứng thì báo trước.
7. Tối đa 3 mesh: mặt, thân, phần không viền. Tối đa 2 material. Ngân sách ở [technical_findings.md](technical_findings.md#7-ngân-sách-đề-xuất).
8. Texture chỉ gồm màu gốc và nét vẽ bên trong. Không vẽ sẵn bóng đổ hoặc ánh sáng.
9. Biểu cảm mặt làm bằng đổi texture, đúng Style Guide 4.3.
10. Khớp 6 ảnh Aris đã duyệt (G20). Túi đóng kín.
11. Giao bản xám đã gắn xương để kiểm tra trước khi làm texture.

## 7. Kiểm tra khi nhận file
Claude chạy, đạt hết mới chuyển Product Owner xem. Duyệt mỹ thuật vẫn thuộc Product Owner (C15).

- [ ] Đủ 27 tên và đúng cha con; rotation nghỉ dưới 0,1 độ; scale bằng 1.
- [ ] Tổng weight mỗi đỉnh từ 0,999 đến 1,001; tối đa 4 xương.
- [ ] Clip gốc chạy trên file mới: bàn chân đứng yên lún không quá 0,5% chiều cao.
- [ ] 7 tình huống của TDD 7.1 ở 30, 60 và 120 FPS: chân trụ trượt không quá 0,5% chiều cao mỗi khung hình.
- [ ] Chạy liên tục 10 phút, độ dài xương lệch không quá 0,1%.
- [ ] Vai, khuỷu, hông, gối không gãy hoặc xuyên áo ở mọi khung của idle và walk.
- [ ] Số tam giác, mesh, material và texture trong ngân sách.
- [ ] Độ dài clip đúng 3,0 và 0,60 giây; điểm nối vòng lặp không giật.
