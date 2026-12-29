# ADR-0012: Offline trước, PvP online sau

- Status: Accepted (2026-12-29). Các chi tiết ở mục "Còn để ngỏ": Proposed
- Date: 2026-12-29
- Decision owners: Product Owner

## Context
[Đề xuất online của ChatGPT](../../architecture/ONLINE_BACKEND_AND_PERSISTENCE_PROPOSAL.md) (PR #27) và [phản biện của Claude](../../handoffs/T-005_online_architecture/claude_report.md) đặt câu hỏi game có làm online không, và khi nào. GDD trước đó để PvP ngoài phạm vi bản đầu.

Product Owner trả lời ngày 2026-12-29: "tôi đồng ý cả 6 ý kiến trên. game online mình tạm chỉ mở cho bạn mình chơi thử trước khi nào lên mình sẽ nhờ 2 bạn tư vấn thêm nhé. mình trực tiếp duyệt làm online nhé. dù cho có làm off từ đầu thì cũng phải thiết kế trước để sau khớp pvp online".

## Options considered
1. **Offline trước, PvP online sau.** Bản đầu không cần máy chủ. Phải giữ kỷ luật thiết kế để sau này ghép PvP vào.
2. **Online ngay từ bản đầu.** Phải có máy chủ, tài khoản và vận hành trước khi vòng chơi được chứng minh.
3. **Chỉ offline.** Rẻ nhất, nhưng thêm PvP về sau sẽ khó.

## Decision
Chọn phương án 1. Các điểm đã duyệt (O1 đến O7 trong Decision Register):

- Bản đầu chơi đơn, offline. PvP online là dự án riêng, bắt đầu sau Vertical Slice.
- Chơi cốt truyện không bao giờ cần mạng. Save trên máy vẫn là bản chính của tiến trình offline (ADR-0005).
- Trong PvP, máy chủ quyết định mọi kết quả. Máy người chơi chỉ gửi lựa chọn.
- Trận PvP được lưu sau mỗi lượt. Chỉ báo kết quả cho người chơi sau khi đã lưu.
- Mất kết nối trong PvP: chờ tối đa 30 giây mỗi lần và 60 giây cho cả trận, quá hạn thì thua. Lỗi của máy chủ không tính vào thời gian này.
- Bắt đầu bằng một máy chủ và PostgreSQL. Chỉ thêm công nghệ khi số đo cho thấy cần.
- Lần mở đầu tiên chỉ dành cho bạn của Product Owner chơi thử. Trước khi mở rộng, Product Owner sẽ hỏi ý kiến ChatGPT và Claude.

### Quy tắc thiết kế để sau này khớp PvP
Áp dụng ngay khi viết code chính thức. Không quy tắc nào cần mạng hoặc máy chủ.

| Milestone | Quy tắc |
|---|---|
| M1 | Mỗi cá thể sinh vật có ID duy nhất toàn cục, không phải số đếm theo từng save |
| M1 | Save có `content_version` cùng với `save_version` |
| M1 | Sự kiện tạm dừng và tiếp tục đi qua một nơi ở Application |
| M2 | Battle Engine nhận hành động của cả hai bên rồi mới xử lý lượt. Battle AI đưa hành động từ bên ngoài, giống như người chơi |
| M2 | Mỗi trận có bộ sinh số ngẫu nhiên riêng, trạng thái của nó lưu và khôi phục được |
| M2 | Trạng thái trận chuyển được thành dữ liệu thuần và ngược lại. Lượt xử lý lỗi không làm thay đổi party |
| M2 | Màn hình trận dựng từ các sự kiện nhận được, và chờ được kết quả đến chậm |
| M2 | Domain chạy được không cần màn hình (ADR-0004), để máy chủ dùng lại cùng một bộ luật (V4) |

Không làm trong M1 và M2: tài khoản, database, máy chủ, code mạng, interface cho mạng.

## Rationale
Vòng chơi phải hay trước khi PvP có ý nghĩa. Các quy tắc trên rẻ khi viết lần đầu, nhưng đắt khi phải sửa lại và chuyển đổi save của người chơi.

## Consequences
- Positive: Chưa tốn tiền máy chủ. Người chơi không phụ thuộc vào mạng. PvP dùng lại được luật chiến đấu.
- Negative: Save offline có thể bị sửa, nên máy chủ PvP không được tin chỉ số gửi lên; máy chủ tự tra chỉ số theo ID loài. Save offline cũng không chứng minh được người chơi thật sự sở hữu sinh vật đó.
- Risks: Trên điện thoại, một cuộc gọi dài hơn 30 giây có thể làm người chơi thua trận.
- Follow-up work: ADR riêng cho máy chủ, phiên kết nối, lưu trữ và database khi bắt đầu dự án PvP.

## Còn để ngỏ
- Thời điểm bắt đầu PvP so với các phase sau Vertical Slice, mục tiêu số người chơi, ngân sách và người vận hành.
- Máy chủ chạy bằng Godot, nền tảng có sẵn, hay kết hợp.
- Cách phát hiện mất kết nối, trường hợp cả hai bên cùng mất kết nối, và cách cân bằng khi đã có level. Đề xuất nằm trong báo cáo T-005.
- Giấy phép và pháp lý, cần tư vấn trước khi mở công khai hoặc phát hành.

## Validation
- M1: test ID không trùng giữa hai save, và save thiếu `content_version` được xử lý đúng.
- M2: test một trận với hai bên đều được điều khiển từ bên ngoài. Test lưu trận giữa chừng, khôi phục, rồi chơi tiếp cho cùng kết quả.
- Dự án PvP: test tắt máy chủ đột ngột không làm mất lượt đã báo.
