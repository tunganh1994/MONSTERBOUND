# ADR-0013: Luật tính năng thay được

- Status: Proposed (2026-12-31)
- Date: 2026-12-31
- Decision owners: Product Owner

## Context
Product Owner muốn các tính năng như sinh vật, hệ, tiến hóa và vật phẩm tiến hóa không "gắn chặt vào code toàn cục", để sau này thay bằng "bất cứ tính năng nào mà tôi muốn", và "chắc chắn ko làm j ảnh hưởng tới bản quyền" (2026-12-31).

ADR-0004 và ADR-0006 đã đi theo hướng này. Bản demo DEMO-001 đạt một phần:

| Phần | Hiện trạng trong demo |
|---|---|
| Loài, chiêu, bảng hệ, vùng gặp | Đã nằm trong file dữ liệu ở `content/` |
| Công thức sát thương và thu phục | Gom trong `battle_rules.gd`, nhưng `Battle` và `BattleAi` gọi thẳng, nên muốn đổi phải sửa chính file đó |
| Khái niệm "hệ" | Lan ra `ContentCatalog`, `Battle`, màn hình trận và bảng màu trong `ui_style.gd` |
| Hình của loài | Ghi cứng theo ID trong `standee.gd`, nên thêm loài vẫn phải sửa code |
| Save | Gặp ID loài không còn tồn tại thì từ chối cả file save |

## Options considered
1. **Vài điểm thay thế rõ ràng.** Nội dung là dữ liệu. Mỗi luật hay thay đổi là một class có giao diện cố định, được chọn ở một chỗ.
2. **Hệ thống plugin tổng quát.** Mọi tính năng tự đăng ký và nạp lúc chạy. Rất linh hoạt, nhưng khó hiểu, khó test và trái với A7.
3. **Giữ như demo.** Ít việc nhất, nhưng mỗi lần đổi ý phải sửa nhiều nơi.

## Decision
Đề xuất phương án 1.

### Phần nào thay được, và bằng cách nào

| Phần | Thay bằng | Khi nào làm |
|---|---|---|
| Loài, chiêu, vùng gặp, hình và màu đi kèm | Chỉ sửa dữ liệu | M2 |
| Luật chiến đấu: hệ, khắc chế, sát thương, ai đi trước | Class `BattleRules` khác, kèm dữ liệu của nó | M2 |
| Luật thu phục | Class `CaptureRules` khác | M2 |
| AI sinh vật hoang | Class `BattleAi` khác | M2 |
| Tiến hóa hoặc cách trưởng thành khác | Class `GrowthRules` khác | Sau Vertical Slice (V2) |
| Vật phẩm, gồm vật phẩm tiến hóa | Dữ liệu | Sau Vertical Slice (V2) |

Phần lõi không thay kiểu này: thứ tự xử lý một lượt, đội hình, save, ID, di chuyển và bản đồ. Đổi hẳn cách chơi, ví dụ từ theo lượt sang thời gian thực, là một quyết định riêng.

### Mỗi giao diện nhận gì và trả gì

| Giao diện | Nhận | Trả về |
|---|---|---|
| `BattleRules.new_state` | Hai bên | Dữ liệu riêng của luật trong trận này, có thể rỗng |
| `BattleRules.acts_first` | Hai hành động, hai bên, dữ liệu riêng, bộ ngẫu nhiên của trận | Bên đi trước |
| `BattleRules.resolve_move` | Chiêu, bên đánh, bên đỡ, dữ liệu riêng, bộ ngẫu nhiên | Trúng hay trượt, sát thương, dữ liệu riêng mới, danh sách nhãn để hiển thị |
| `BattleRules.estimate_move` | Như trên, không có ngẫu nhiên | Một con số để AI so sánh các chiêu |
| `CaptureRules.chance` | Sinh vật hoang, loài của nó | 0 đến 100 phần trăm |
| `BattleAi.choose` | Danh sách hành động hợp lệ, trạng thái trận, `BattleRules`, bộ ngẫu nhiên | Một hành động trong danh sách đó |
| `GrowthRules.options` | Một cá thể và một sự kiện, ví dụ "vừa dùng vật phẩm X" | Các loài có thể trở thành, có thể rỗng |

Tên và tham số chính xác được chốt trong kế hoạch của milestone làm phần đó.

