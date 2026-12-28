---
task_id: T-002
status: done
cited_decisions: [G1, G10, G16, G19, G20, G21, G22, C2, C7, C10, C14, C15, C16]
needs_approval: true
reviewed_commit: 9aee1e3
---

## Đề xuất
Chọn **Kịch bản 2 — Cân bằng (Hybrid, khớp G22)**: Antigravity sản xuất 2D/texture/material inputs/spec/QA, thuê **Artist 3D (Blender, 0 USD)** dựng sạch **Aris (#1)** theo [`skeleton_contract.md`](skeleton_contract.md) (`HUM27` v1) đồng thời tách ra **Base Humanoid Template (`CHAR_HUMANOID_BASE_v01.blend`)** để tái sử dụng cho nhân vật #2..#10. Chi tiết đầy đủ ở [`art_cost_analysis.md`](art_cost_analysis.md).

| Nhân vật (Art Production) | Kịch bản 1: Tiết kiệm (AI base + retopo) | Kịch bản 2: Cân bằng *(Khuyến nghị)* | Kịch bản 3: Chất lượng cao |
|---|---|---|---|
| **#1 Aris** *(kèm Base Kit)* | Artist ~250–500 USD (16–28h); Meshy 20 USD; AI 2D: 8 lượt *(đã đo)* | Artist ~700–1.200 USD (35–50h); Phần mềm 0 USD; AI 2D: 8 lượt *(đã đo)* | Artist ~1.600–3.000 USD VN (quốc tế 2.000–7.500 USD); Phần mềm 0 USD |
| **#2 Nhân vật 2** | Artist ~200–380 USD (14–22h); Meshy 0–20 USD; AI 2D: ~6–10 lượt | Artist ~450–750 USD (22–32h); Phần mềm 0 USD; AI 2D: ~6–10 lượt | Artist ~1.100–2.000 USD (32–48h); Phần mềm 0 USD |
| **#5 Nhân vật 5** | Artist ~160–300 USD (10–18h); Meshy 0–20 USD; AI 2D: ~6–8 lượt | Artist ~320–550 USD (16–24h); Phần mềm 0 USD; AI 2D: ~6–8 lượt | Artist ~850–1.500 USD (24–36h); Phần mềm 0 USD |
| **#10 Nhân vật 10** | Artist ~140–260 USD (9–15h); Meshy 0–20 USD; AI 2D: ~6–8 lượt | Artist ~260–450 USD (13–20h); Phần mềm 0 USD; AI 2D: ~6–8 lượt | Artist ~750–1.300 USD (20–30h); Phần mềm 0 USD |

- **Tách 5 loại chi phí (không quy đổi sang token):** (1) Token AI: thuộc gói thuê bao sẵn có, 0 USD API thêm (`C7`), không đo được số token chính xác; (2) Credit tạo hình: 2D đã đo **8 lượt** cho 6 ảnh Aris `G20` (0 USD thêm), Meshy Pro 20 credits/lượt 3D; (3) Phần mềm: Blender 0 USD, Meshy Pro 20 USD/tháng, Tripo Pro 240 USD/năm; (4) Artist 3D VN: 15–25 USD/giờ, senior 30–45 USD/giờ (xem 2026-12-28); (5) Lao động: Antigravity ~0,5–1h/nhân vật, Artist giảm 35–55% từ #1 sang #5–#10 nhờ Base Kit.
- **Đối chiếu PART B (`claude_report.md` & `skeleton_contract.md`):** Hoàn toàn tương thích — ủng hộ mục tiêu 12k/8k tam giác, tối đa 3 mesh/2 material, texture chỉ màu gốc không vẽ sẵn bóng, bàn giao bản xám đã rig trước khi làm texture, và tách lớp dáng tay tránh túi khỏi clip `walk`/`idle` gốc.
- **Template cần chuẩn hóa trên Aris (#1):** `CHAR_HUMANOID_BASE_v01.blend` (body 4–5 đầu + `HUM27` + weight chuẩn), `FACE_EXPRESSION_UV_TEMPLATE.png`, và `CHARACTER_3D_HANDOFF_SPEC.md`. Chỉ đầu tư Aris #1 và đo máy thật (`G16`) trước khi nhân rộng (`R2`).

## Lý do (kèm ID quyết định)
- Antigravity không có công cụ 3D trong VM (`Đã đo`, T-001) nên không tự làm 3D kém chất lượng (`C14`, `G10`).
- Dựng sạch Aris #1 trong Blender tạo khuôn topology/UV/weight bền vững hơn vá lưới AI, giúp giảm ~45–55% chi phí cho nhân vật #5–#10 mà vẫn giữ được chuyển động `G19` và thẩm mỹ `G1`/`G20`.
- Tránh mua gói năm 240 USD khi chưa chứng minh giá trị (`C7`, `G22`).

## Rủi ro
- Đơn giá artist mới là ước tính từ sàn Upwork VN (`2026-12-28`), chưa có báo giá khoán thực tế cho phong cách Anime Cel-Shading + Godot GLB.
- Lưới AI-3D (Kịch bản 1) thường cần dọn gần bằng dựng mới; NPC mặc váy dài/áo choàng hoặc ngoài khung 4–5 đầu không dùng nguyên Base Kit được (`skeleton_contract.md` mục 2).
- Hạn mức tạo ảnh 2D gói thuê bao chưa đo ở quy mô >10 nhân vật liên tiếp.

## Câu hỏi còn mở
1. PO có duyệt yêu cầu artist bàn giao kèm `CHAR_HUMANOID_BASE_v01.blend` ngay trong gói thuê Aris (#1) để tối ưu chi phí cho các nhân vật sau không?
2. PO muốn xin báo giá khoán từ 2–3 artist 3D VN theo [`skeleton_contract.md`](skeleton_contract.md) ngay sau khi chốt T-002 chứ?
