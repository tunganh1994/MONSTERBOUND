# T-002: Tái sử dụng nhân vật humanoid (Hybrid)

- Trạng thái: **DỪNG** từ 2026-12-29 (G29: không dùng nhân vật 3D). Giữ làm lịch sử
- Trạng thái trước khi dừng: chờ Product Owner
- Người ghi hiện tại: Claude (PART B)
- Lượt đã dùng: ChatGPT 0/2, Antigravity 1/2

## Mục tiêu và tiêu chí đạt
Biết Aris có làm được mẫu gốc cho các nhân vật humanoid tiếp theo không, trước khi quyết định thuê artist.

- [x] PART B, phần kỹ thuật: [báo cáo](claude_report.md), [Skeleton Contract đề xuất](skeleton_contract.md), [số liệu, ngân sách và benchmark](technical_findings.md).
- [x] PART A, phần sản xuất hình ảnh, do Antigravity làm: [báo cáo](antigravity_report.md), [phân tích chi phí](art_cost_analysis.md).

## Ngoài phạm vi
Tạo model, sửa skeleton, sửa asset, gameplay, thuê artist, mua công cụ.

## Tổng hợp
**Khớp nhau:** Kịch bản 2 – Hybrid (G22), Skeleton Contract, ngân sách tam giác và texture, tối đa 3 mesh và 2 material, bản xám đã gắn xương trước khi làm texture, đo Aris trên điện thoại trước khi làm nhân vật thứ hai.

**Tạm hoãn yêu cầu cho artist:** Product Owner chọn thử Scenario miễn phí trước vì chi phí artist quá lớn. Skeleton Contract vẫn áp dụng cho model từ mọi nguồn.

**Nếu sau này thuê artist, cần chốt trước:**

1. **Animation chưa có người làm và chưa có chi phí.** PART A chỉ tính model, UV, texture và weight, và ghi Claude tách dáng tay tránh túi khỏi clip. Theo C14, Claude không sửa animation asset. Đề xuất: artist giao kèm idle và walk đúng mục 4 của contract, báo giá thành dòng riêng; Product Owner duyệt lại chuyển động (G19).
2. **NPC phụ chỉ có ảnh trước và sau** (PART A, PART D mục 5) trái với Style Guide 4.1, nơi yêu cầu đủ 6 ảnh cho mọi nhân vật. Giữ quy tắc hiện tại cho đến khi Product Owner quyết định khác.
3. **Chi phí là ước tính.** T-001 ghi Aris 5–8 ngày, khoảng 550–1.350 USD; PART A giữ 5–8 ngày, 700–1.200 USD nhưng thêm Base Humanoid Template. Báo giá phải ghi riêng template, animation, số vòng sửa, LOD1 và chuyển giao bản quyền.
4. **File xương mẫu cho artist chưa được tạo** (contract mục 6.1), cần Product Owner cho phép.

## Quyết định của Product Owner
- 2026-12-28 (14:26): "Tôi đã nhận báo cáo T-002 PART A và đồng ý định hướng Kịch bản 2 – Hybrid." Kèm theo: "Chưa thuê Artist, chưa mua công cụ, chưa tạo asset mới. Dừng và chờ PO duyệt." Ghi thành G22.
- 2026-12-28 (15:06): Product Owner merge pull request 4. Skeleton Contract thành yêu cầu kỹ thuật cho artist. Ngân sách vẫn là giả định cho đến khi đo.
- 2026-12-28 (15:36): Product Owner merge pull request 6 (PART A). Chưa phải lời duyệt thuê artist hoặc chi tiền.
- 2026-12-28 (15:52): "tôi ko muốn mất chi phí quá lớn như kia".
- 2026-12-28 (15:55), thẻ "Chọn cách làm model 3D Aris với chi phí thấp?": "Thử Scenario miễn phí trước". Theo thẻ: Antigravity hoặc Product Owner tạo thử từ ảnh đã duyệt; nếu đạt thì Claude chỉnh và gắn xương trong Blender, là ngoại lệ của C14 cho riêng Aris; hỏi lại trước khi trả tiền.
