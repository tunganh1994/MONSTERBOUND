---
task_id: T-003
status: done
cited_decisions: [G1, G10, G13, G14, G16, G18, G20, G21, G22, G23, C1, C2, C4, C7, C8, C10, C14, C16, C17, C18]
needs_approval: true
reviewed_commit: 17a9306
---

> **Cập nhật 2026-12-29:** các mục "chưa sửa", "cần quyết định sau" và `MISSING_CONTEXT` bên dưới đã được trả lời: dáng 2,5 đầu và cỡ 27% (G25), ảnh ban đầu do ChatGPT dựng (C19), ngừng nhân vật 3D và dừng T-001, T-002 (G29).

## Đã được Product Owner chốt (2026-12-28)
Vai trò (C17), trạng thái (C18), Hybrid (2D + 3D) và ưu tiên 2D Sprite Animation (G23), giữ nguyên Visual Style Guide.

## Phản biện quy trình
Vai trò tách bạch tốt. Các lỗ hổng dưới đây được bịt bằng **đề xuất của Claude** trong [WORKFLOW](../../WORKFLOW.md#asset-pipeline):

| Lỗ hổng | Đề xuất |
|---|---|
| Product Owner merge pull request có thể bị hiểu là duyệt hình (C10) | Merge file trong `review/` chỉ là đưa vào repo, không phải duyệt mỹ thuật |
| Lỗi import lộ ra sau khi đã duyệt | Import thử vào Godot nằm trong bước review |
| Vòng sửa không có giới hạn | Tối đa 2 vòng rồi báo Product Owner |
| Sửa một khung có thể làm hỏng khung khác | Ô không bị nêu lỗi phải giữ nguyên từng pixel |
| Chưa có đường lùi sau REVIEW_PASSED và APPROVED | Quay về REVISION_REQUIRED, hoặc làm phiên bản mới |
| Bảng trạng thái mới lệch với `metadata.json` | Trạng thái chi tiết chỉ nằm trong `task.md`; metadata giữ 5 giá trị cũ, có bảng quy đổi |

Tiêu chí kỹ thuật và hai mẫu nằm chung trong [ASSET_TASK_TEMPLATE.md](../ASSET_TASK_TEMPLATE.md).

## Xung đột với tài liệu hiện có
- **Đã cập nhật:** AGENTS.md, CLAUDE.md (từng cấm sprite 2D), WORKFLOW, quy ước tên, Register, Matrix, ADR-0010 và 0011, GDD, TDD, Vision.
- **Chưa sửa vì có lệnh giữ nguyên:** Style Guide mục 2 và 4.3 ghi nhân vật là model 3D.
- **Cần Product Owner quyết định sau:** G16 chờ "nhân vật chính 3D" mới đo điện thoại; G14 và TDD 7.1 đòi xoay mượt, sprite 4 hướng không làm được; T-001 và T-002 có dừng hẳn không.

## MISSING_CONTEXT
- Dáng Aris 2,5 đầu và cỡ 27% màn hình ([PR 9](https://github.com/tunganh1994/MONSTERBOUND/pull/9)) có thành chính thức không. Hiện vẫn áp dụng 4–5 đầu (STYLE-03) và 15% (G13).
- Chưa có số token gốc của Claude để so sánh.

## Đề xuất task thử nghiệm
**Bụi chân khi đi bộ:** một hiệu ứng 6 khung, 1 hàng, không lặp. Nhỏ, không phụ thuộc dáng Aris. Nó thử được đặc tả, review, sửa từng khung và tích hợp, nhưng **không** thử được việc giữ mặt nhân vật giữa các khung; việc đó để cho task thứ hai, Aris đi sang phải.

Cách đo: một phiên Claude riêng cho mỗi vòng review, ghi token từ `/usage` nếu có, số vòng, số khung phải sửa. Task thứ hai làm cùng cách để so sánh. Kết luận "giảm token" chỉ có khi có số gốc.