### Quy tắc chung
1. **Chọn ở một chỗ.** Một file ở lớp Application tạo các class luật và truyền vào `GameSession` và `Battle`. Không dùng biến toàn cục. Lựa chọn cố định theo bản build, người chơi không đổi khi đang chơi.
2. **Luật không tự thay đổi game.** Nó chỉ trả kết quả, còn `Battle` hoặc Application áp dụng. Luật không giữ trạng thái ẩn, không đọc file và không tự tạo số ngẫu nhiên, để trận đấu lưu lại được và máy chủ PvP dùng chung được (ADR-0012).
3. **Lõi không biết "hệ" là gì.** Lõi chỉ biết ID, tên, HP tối đa, danh sách chiêu và hình. Dữ liệu còn lại của loài và chiêu nằm trong mục riêng của từng luật, và luật đó tự kiểm tra mục của mình.
4. **Màn hình hiển thị nhãn.** Tên, màu và hình của nhãn lấy từ dữ liệu, có mặc định cho nhãn lạ. Màn hình không có danh sách hệ riêng.
5. **Vật phẩm và tiến hóa không gọi thẳng nhau.** Dùng vật phẩm tạo ra một sự kiện, `GrowthRules` trả lời, Application thực hiện. Bỏ hoặc đổi một bên không làm hỏng bên kia.
6. **File dữ liệu không chứa code** và không ghi tên script để nạp.
7. **Chỉ tạo giao diện khi làm tính năng đó** (ADR-0004). ADR này không cho phép làm sớm tính năng đang hoãn.
8. **Nội dung phải là bản gốc hoặc có giấy phép phù hợp**, kể cả nội dung thay thế, như `CLAUDE.md` đã quy định.

### Kiểm tra bằng ba thiết kế khác nhau (trên giấy, chưa chạy code)

| Thiết kế thử | Có vừa giao diện không |
|---|---|
| Bảng khắc hệ như demo | Có. Bảng hệ thành dữ liệu của `BattleRules` |
| Không có hệ, sức mạnh theo thời tiết đổi mỗi vài lượt | Có. Thời tiết nằm trong dữ liệu riêng của trận |
| Không tiến hóa; sinh vật đổi dạng khi hoàn thành nhiệm vụ | Có. Nhiệm vụ gửi sự kiện, `GrowthRules` trả lời |

### Save cũ khi thay tính năng

| Thay đổi | Xử lý |
|---|---|
| Đổi công thức hoặc chỉ số | Không cần chuyển đổi, vì save không chứa chúng. Tăng `content_version` |
| Thêm loài, chiêu | Không cần chuyển đổi. Tăng `content_version` |
| Bỏ hoặc thay loài | Loài mới có ID mới. Một bước chuyển đổi ghi rõ ID cũ thành ID nào. Không dùng lại ID cũ với nghĩa khác (ADR-0006) |
| Luật mới cần lưu thêm dữ liệu cho từng cá thể | Dữ liệu nằm trong mục riêng của luật. Tăng `save_version` và viết bước chuyển đổi |
| Bỏ luật đã có dữ liệu trong save | Bước chuyển đổi ghi rõ bỏ hoặc đổi dữ liệu đó thành gì |

Save có ID không nhận ra và không có bước chuyển đổi thì báo riêng là "thiếu nội dung", giữ nguyên file, không coi là file hỏng. Trước khi phát hành chưa có save của người chơi thật, nên có thể đổi tự do hơn.

### Việc theo giai đoạn
- **M1:** `content_version`, ID duy nhất (đã có trong O7), và trạng thái "thiếu nội dung" khi đọc save. Không làm giao diện luật nào.
- **M2:** `BattleRules`, `CaptureRules`, `BattleAi`, cùng dữ liệu hình và nhãn. Công thức vẫn chờ V6.
- **Sau Vertical Slice:** vật phẩm và `GrowthRules`.

## Rationale
Các điểm thay thế nằm đúng chỗ thiết kế còn thay đổi nhiều. Phần dễ gây mất dữ liệu, như save và ID, giữ cố định.

## Consequences
- Positive: Thử thiết kế mới mà không sửa màn hình, save hoặc phần xử lý lượt. Người hay agent viết bản thay chỉ cần đọc giao diện và chạy test.
- Negative: M2 có thêm vài file. Đổi luật vẫn cần viết code, chỉ đổi nội dung mới không cần.
- Risks: Giao diện chưa đủ cho một ý tưởng rất khác. Khi đó mở rộng giao diện, không đi đường tắt. Đổi luật cũng có thể làm game mất cân bằng dù test đều đạt.
- Follow-up work: Khi được duyệt, thêm A10 vào Decision Register, đưa các việc trên vào TASKS, và cập nhật TDD, ARCHITECTURE và MILESTONES.

## Validation
- **Bộ test chung cho mỗi giao diện:** mọi bản thay phải qua cùng bộ test. Ví dụ: sát thương không âm, tỉ lệ từ 0 đến 100, cùng đầu vào và cùng hạt ngẫu nhiên cho cùng kết quả, dữ liệu riêng của trận chuyển thành JSON và ngược lại được.
- **Bản thay thử nghiệm:** trong test có một `BattleRules` không có hệ, với nội dung tự nghĩ. Một trận chạy từ đầu đến cuối mà không sửa file nào khác.
- **Thêm một loài và một nhãn mới chỉ bằng dữ liệu:** hiện đúng trên màn hình trận.
- **Kiểm tra phụ thuộc:** test báo lỗi nếu lõi hoặc màn hình nhắc tới một hệ hoặc một class luật cụ thể.
- **Save:** test cho từng dòng của bảng save cũ mà milestone đó có làm.
