---
task_id: T-001
status: done
cited_decisions: [G1, G10, G16, G19, G20, G21, C2, C7, C10, C14, C15, C16]
needs_approval: true
reviewed_commit: cb393b2
---

## Đề xuất
Áp dụng **Pipeline Hybrid (G21)** với Artist 3D dựng/retopo + rig 27 xương trong Blender (0 USD), tùy chọn tạo base mesh AI để tham khảo khối; Antigravity phụ trách 2D/texture/material inputs/spec/QA/registry, còn Claude Code tích hợp Godot và shader (`C14`, `C16`).

| Mục khảo sát | Nhãn | Kết quả kiểm chứng / Ghi chú |
|---|---|---|
| 1. Công cụ 3D sẵn có | **Đã kiểm chứng** (`command -v`, `python3 -c`) | Không có `blender`, `godot`, `assimp`, `gltf-transform`, `meshlab`, `fbx2gltf`, `bpy`, `trimesh`, `pygltflib`, `numpy`. Chỉ có `Python 3.12.16`, `Node v22.23.5`, `Pillow 13.0.0`, `generate_image` (2D). |
| 2. Topology, UV, texture, rig 27 xương, GLB | **Không làm được** (3D) / **Đã kiểm chứng** (2D texture) | Không dựng/chỉnh topology, UV 3D, weight 27 xương hay xuất GLB đạt Style Guide 4.3 trong môi trường hiện tại. Tự làm tốt 2D/texture/palette/thông số vật liệu (`G20`). |
| 3. Tạo / chỉnh animation | **Không làm được** | Thiếu công cụ DCC 3D để tạo hoặc chỉnh keyframe `idle` (3,0s) / `walk` (0,60s) và kiểm tra biến dạng. |
| 4. Giữ thiết kế theo 6 ảnh | **Chưa kiểm chứng** (3D) / **Đã kiểm chứng** (2D) | Bản 2D đã khớp (`G20`); chưa thử 3D vì không tạo model/cài công cụ. AI-to-3D thường lệch chi tiết nhỏ (5 ngón tay, khóa, miếng vá gối, túi đóng kín). |

- **Ảnh hưởng của bộ 27 xương cố định:** thiếu vai → cần topology vai gọn & weight mềm `chest`/`arm`; thiếu cổ → khăn quàng che khớp xoay `chest → head`; thiếu bàn tay/ngón → tay giữ dáng tự nhiên cố định, không cầm nắm ngón; thiếu xương mặt → biểu cảm dùng đổi texture UV phẳng (đúng Style Guide 4.3).
- **Tự làm vs cần Artist:** Antigravity làm 2D chuẩn, texture/palette/material inputs, gói spec, soát đối chiếu 2D–3D, metadata/registry/PR. Artist 3D làm topology sạch (~8k–15k tam giác tối ưu mobile thay vì 64k), UV, weight đúng 27 xương, xuất `.blend` + `.glb`.
- **Chi phí & thời gian (xem 2026-12-28):** Blender `0 USD`; tùy chọn base AI: [Meshy Pro 20 USD/tháng](https://www.meshy.ai/pricing) (trả tháng, quyền thương mại) hoặc [Tripo Pro 20 USD/tháng](https://www.tripo3d.ai/pricing) (trả năm 240 USD; bản Free cấm thương mại). Artist 3D VN trên [Upwork](https://www.upwork.com/hire/3d-freelancers/vn/) `15–25 USD/giờ` (senior `30–45 USD/giờ`, [UpworkMRR](https://www.upworkmrr.com/skills/3D%20Animation/vietnam)): dựng mới + rig 27 xương ~5–8 ngày (`~550–1.350 USD`); retopo/rig từ base AI ~2–4 ngày (`~250–700 USD`, cần báo giá thực tế).

| Bước Hybrid | Ai làm | File bàn giao | Tiêu chí đạt |
|---|---|---|---|
| 1. Gói spec | Antigravity | 6 ảnh `approved/` + bảng màu + spec 27 xương | Đủ 4 góc, bảng màu, đủ 27 tên xương & cha–con |
| 2. Base mesh (tùy chọn) | PO / công cụ AI-3D | `CHAR-001_ARIS_base_v01.glb` (`review/`) | Silhouette bám 4 góc, không lỗi khối nặng |
| 3. Retopo, UV, Rig 27 xương | Artist 3D | `CHAR-001_ARIS_model_v01.glb` + `.blend` (`review/`) | Khớp 6 ảnh `G20`, đúng 27 xương & `idle`/`walk`, túi kín |
| 4. Duyệt & Tích hợp | Antigravity + PO → Claude | Duyệt sang `approved/` → Godot + shader (`C16`) | PO duyệt mỹ thuật (`C15`) + đạt 7 tình huống `TDD 7.1` & đo máy (`G16`) |

## Lý do (kèm ID quyết định)
- Trung thực giới hạn công cụ, không giao model kém chất lượng (`C14`, `G10`); giữ nguyên 27 xương bảo toàn chuyển động `G19`; Artist đảm bảo lưới gọn cho điện thoại (`G16`) và thẩm mỹ `G1`/`G20`; chỉ tốn phí khi PO duyệt (`C7`, `G21`).

## Rủi ro
- Base mesh AI thường có lưới rối, công retopo có thể gần bằng dựng mới; thiếu xương mặt/ngón giới hạn cảnh cận; giá sàn quốc tế có thể khác tuyển trực tiếp ở VN; giá/điều khoản công cụ AI có thể thay đổi trước khi mua.

## Câu hỏi còn mở
1. Cho M0.2, PO muốn thuê artist dựng thẳng từ 6 ảnh `G20` (bỏ bước 2) hay chi 20 USD thử Meshy Pro 1 tháng làm base mesh trước?
2. Ngân sách trần PO dự kiến cho model 3D Aris đầu tiên là bao nhiêu (`C7`)?
