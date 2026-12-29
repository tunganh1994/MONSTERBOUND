# ADR-0011: Đồ họa Hybrid, ưu tiên 2D Sprite Animation

- Status: Accepted khi Product Owner merge pull request chứa file này. Hiệu năng và chất lượng chuyển động: Prototype Required
- Date: 2026-12-28
- Decision owners: Product Owner
- Thay thế: phần "model 3D" của nhân vật và sinh vật trong [ADR-0010](0010-3d-cel-shaded-characters.md), với asset làm mới.

## Context
Product Owner thấy cách làm 27 xương quá tốn công và token cho khoảng 100 nhân vật, và đã yêu cầu thử nghiệm ARIS-2D-001. Ngày 2026-12-28 Product Owner chốt: "Mô hình đồ họa: Hybrid (2D + 3D)", "Animation: Ưu tiên 2D Sprite Animation", "Visual Style: Giữ nguyên hoàn toàn" Visual Style Guide.

## Decision
- Môi trường là 3D cel shading. Nhân vật và sinh vật làm mới ưu tiên 2D Sprite Animation, hiển thị trong cảnh 3D.
- Outline, màu, tỉ lệ nhân vật và camera giữ theo Visual Style Guide và G13.
- Phần 3D đã có (Aris 3D, bộ 27 xương, chuyển động G19) được giữ, không xóa và không làm tiếp nếu Product Owner chưa yêu cầu.

*Cập nhật 2026-12-29 (G29): Product Owner quyết định không dùng nhân vật 3D nữa. Từ nay nhân vật và sinh vật là 2D, không còn là "ưu tiên". Phần 3D đã có chỉ giữ làm lịch sử. Nhân vật đổi hướng bằng cách chuyển giữa 4 hướng vẽ. Môi trường và đồ vật vẫn là 3D.*

Hai điểm là **cách đọc của Claude**, Product Owner chưa nói nguyên văn: "Hybrid" nghĩa là môi trường 3D kết hợp nhân vật 2D (dựa trên ARIS-2D-001), và phần 3D đã có thì tạm dừng.

## Consequences
- Positive: Không cần rig và gắn xương cho từng nhân vật.
- Negative: Mỗi động tác phải làm cho từng hướng. Camera không xoay tự do. Bốn hướng không xoay mượt như G14 và TDD 7.1 yêu cầu.
- Risks: Mẫu đi bộ 2D đầu tiên từng bị từ chối vì hướng nhìn và trượt chân. Giữ mặt và trang phục giống nhau giữa các khung là điểm khó nhất. Bộ nhớ texture tăng theo số nhân vật.
- *Cập nhật 2026-12-29 (G25): Style Guide đã sửa theo ADR này; tỉ lệ nhân vật và camera theo G25 thay cho G13. Đoạn dưới chỉ còn để tra cứu.*
- Chưa giải quyết lúc viết: Style Guide mục 2 và 4.3 vẫn ghi nhân vật là model 3D. Theo yêu cầu, file đó không được sửa. Về kỹ thuật dựng hình thì theo ADR này; về phong cách thì theo Style Guide.

## Validation
- Một asset sprite đi hết quy trình trong [WORKFLOW](../../WORKFLOW.md#asset-pipeline).
- Video 7 tình huống ở TDD 7.1, do Product Owner đánh giá.
- Đo trên Redmi K100 Pro Max.
