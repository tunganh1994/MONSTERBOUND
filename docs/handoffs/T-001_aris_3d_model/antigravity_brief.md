# T-001: Phiếu giao khảo sát cho Antigravity

Đây là **khảo sát năng lực**, không phải sản xuất. Đầu ra duy nhất là `antigravity_report.md` trong thư mục này. Product Owner đã giao việc ngày 2026-12-28 (xem [task.md](task.md), G21).

## Đọc trước
1. [AGENTS.md](../../../AGENTS.md), nhất là mục "Roles and boundaries".
2. [Visual Style Guide](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md), nhất là mục 4.3.
3. Toàn bộ thư mục này, [ADR-0010](../../decisions/ADR/0010-3d-cel-shaded-characters.md) và [TDD](../../technical/TDD.md) mục 7.1.
4. 6 ảnh Aris trong [`approved/`](../../../assets/art/characters/region_01/CHAR-001_ARIS/approved/).

## Hướng đã chọn: Hybrid
- AI hỗ trợ tạo hình hoặc model ban đầu nếu phù hợp.
- Artist hoặc chuyên gia 3D kiểm soát topology, geometry và deformation.
- Claude Code tích hợp Godot, làm shader và kiểm thử kỹ thuật.

## Cần báo cáo
1. Công cụ thực sự dùng được để tạo và chỉnh sửa model 3D, kèm phiên bản.
2. Khả năng làm topology, UV, texture, rig 27 xương và xuất GLB.
3. Khả năng tạo hoặc chỉnh sửa animation.
4. Khả năng giữ nguyên thiết kế theo 6 ảnh.
5. Công đoạn tự làm được và công đoạn cần artist.
6. Ước tính thời gian, chi phí công cụ và chi phí nhân lực. Ghi nguồn và ngày xem giá.
7. Một pipeline Hybrid cụ thể: từng bước, ai làm, file bàn giao, tiêu chí đạt.

Với mục 1 đến 4, mỗi khả năng dùng đúng một nhãn:

- **Đã kiểm chứng:** ghi lệnh hoặc cách kiểm tra và kết quả.
- **Chưa kiểm chứng:** ghi vì sao.
- **Không làm được.**

Nếu không làm được topology, rigging hoặc animation đạt chuẩn thì phải nói rõ. Không tuyên bố có khả năng khi chưa kiểm chứng. Để kiểm chứng, chỉ kiểm tra công cụ có sẵn; không tạo model Aris, kể cả bản nháp, và không cài thêm công cụ.

## Giới hạn
Chưa tạo model mới, chưa mua công cụ trả phí, chưa thuê artist. Không thay đổi bộ 27 xương, asset Aris hiện tại hoặc gameplay. Không tự quyết định chi phí.

## Thông số bộ xương
Đọc từ file GLB của model tạm. Đơn vị là đơn vị model, hông cao 0,42; Godot phóng to khi dùng. Trục Y hướng lên.

| Phần | Xương (cha → con) |
|---|---|
| Thân | `root` → `hips` → `spine` → `chest` → `head` |
| Chân phải | `hips` → `thigh_r` → `shin_r` → `foot_r` → `toe_r` |
| Chân trái | `hips` → `thigh_l` → `shin_l` → `foot_l` → `toe_l` |
| Tay phải | `chest` → `arm_r` → `fore_r` |
| Tay trái | `chest` → `arm_l` → `fore_l` |
| Phụ kiện | `hips` → `bag`; `head` → `hair`; `hips` → `coat_f`; `hips` → `coat_b` |
| Đuôi khăn 1 | `chest` → `sa1` → `sa2` → `sa3` |
| Đuôi khăn 2 | `chest` → `sb1` → `sb2` → `sb3` |

- Animation: `idle` 3,0 giây và `walk` 0,60 giây, lặp lại.
- Bộ xương không có xương vai, cổ, bàn tay, ngón tay hoặc mặt. Báo cáo cần nêu điều này ảnh hưởng gì tới model, nhưng không tự thêm xương.
- **Giả định:** "không thay đổi bộ 27 xương" là giữ nguyên số lượng, tên và quan hệ cha con. Vị trí khớp có thể chỉnh cho vừa cơ thể Aris.

## Cách nộp
1. Tạo nhánh riêng từ `claude/project-thread-g454ap`.
2. Chỉ thêm `antigravity_report.md`, theo mẫu frontmatter trong [COLLAB_TASK_TEMPLATE.md](../COLLAB_TASK_TEMPLATE.md), tối đa 40 dòng.
3. Mở pull request vào `claude/project-thread-g454ap`. Không tự merge. Commit kết thúc bằng `Agent: Antigravity`.
