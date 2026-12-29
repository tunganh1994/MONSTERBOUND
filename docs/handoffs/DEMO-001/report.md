# DEMO-001: Bản demo đầu tiên

- Trạng thái: chờ Product Owner chơi thử.
- Nguồn yêu cầu: Product Owner, 2026-12-28: "bắt tay vào làm demo được rồi đó", rồi chọn "Trọn vòng chơi, nội dung nhỏ".
- Người làm: Claude.

## Có gì
Một khu ven hồ, một giáo sư, một nhiệm vụ, ba bãi cỏ cao, ba loài sinh vật, trận đấu theo lượt, thu phục, đội hình tối đa 6 con, lưu và chơi tiếp. Tiếng Việt và tiếng Anh. Bàn phím, chuột và nút chạm.

## Chạy
- Trong Godot: mở `scenes/demo/demo_main.tscn` rồi chạy cảnh đó. Cảnh mặc định của project vẫn là prototype M0.2.
- Bản Windows: export preset `Windows Demo` (feature `demo` đổi cảnh mở đầu).
- Phím: WASD hoặc mũi tên để đi, E hoặc Space để nói chuyện, Q để mở đội hình.

## Tiêu chí

| Tiêu chí | Kết quả |
|---|---|
| Đi hết vòng: nhận nhiệm vụ, gặp sinh vật, thu phục, mở lại game, báo cáo | Đạt, test tự động qua cảnh thật |
| Lưu an toàn: ghi dở, file hỏng, file bản mới hơn | Đạt, test tự động |
| Trò chơi mới hỏi trước và giữ lại bản lưu cũ | Đạt, test tự động |
| Nút nằm trong màn hình ở 4:3, 16:10, 16:9, 19.5:9 | Đạt, test tự động; chưa thử trên máy thật |
| `scripts/domain` không dùng Node, file hoặc input | Đạt, test tự động |
| Chạy từ gói đã export | Đạt trên Linux, không màn hình |
| Chạy trên Windows, Android, iOS | **Chưa thử** |
| Hiệu năng | **Chưa đo** |

GUT: 48/48 test đạt (Linux, Godot 4.7.2).

## Bản 2 (2026-12-29)
Sửa theo góp ý của Product Owner: "các hoạt ảnh, hiệu ứng đi vào bụi xấu", "di chuyển còn hơi chậm và nặng nề", "NPC xấu quá".

- Tốc độ đi từ 2,35 lên 3,7 m/s, có tăng tốc ngắn và nhún nhẹ mỗi bước. Sải chân được kéo dài 1,3 lần để chân không chạy quá nhanh, nên bàn chân trượt nhẹ.
- Cỏ cao mới: lay theo gió, rẽ ra khi Aris đi qua rồi bật lại, che chân, rơi lá.
- Vào trận: cỏ rung mạnh, rồi màn hình chuyển bằng các vạt chéo.
- Khi nói chuyện, Aris bước sang bên để không che giáo sư. Giáo sư thở nhẹ.
- **Hình giáo sư chưa đổi.** Hình mới thuộc phần việc của Nexus và Antigravity (C17).

## Bản 3 (2026-12-29)
- Giáo sư Vance thay hình cũ, dùng nguyên hình mẫu trên tấm ảnh ChatGPT, tay cầm sách và đèn lồng: thở, tóc và áo đung đưa, chớp mắt, mấp máy miệng, đầu và tay cử động khi nói. File `professor.png` cũ giữ nguyên.
- `StandingFigure` dùng chung cho nhân vật đứng yên: thêm một file trong `tools/characters/figures/` rồi chạy `build_standing_figure.py`. Phần uốn hình chạy trên GPU, mỗi nhân vật một lệnh vẽ.
- Aris dùng bản xuất nét `aris_placeholder_sheet_v02.png` (G26): cùng 40 dáng đi của bản 2, lớn 1,5 lần, bộ nhớ GPU gần bằng bản cũ (41 MB). Cách dựng và các cách đã hỏng: [WALK_ANIMATION_GUIDE](../../art/WALK_ANIMATION_GUIDE.md). Sheet cũ giữ nguyên.
- GUT: 53/53 test đạt (Linux, Godot 4.7.2). Chưa đo hiệu năng, chưa chạy trên Windows và điện thoại.

## Hình tạm, chưa phải asset chính thức
- Aris: 40 khung hình tạm của ARIS-2D-001. Chưa có hướng trái thật.
- Giáo sư Vance: hình mẫu trên tấm tách lớp, chưa được duyệt làm asset.
- Ba sinh vật: ảnh đứng yên có từ prototype M0.2, tỉ lệ khác Aris mũm mĩm.
- Cây, đá, nhà, nước: hình khối dựng bằng code từ ARIS-2D-001.
- Chưa có âm thanh, hoạt ảnh sinh vật và hình cho giao diện.

Hình thật thuộc quy trình C18: Nexus viết đặc tả, Antigravity làm.

## Còn chờ Product Owner
- Công thức chiến đấu và cách xử lý khi đội đầy: [COMBAT_SPEC](../../design/COMBAT_SPEC.md) đang là bản tạm (V6, V7).
- Style Guide còn ghi 4–5 đầu (STYLE-03) và G13 còn ghi 15%, khác với G24.
