# ADR-0002: Chọn renderer bằng prototype trên máy thật

- Status: Proposed (cách so sánh đã duyệt 2026-12-27; renderer cuối cùng chờ prototype)
- Date: 2026-12-26
- Decision owners: Product Owner

## Context
HD-2D cần depth of field, ánh sáng và bóng, nhưng phải chạy được trên Android. Chưa có số đo nào. Phong cách: [ADR-0009](0009-clean-line-art-direction.md); nhân vật là model 3D theo [ADR-0010](0010-3d-cel-shaded-characters.md).

## Options considered
1. Mobile: có depth of field, không có SSAO
2. Compatibility: chạy trên nhiều máy nhất, không có depth of field
3. Forward+: đủ tính năng, tối ưu kém trên Android

## Decision
Chưa chốt renderer. Thử Mobile trước, Compatibility là dự phòng, dùng cùng một cảnh trên Windows và Android. Không mặc định Mobile là lựa chọn cuối cùng. Với Compatibility, thử thêm DOF tự làm bằng shader.

**Phạm vi của kết quả (bổ sung 2026-12-27, theo ADR-0008):** M0.2 chỉ đo trên Windows và Android, nên chỉ chọn được renderer cho hai nền tảng này. Renderer trên iOS phải được xác nhận trên iPhone và iPad thật, và có thể khác nếu số đo yêu cầu. Trên iOS, Mobile chạy bằng Metal, còn Compatibility dùng OpenGL ES mà Apple đã đánh dấu là lỗi thời (deprecated).

## Rationale
Mobile là renderer duy nhất có depth of field mà tài liệu Godot khuyên dùng trên điện thoại.

## Consequences
- Positive: Quyết định dựa trên số đo.
- Negative: Phải dựng và đo hai cấu hình.
- Risks: Máy thử quá mạnh sẽ cho kết quả lạc quan.
- Follow-up work: Cập nhật ADR này bằng kết quả đo rồi mới chuyển sang Accepted.

## Validation
Dùng bài đo trong `docs/planning/M0.2_IMPLEMENTATION_PLAN.md`: hai renderer, ba mức DOF, hai cấu hình ánh sáng. Kết quả trên Redmi K100 Pro Max chưa đại diện cho máy tầm trung.
