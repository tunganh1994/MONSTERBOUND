# ARIS-2D-001: Báo cáo kỹ thuật

- Trạng thái: chờ Product Owner đánh giá. Chưa asset nào được duyệt.
- Người làm: Claude, 2026-12-28. Nguồn yêu cầu: đặc tả ARIS-2D-001 của Product Owner.
- Không đổi: G1, ADR-0010, Aris 3D, Skeleton Contract, hệ gameplay. Không mua gì.

![Cảnh thử, nhân vật 15%](scene_15_percent.png)

## Kết quả theo tiêu chí

| Tiêu chí | Kết quả | Căn cứ |
|---|---|---|
| Bố cục, màu, camera giống ảnh mẫu | Đạt theo so sánh bằng mắt, chờ Product Owner | Vị trí cây, đá, đèn, hoa lấy từ toạ độ trong ảnh mẫu. Camera nhìn xuống 34° |
| Vật thể 3D độc lập | Đạt | Mỗi cây, đá, đèn, cụm hoa là một node |
| Giữ ngoại hình đã duyệt | Đạt ở mức hình tạm | Cắt từ ảnh front, three-quarter, side, back đã duyệt |
| Nhân vật khoảng 15% chiều cao | Đạt | Test tự động |
| Bốn hướng, đường chéo không nhanh hơn, dừng thì giữ hướng | Đạt | Test tự động |
| Va chạm với cây, đá, đèn; đi xuyên qua hoa | Đạt | Test tự động |
| Đi trước và sau cây, cạnh đá, qua hoa | Đạt | Ảnh và video |
| Đi 10–12 FPS, đứng yên 5–7 FPS | 10,6 FPS khi đi ngang; 12,3 FPS khi đi dọc; đứng yên 5 FPS | Tính từ tốc độ 2,0 m/s |
| Trượt chân | Khớp quãng đường khi đi 4 hướng, còn giới hạn bên dưới | Khung hình đổi theo quãng đường đã đi |

GUT: 13/13 test đạt, gồm 6 test cũ của M0.2. Đã chạy trên Linux bằng Vulkan phần mềm. **Chưa chạy trên Windows hoặc điện thoại, chưa đo hiệu năng.**

## Khác biệt so với đặc tả

- **Cỡ nhân vật:** ảnh mẫu vẽ Aris cao khoảng 27% màn hình, mục 2.4 ghi 15%. Mặc định là 15% (trùng G13); phím C xem cỡ 27%.
- **Aris đứng yên hướng xuống** quay đầu ba phần tư theo mục 4. Khi đi, đầu và mắt nhìn đúng hướng đi.

## Hạn chế

1. Mỗi hướng chỉ có 6 khung, nên giữa hai khung bàn chân đang trụ trôi tối đa khoảng 0,19 m (11% chiều cao nhân vật) rồi khớp lại. Đi chéo dùng hình bốn hướng nên chân lệch nhiều hơn.
2. Tốc độ 2,0 m/s do độ dài bước và 12 FPS quyết định. Muốn nhanh hơn thì cần bước dài hơn hoặc hoạt ảnh chạy riêng.
3. Trên renderer Compatibility màu cảnh bị nhạt. Bản thử này chỉ dùng renderer Mobile.
4. Sprite không nhận ánh sáng, chỉ tối đi khi vào bóng cây. Đêm và đèn chưa làm.
5. Tán cây có thể che kín nhân vật khi đi phía sau.
6. Sheet 4000×1920 không nén tốn khoảng 40 MB bộ nhớ GPU cho mỗi nhân vật, cần giảm hoặc nén trước khi có nhiều nhân vật.

## Khung hình còn thiếu để thành bản chính thức

Cả 40 khung hiện tại là hình tạm. Lỗi thấy được: sợi dây túi trong hình quay trái do code vẽ, tay bên xa là bản sao tối màu của tay gần, chân trong hình đi xuống và đi lên bị kéo giãn, nếp áo không đổi theo bước.

| Cần từ Antigravity | Số khung |
|---|---|
| Ảnh Aris nhìn từ bên trái (chưa có trong bộ đã duyệt) | 1 ảnh gốc |
| Đứng yên: xuống, lên, trái, phải | 4 × 4 = 16 |
| Đi: xuống, lên, trái, phải | 4 × 6 = 24 |

Quy cách: ô 400×480 px, nhân vật cao 408 px, đường chân ở y = 428, nền trong, cùng tỉ lệ ở mọi khung. Thứ tự bước: chân phải chạm đất, trụ, đẩy, rồi lặp lại với chân trái.

## Công sức cho 100 nhân vật

Số ảnh là phép tính. Nhận định về công sức là ước lượng từ một nhân vật duy nhất, chưa kiểm chứng.

| Cách làm | Ảnh hoặc model cho mỗi nhân vật | 100 nhân vật | Phần dùng chung |
|---|---|---|---|
| A. Vẽ đủ khung | 40 khung | 4.000 khung | Không có. Khó giữ mặt và áo giống nhau giữa các khung |
| B. Cắt ghép như bản thử này | 4–5 ảnh các hướng | 400–500 ảnh | Dáng đi, code ghép khung, controller. Phải cắt lớp riêng cho từng nhân vật |
| C. 3D với bộ 27 xương | 1 model, texture và bước gắn xương | 100 model | Toàn bộ hoạt ảnh. Hiện chưa có nguồn model đạt chất lượng với chi phí chấp nhận được (T-002) |

**Đề xuất:** cách B cho nhân vật chính và NPC đi lại; NPC đứng yên một chỗ chỉ cần 1–4 ảnh. Công cắt lớp sẽ giảm mạnh nếu Antigravity xuất mọi nhân vật cùng khung ảnh, cùng tư thế và cùng tỉ lệ như bộ Aris, vì toạ độ cắt gần như dùng lại được. Điểm này **chưa được thử**.

**Đánh đổi của 2D:** mỗi động tác mới (chạy, ném, bị đánh) phải làm lại cho từng hướng, camera không xoay được, và sinh vật có hình dáng khác người cần cách cắt riêng.

## Việc cần Product Owner quyết định

1. Có đi tiếp hướng 2D trong cảnh 3D không. Nếu có, cần đổi G1 và ADR-0010, và viết lại yêu cầu cho T-001, T-002.
2. Trước khi quyết định cho cả 100 nhân vật, nên thử cách B với một nhân vật thứ hai để đo công sức thật.
