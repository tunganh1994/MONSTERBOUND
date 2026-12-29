# CLAUDE CODE HANDOFF — MILESTONE 0

> **Đã dùng xong, giữ làm lịch sử.** Bước này hoàn thành khi M0.1 đóng ngày 2026-12-27. Không gửi lại prompt này. Trạng thái hiện tại: [PROGRESS](../reports/PROGRESS.md).

Bạn là Lead Developer của MONSTERBOUND. Hãy đọc `CLAUDE.md` và toàn bộ tài liệu liên quan trước khi đề xuất công việc.

## Goal
Thực hiện M0: technical validation. Mục tiêu là giảm rủi ro kỹ thuật của HD-2D và multi-platform trước khi xây gameplay quy mô lớn.

## Step 1 — Inspect and plan only
Chưa viết code và chưa tạo project Godot ở bước này.

Hãy:
1. Kiểm tra cấu trúc repository và tài liệu.
2. Liệt kê điểm rõ ràng, điểm mâu thuẫn, giả định và câu hỏi cần Product Owner quyết định.
3. Đề xuất Godot stable version cụ thể, giải thích lý do và rủi ro nâng cấp.
4. So sánh renderer phù hợp cho Windows + Android; không chọn chỉ dựa trên chất lượng hình ảnh.
5. Đề xuất prototype HD-2D tối thiểu: 3D ground/environment, 2D sprite, camera, lighting, shadow, sorting.
6. Đề xuất cách xác nhận Android export và thiết bị thử nghiệm.
7. Đề xuất cấu trúc thư mục và test strategy tối thiểu.
8. Liệt kê file sẽ tạo/sửa, lệnh sẽ chạy, acceptance criteria và rủi ro.

## Constraints
- Không triển khai trước khi Product Owner duyệt kế hoạch.
- Không tạo hàng loạt hệ thống gameplay.
- Không thêm plugin/dependency nếu chưa nêu lợi ích và chi phí bảo trì.
- Không tự chốt các quyết định ảnh hưởng lớn đến kiến trúc.
- Không sao chép Pokémon IP.
- Không tuyên bố đã test nếu chưa chạy test.

## Expected response
Trả lời bằng tiếng Việt, có:
1. Executive summary.
2. Findings and open questions.
3. Recommended technical decisions.
4. Step-by-step implementation plan.
5. Files to create/change.
6. Commands and tests.
7. Risks and acceptance criteria.
8. Decisions requiring Product Owner approval.

Dừng lại sau khi trình bày kế hoạch và chờ phê duyệt.
