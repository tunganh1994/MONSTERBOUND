---
task_id: T-002
status: done
cited_decisions: [G4, G8, G10, G13, G16, G19, G21, G22, C14, C16]
needs_approval: true
reviewed_commit: f5df8fb
---

## Đề xuất
**Tái sử dụng được** bộ 27 xương, idle và walk cho nhân vật cao 4 đến 5 đầu, nếu artist theo [Skeleton Contract](skeleton_contract.md) và code đọc số đo riêng của từng nhân vật. Chép nguyên animation sang người 5 đầu thì không dùng được. Số liệu: [technical_findings.md](technical_findings.md).

| Câu hỏi | Kết luận |
|---|---|
| 1. Bộ 27 xương | Đúng tên và cha con như T-001. Trục xương nghỉ đều bằng 0; đổi trục làm khớp chân lệch tới 85% chiều cao |
| 2. Người 4 và 5 đầu | Dùng chung được trong mô phỏng bằng số. Chưa thử trên lưới thật |
| 3. Hông, trượt chân | Chép nguyên: chân lún khoảng 11% chiều cao. Có bù tỉ lệ: không lún khi đứng, không trượt. Clip không có root motion |
| 4. Xương phụ kiện weight 0 | An toàn, nên giữ đủ 27. Không được để đỉnh lưới có tổng weight bằng 0 |
| 5. Retarget | Dùng chung clip theo tên xương và `motion_scale`. Chưa cần công cụ humanoid của Godot |
| 6. Shader | Ban ngày dùng được. Ban đêm chưa: ánh trăng không đổi màu nhân vật, mỗi đèn làm nhân vật sáng thêm tới mức cháy trắng |
| 7. Ngân sách | Aris 12.000 tam giác (tối đa 15.000), NPC 8.000 (tối đa 10.000), texture 1024. **Giả định**, chưa đo trên điện thoại |
| 8. Benchmark | 9 hạng mục, chạy khi có model được duyệt (G16) |

## Lý do (kèm ID quyết định)
- Giữ được chuyển động đã duyệt (G19) và hướng Hybrid (G21, G22) mà không thêm xương.
- Lỗi shader và code di chuyển thuộc phần Claude (C16), không phải yêu cầu với artist.

## Rủi ro
1. **Lỗi trong code di chuyển hiện tại:** lặp lại 7 tình huống khoảng 2 phút thì chân biến dạng, kể cả với Aris. Video đã duyệt dài 26 giây nên không thấy. Thử đặt lại tư thế xương mỗi khung hình thì chạy 10 phút không lỗi. Chưa sửa vào mã nguồn.
2. Clip walk và idle có tay phải dang thêm khoảng 10 độ để tránh túi của Aris. Nhân vật không đeo túi sẽ lệch tay.
3. Bộ xương không có vai, cổ, bàn tay, ngón tay, mặt. Cầm nắm và cận cảnh sẽ bị giới hạn.
4. Lưới ở vai, hông và gối chỉ kiểm tra được khi có model thật.

## Câu hỏi còn mở
1. Duyệt Skeleton Contract làm yêu cầu kỹ thuật cho artist?
2. Cho Claude sửa lỗi chân và shader ban đêm trong một task riêng, trước khi đưa model mới vào prototype?
