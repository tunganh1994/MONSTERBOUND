# COMBAT SPEC (tạm, cho bản demo)

- Trạng thái: **Proposed**. Product Owner chưa duyệt công thức hoặc con số nào ở đây. V6 và V7 vẫn mở.
- Mã: `scripts/domain/battle_rules.gd`, `battle.gd`, `battle_ai.gd`. Số liệu: `content/`.

## Lượt đấu
- Người chơi chọn một trong bốn việc: tấn công, thu phục, đổi sinh vật, bỏ chạy. Bỏ chạy luôn thành công.
- Tấn công: bên có tốc độ cao hơn ra đòn trước; bằng nhau thì ngẫu nhiên.
- Thu phục hỏng hoặc đổi sinh vật thì mất lượt, sinh vật hoang vẫn ra đòn.
- Sinh vật đang đấu gục mà đội còn con khác: chọn con thay, không mất lượt. Cả đội gục thì thua.
- Menu, AI và phần xử lý lượt cùng dùng một danh sách hành động hợp lệ.

## Sát thương
`sàn((uy lực × tấn công / phòng thủ × 0,3 + 2) × cùng hệ × chí mạng × khắc hệ × ngẫu nhiên)`, ít nhất 1.

- Cùng hệ 1,25. Chí mạng 6%, nhân 1,5. Ngẫu nhiên 0,85 đến 1,00.
- Mỗi chiêu có tỉ lệ trúng riêng.

## Bảng hệ (hàng đánh cột)

| | Lửa | Nước | Đá | Gió |
|---|---|---|---|---|
| Lửa | 0,5 | 0,5 | 1 | 2 |
| Nước | 2 | 0,5 | 2 | 1 |
| Đá | 1 | 1 | 0,5 | 2 |
| Gió | 1 | 2 | 0,5 | 1 |

Hệ thường (chỉ dùng cho chiêu) luôn là 1.

## Thu phục
`tỉ lệ loài × (0,25 + 0,75 × phần HP đã mất)`, từ 5% đến 100%. Màn hình hiện sẵn tỉ lệ này.
Đội đã đủ 6 con thì nút thu phục bị khóa và có lời giải thích. Đây là cách tạm cho V7.

## Đo thử
AI tự đấu bằng sinh vật khởi đầu: thắng 84% khi gặp tê tê, 87% khi gặp diệc. Người chơi thật có thể khác.
