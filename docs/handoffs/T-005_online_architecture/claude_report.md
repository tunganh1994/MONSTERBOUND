# T-005: Phản biện đề xuất Online Backend & Persistence

- Người viết: Claude Code, 2026-12-29
- Tài liệu được đánh giá: [ONLINE_BACKEND_AND_PERSISTENCE_PROPOSAL](../../architecture/ONLINE_BACKEND_AND_PERSISTENCE_PROPOSAL.md) (PR #27)
- Trạng thái: **Product Owner đã quyết ngày 2026-12-29**: offline trước, PvP online sau, đồng ý 6 điểm tóm tắt. Phần được duyệt nằm ở [ADR-0012](../../decisions/ADR/0012-offline-first-online-pvp-later.md) và Decision Register O1 đến O8. Mọi chi tiết khác trong báo cáo này vẫn là đề xuất. Nội dung bên dưới giữ nguyên như lúc viết, trước khi có quyết định.
- Báo cáo dài hơn mức 40 dòng của WORKFLOW vì PR #27 yêu cầu trả lời 9 nhóm.

## Tóm tắt

Đề xuất đúng ở những nguyên tắc chính: máy chủ quyết định kết quả, không tin dữ liệu từ máy người chơi, không dựng hạ tầng online trong M1. Có bốn chỗ cần xử lý trước khi đưa vào tài liệu chính thức:

1. **Phạm vi sản phẩm chưa được quyết.** Mọi tài liệu đã duyệt đều ghi bản đầu chơi đơn, offline, không PvP, không tài khoản. Cần Product Owner chọn trước.
2. **Checkpoint 45 giây không hợp với trận đấu theo lượt.** Nên lưu sau mỗi lượt. 45 giây chỉ hợp với dữ liệu ít quan trọng, như vị trí nhân vật.
3. **30 giây kết nối lại chưa đủ rõ để viết code**, và người chơi có thể lợi dụng để câu giờ.
4. **Danh sách công nghệ quá rộng cho một người.** Nên bắt đầu bằng một máy chủ và PostgreSQL, chỉ thêm thứ khác khi số đo cho thấy cần.

| Nội dung trong PR #27 | Ý kiến |
|---|---|
| 2.1 Máy chủ quyết định kết quả | Đồng ý, áp dụng khi làm online. Không áp dụng cho phần chơi offline |
| 2.2 Tách vòng đời ứng dụng và phiên online | Đồng ý |
| 2.3 Kết nối lại 30 giây | Đồng ý con số cho PvP, cần bổ sung luật ở mục 5. Không cần cho PvE nếu PvE chơi offline |
| 2.4 Khôi phục trận PvE trên máy chủ | Bỏ nếu PvE offline |
| 2.5 Sẵn sàng cho nhiều máy chủ | Giữ hai nguyên tắc: hành động không bị tính hai lần, trận không chỉ nằm trong RAM. Hoãn phần còn lại |
| 3 Bản lưu 45 giây trên máy người chơi | Bỏ |
| 3.1 Checkpoint 45 giây | Thay bằng lưu theo từng lượt |
| 3.3 Redis, replication, sharding | Hoãn đến khi có từ hai máy chủ hoặc số đo cho thấy cần |
| 4 Nghiên cứu 12 công nghệ | Thu hẹp, xem mục 7 |
| 6 Ranh giới M1 | Đồng ý, trừ "network boundary/ports": chưa cần trong M1 |

**Phân loại theo yêu cầu của PR #27**
- **Đã được Product Owner duyệt và có trong Decision Register:** chưa có mục online nào. PR #27 ghi "Product Owner-approved", nhưng không có mã quyết định hoặc trích lời duyệt (C5, C10). Khi gửi tài liệu này, Product Owner nói muốn xem ý kiến rồi mới duyệt.
- **Đề xuất kỹ thuật cần kiểm chứng:** mục 2 đến mục 8 dưới đây. Các con số có ghi "đề xuất" chưa được đo.
- **Còn mở:** mục 10.

## 1. Xung đột với tài liệu hiện tại

| Tài liệu | Đang ghi | Va chạm |
|---|---|---|
| GDD mục 3 và 12, `CLAUDE.md`, PROJECT_VISION, STORY_DESIGN_GUIDE 11.2 (R6), MASTER_DEVELOPMENT_ROADMAP mục 1 | Chơi đơn, offline. PvP, tài khoản và backend nằm ngoài bản đầu | Nếu online thuộc bản đầu thì phải sửa tất cả. Nếu online đến sau thì không xung đột |
| TDD 9.7 | Khi app tạm dừng: dừng game, mở lại ở trạng thái tạm dừng, không tính thời gian đã trôi qua | Đúng cho offline. Sai cho trận PvP vì máy chủ và đối thủ vẫn chờ. Cần giới hạn phạm vi, không cần thay |
| ADR-0005 | Save JSON trên máy là bản chính | PR #27 coi máy người chơi là không đáng tin. Hai điều cùng đúng nếu tách: tiến trình offline do máy người chơi giữ, dữ liệu online do máy chủ giữ |
| ADR-0004, A7 | Chỉ tạo interface khi có hai cách hiện thực hoặc cần để test | "Network boundary/ports" trong M1 trái luật này |
| V4 | Một bộ luật chiến đấu duy nhất | Máy chủ viết bằng ngôn ngữ khác sẽ tạo bộ luật thứ hai, xem mục 6 |
| ROADMAP, MILESTONES | Không có giai đoạn Online Backend hoặc Online Infrastructure | Phải thêm sau M3 nếu Product Owner chọn làm online |
| MILESTONES M1 | Đã có lifecycle, logging, save skeleton | Không xung đột. PR #27 không cần thêm tiêu chí thoát nào cho M1 |

**Câu hỏi quan trọng nhất: chơi cốt truyện có cần mạng không?** PR #27 đặt luật mất kết nối cho PvE, tức là ngầm coi PvE chạy trên máy chủ. Khi đó người chơi mất mạng thì không chơi được, và máy chủ tắt thì game ngừng hoạt động.

Khuyến nghị: PvE offline, chỉ PvP đi qua máy chủ. Cách này bỏ được phần lớn độ phức tạp của mục 2.3, 2.4 và 3 trong PR #27.

Cái giá: save offline có thể bị người chơi sửa, nên PvP không được tin chỉ số gửi lên. Hiện chỉ số cố định theo loài (V9), nên máy chủ chỉ cần nhận ID loài và tự tra chỉ số. Khi có level và tiến hóa, cần chọn thêm luật, ví dụ PvP đưa mọi sinh vật về cùng cấp. Việc sở hữu sinh vật hiếm vẫn không chứng minh được từ save offline.

## 2. State machine đề xuất

Domain chỉ giữ trạng thái luật chơi. Ba máy trạng thái còn lại nằm ở Application và máy chủ.

**Ứng dụng** (mọi chế độ)

| Từ | Sự kiện | Đến | Việc làm |
|---|---|---|---|
| FOREGROUND | Mất focus | UNFOCUSED | Nhả phím và điểm chạm |
| FOREGROUND, UNFOCUSED | App tạm dừng | BACKGROUND | Tắt tiếng. Offline: dừng và lưu. Online: chỉ giữ mã trận |
| BACKGROUND | Mở lại | FOREGROUND | Offline: hiện màn hình tạm dừng. Online: kết nối lại ngay |
| Bất kỳ | Bị hệ điều hành tắt | TERMINATED | Không được dựa vào sự kiện này để lưu |

**Phiên online** (máy chủ giữ bản chính)

| Từ | Sự kiện | Đến |
|---|---|---|
| AUTHENTICATING | Đăng nhập được, phiên bản khớp | CONNECTED |
| CONNECTED | Đóng kết nối hoặc mất tín hiệu | GRACE |
| GRACE | Kết nối lại đúng phiên | CONNECTED, nhận trạng thái mới nhất từ máy chủ |
| GRACE | Hết thời gian chờ | EXPIRED |
| CONNECTED, GRACE | Đăng nhập từ thiết bị khác | REPLACED, phiên cũ bị đóng |
| CONNECTED | Thoát | CLOSED |

**Trận đấu trên máy chủ**

| Từ | Sự kiện | Đến |
|---|---|---|
| CREATED | Đủ hai bên | WAITING_ACTIONS |
| WAITING_ACTIONS | Đủ hành động, hoặc hết giờ của lượt | RESOLVING |
| RESOLVING | Lưu lượt thành công | WAITING_ACTIONS, WAITING_REPLACEMENT hoặc ENDED |
| RESOLVING | Lưu thất bại | Giữ lượt cũ, thử lại với cùng trạng thái ngẫu nhiên. Không gửi kết quả |
| WAITING_* | Một bên vào GRACE | WAITING_RECONNECT |
| Bất kỳ, trước ENDED | Lỗi phía máy chủ | SUSPENDED, rồi quay lại lượt đã lưu cuối cùng |
| SUSPENDED | Không khôi phục được | VOIDED: không ai thua, không tính hạng |

`Battle.Phase` hiện có (CHOOSE, REPLACE, ENDED) đủ cho Domain và không cần biết về kết nối.

**Máy chủ và quyền sở hữu trận** (chỉ khi có từ hai máy chủ): JOINING → ACTIVE → DRAINING → STOPPED, hoặc ACTIVE → DEAD khi hết hạn lease.
- Mỗi trận có `owner_node`, `owner_epoch` và `lease_until` trong database.
- Máy chủ khác chỉ nhận trận khi lease hết hạn, và phải tăng `owner_epoch`.
- Mọi lệnh ghi đều kiểm tra `owner_epoch`. Máy cũ sống lại sẽ bị từ chối ghi, nên không có hai máy cùng xử lý một trận.

## 3. Hợp đồng lưu trữ

Nguyên tắc: **chỉ báo cho người chơi một kết quả sau khi kết quả đó đã được lưu.**

| Loại dữ liệu | Khi nào lưu | Mất tối đa khi máy chủ game sập |
|---|---|---|
| Kết quả một lượt PvP | Lưu xong mới gửi | 0 lượt đã báo |
| Kết quả trận, thứ hạng, phần thưởng | Cùng một transaction với lượt cuối | 0 |
| Thu phục, nhận hoặc tiêu vật phẩm trên máy chủ | Lưu xong mới báo | 0 |
| Tạo và xóa tài khoản | Lưu xong mới báo | 0 |
| Vị trí, thiết lập không quan trọng | Định kỳ, 45 giây là hợp lý | 45 giây |
| Trạng thái online, hàng chờ ghép trận | Không cần lưu bền | Toàn bộ, người chơi vào lại hàng chờ |
| Log, số liệu | Bất đồng bộ | Một ít, chấp nhận được |

Số 0 ở trên chỉ đúng khi ổ đĩa của database còn nguyên. Hỏng ổ đĩa thì mức mất phụ thuộc bản sao: đề xuất ban đầu là lưu WAL ra nơi khác, mất tối đa 5 phút.

PostgreSQL mặc định chờ dữ liệu xuống đĩa rồi mới báo thành công, và cho chọn chế độ này theo từng transaction ([tài liệu](https://postgresql.org/docs/current/wal-async-commit.html)). Vì vậy một database đáp ứng được cả hai nhóm trên.

Thời gian khôi phục (đề xuất, chưa đo): tiến trình máy chủ tự khởi động lại trong 60 giây; dựng lại database từ bản sao trong 4 giờ.

## 4. Checkpoint

**Vì sao 45 giây không hợp cho trận đấu**
- Chỉ dựa vào mốc 45 giây thì khi sập, trận có thể lùi tới 45 giây. Người chơi thấy đòn đã đánh hoặc sinh vật đã bắt biến mất, còn yếu tố ngẫu nhiên được tung lại.
- Trận theo lượt sinh rất ít dữ liệu. Ví dụ giả định 1.000 trận cùng lúc, mỗi 10 giây một lượt, thì chỉ có khoảng 100 lần ghi nhỏ mỗi giây. Đây là phép tính, chưa phải số đo.
- PR #27 mục 3.1 cũng nói phải lưu các chuyển đổi quan trọng. Với trận theo lượt, mỗi lượt đều quan trọng, nên mốc định kỳ trở thành thừa.

**Thiết kế đề xuất: ảnh chụp trạng thái sau mỗi lượt, kèm nhật ký lượt**

```text
battle(battle_id, owner_epoch, turn_no, state, rules_version, content_version, updated_at)
battle_turn(battle_id, turn_no, actions, events)        UNIQUE (battle_id, turn_no)
battle_action(battle_id, turn_no, player_id, action_id) UNIQUE (battle_id, turn_no, player_id)
```

1. Người chơi gửi `battle_id`, `turn_no`, `action_id`, hành động.
2. Máy chủ kiểm tra hợp lệ và tính lượt trên một bản sao.
3. Một transaction ghi trạng thái mới, nhật ký lượt và phần thưởng nếu trận kết thúc.
4. Ghi xong mới thay trạng thái trong RAM và gửi kết quả.

- Khôi phục đọc thẳng `state`, không chạy lại nhật ký. Nhật ký dùng để tra lỗi và khiếu nại, nên thay đổi công thức không làm hỏng trận đang chơi.
- `state` gồm cả trạng thái bộ sinh số ngẫu nhiên, nên không ai được tung lại bằng cách gây lỗi.
- Hành động gửi lại với cùng `action_id` thì nhận lại kết quả cũ, không bị tính hai lần.
- So thứ tự bằng `turn_no`, không bằng giờ đồng hồ.
- Không gửi cho người chơi số ngẫu nhiên, lựa chọn của đối thủ trước khi lượt được xử lý, hoặc thông tin ẩn của đối thủ.

**Bản lưu trên máy người chơi: bỏ.** Khi kết nối lại, máy chủ gửi trạng thái mới nhất, nên bản lưu này không giúp khôi phục gì mà lại thêm một chỗ để bị sửa. Máy người chơi chỉ cần giữ mã trận và token phiên.

## 5. Luật kết nối lại

PR #27 chưa nói đồng hồ bắt đầu lúc nào, được mất mạng bao nhiêu lần, và cả hai cùng mất mạng thì sao. Đề xuất cho PvP:

1. Đồng hồ do máy chủ giữ và bắt đầu khi máy chủ phát hiện mất kết nối, bằng tín hiệu kiểm tra 5 giây một lần, mất sau 10 giây im lặng. Thời gian chờ thực tế tối đa khoảng 40 giây.
2. Mỗi lần mất kết nối được 30 giây, **tổng cộng tối đa 60 giây mỗi trận**. Không có mức tổng này thì người sắp thua có thể ngắt mạng liên tục để câu giờ.
3. Trong lúc chờ, đồng hồ của lượt dừng lại, sau đó chạy tiếp phần còn lại, không đặt lại từ đầu.
4. Hết thời gian mà đối thủ vẫn đang kết nối thì người mất kết nối thua. Nếu cả hai cùng mất kết nối, mỗi người có đồng hồ riêng: ai quay lại kịp trong khi người kia đã hết giờ thì thắng; không ai quay lại kịp thì trận bị hủy, không ai thua.
5. Lỗi phía máy chủ không trừ vào thời gian của người chơi. Khi dịch vụ trở lại, mọi đồng hồ kết nối lại bắt đầu lại, với ít nhất 60 giây.
6. Chỉ máy chủ được kết luận đó là lỗi hạ tầng, dựa vào việc khởi động lại, mất database, hoặc nhiều phiên rớt cùng lúc. Không nhận lời khai từ máy người chơi.
7. Trận không khôi phục được thì hủy, không ai thua.

**Cần Product Owner biết:** trên điện thoại, chuyển sang app khác hoặc nghe một cuộc gọi cũng có thể làm mất kết nối, vì hệ điều hành đóng kết nối của app chạy nền sau một lúc ([ví dụ với game Godot trên Android](https://forum.heroiclabs.com/t/not-able-to-find-match-after-keeping-app-in-background/5074)). Với mức 30 giây, một cuộc gọi dài hơn thế có thể làm người chơi thua trận PvP.

**PvE:** nếu offline thì không có luật này. Nếu Product Owner chọn PvE online, đề xuất: hết 30 giây thì trận được cất ở lượt đã lưu cuối, người chơi quay lại đánh tiếp trong 24 giờ, sau đó trận bị hủy và không mất gì.

## 6. Trách nhiệm lưu trữ và máy chủ

| Thành phần | Giai đoạn đầu của online | Thêm khi |
|---|---|---|
| Máy chủ game | Một máy, giữ trận trong RAM | Một máy không đủ tải theo số đo, hoặc cần cập nhật không gián đoạn |
| PostgreSQL | Nguồn chính của tài khoản, trận và kết quả | Có bản sao dự phòng trước khi phát hành PvP |
| Valkey hoặc Redis | Không dùng | Có từ hai máy chủ, hoặc database nghẽn vì dữ liệu tạm |
| Máy người chơi | Mã trận và token | Không |

Redis không được là nơi duy nhất giữ trận đấu: tài liệu Redis ghi rằng dữ liệu đã xác nhận vẫn có thể mất khi chuyển máy dự phòng, kể cả khi dùng `WAIT` ([tài liệu](https://redis.io/docs/latest/operate/oss_and_stack/management/replication/)). PR #27 mục 3.3 nói đúng điểm này.

**PR #27 chưa bàn: máy chủ chạy bằng gì.** Hai hướng cần thử khi bắt đầu Online Backend:

| | Godot chạy không màn hình | Nền tảng có sẵn, ví dụ Nakama |
|---|---|---|
| Luật chiến đấu | Dùng lại `scripts/domain/` hiện có, vốn không phụ thuộc scene | Phải viết lại bằng Lua, TypeScript hoặc Go, trái V4 |
| Tài khoản, lưu trữ, ghép trận | Tự làm | Có sẵn ([README](https://github.com/heroiclabs/nakama), Apache-2) |

Khả năng thứ ba là kết hợp: Nakama lo tài khoản và ghép trận, Godot lo trận đấu. Chưa chọn; cần một thử nghiệm nhỏ.

**Những phần khác PR #27 còn thiếu**
- **Phiên bản:** iOS, Android và Windows không cập nhật cùng lúc. Máy chủ phải kiểm tra phiên bản giao thức và nội dung, và có cách yêu cầu cập nhật.
- **Tài khoản:** đăng nhập, khôi phục, khóa tài khoản. App Store yêu cầu xóa được tài khoản và dữ liệu ngay trong app ([Apple](https://developer.apple.com/support/offering-account-deletion-in-your-app)); Google Play cũng có [quy định về xóa tài khoản](https://support.google.com/googleplay/android-developer/answer/13327111?hl=en).
- **Vận hành:** ai xử lý khi máy chủ hỏng lúc nửa đêm. Với một người, đây là chi phí lớn hơn tiền thuê máy.
- **Lượng người chơi:** PvP cần đủ người cùng lúc thì mới ghép được trận.
- **Pháp lý tại Việt Nam:** xem mục 10.

## 7. Kế hoạch đo database

So sánh cả 12 công nghệ là quá nhiều cho dự án này. Đề xuất đi qua từng cổng, dừng khi đã đạt:

1. **Chốt mục tiêu:** số người chơi cùng lúc và số trận cùng lúc do Product Owner đặt. Chưa có số này thì mọi kết quả đo đều không trả lời được câu hỏi nào.
2. **Đo PostgreSQL một máy.** Đạt với dư địa gấp 3 lần mục tiêu thì chọn và dừng.
3. **Không đạt** thì tìm nguyên nhân, sau đó mới đo MySQL/InnoDB hoặc thêm Valkey, tùy chỗ nghẽn.
4. **Distributed SQL** chỉ xét khi một máy chủ ghi không đủ sau khi đã tối ưu.

| Bỏ khỏi vòng đo đầu | Lý do |
|---|---|
| Cassandra | Dữ liệu trận và phần thưởng cần transaction nhiều bảng, lượng ghi dự kiến nhỏ |
| Kafka, Pulsar | Chưa có hệ thống nào cần đọc dòng sự kiện. Bảng `battle_turn` đủ dùng |
| YugabyteDB, TiDB, CockroachDB | Giải quyết quy mô chưa có. CockroachDB miễn phí cho cá nhân và doanh nghiệp dưới 10 triệu USD doanh thu mỗi năm, nhưng bắt buộc gửi telemetry ([điều khoản](https://cockroachlabs.com/enterprise-license-update)) |
| MongoDB | Chưa thấy nhu cầu mà cột JSON của PostgreSQL không đáp ứng |
| Hazelcast | Trùng vai trò với Valkey và Redis |

**Khối lượng thử:** 80% ghi một lượt, 10% đọc trận khi kết nối lại, 5% kết thúc trận kèm phần thưởng, 5% đăng nhập. Tỷ lệ này là giả định, sẽ thay bằng số thật. Thêm bài thử cả nghìn người kết nối lại cùng lúc.

**Điều kiện bằng nhau:** cùng máy, cùng dữ liệu, ghi bền ở cả hai bên (PostgreSQL `fsync=on`, `synchronous_commit=on`; MySQL `innodb_flush_log_at_trx_commit=1`, `sync_binlog=1`). Có bản sao đồng bộ thì cả hai cùng có.

**Số đo:** P50, P95, P99 thời gian lưu một lượt; số lượt mỗi giây; CPU, RAM, đĩa; dung lượng mỗi trận; thời gian khôi phục. **Ngưỡng đề xuất:** P99 lưu một lượt dưới 100 ms ở tải mục tiêu, và không mất lượt đã báo sau 100 lần tắt đột ngột máy chủ.

## 8. M1 cần đổi gì

**Nên làm trong M1.** Các việc này có ích cho cả game offline:

| Việc | Vì sao làm bây giờ |
|---|---|
| ID cá thể sinh vật duy nhất toàn cục. Demo đang dùng `c1`, `c2`... theo từng save (`scripts/domain/game_state.gd`) | Hai người chơi nào cũng có `c1`. Đổi sau khi đã phát hành thì phải migration save của mọi người chơi |
| Thêm `content_version` vào save. TDD mục 8 đã yêu cầu nhưng `SaveCodec` của demo chưa có | Biết save tạo từ bản nội dung nào |
| Sự kiện tạm dừng đi qua Application. Demo đang tự xử lý trong `scripts/presentation/demo_main.gd` | ARCHITECTURE đã yêu cầu. Sau này chỉ đổi một nơi khi có online |
| Log có cấu trúc, không ghi dữ liệu cá nhân | Đã thuộc phạm vi M1 |

**Nên làm ở M2, khi viết Battle Engine chính thức:**
- Xử lý lượt nhận hành động của cả hai bên. Hiện `Battle.submit()` tự chọn hành động cho sinh vật hoang ở bên trong, nên chưa dùng được cho hai người chơi.
- Mỗi trận có bộ sinh số ngẫu nhiên riêng. Demo đang dùng chung với việc gặp sinh vật.
- Trạng thái trận chuyển được thành dữ liệu thuần và ngược lại, và không sửa trực tiếp party cho đến khi lượt hoàn tất.
- Màn hình trận dựng từ sự kiện nhận được. Demo còn đọc thẳng trạng thái từ `Battle`.

**Không làm trong M1 và M2:** network port, tài khoản, database, Redis, máy chủ, state machine phiên online.

Kiến trúc bốn lớp đã duyệt là phần chuẩn bị quan trọng nhất và đã có sẵn, kèm test tự động về hướng phụ thuộc (`tests/domain/test_architecture.gd`).

## 9. ADR và tài liệu cần cập nhật

Chỉ sửa sau khi Product Owner quyết định.

| Khi nào | Tài liệu |
|---|---|
| Ngay sau quyết định | Decision Register và Matrix: phạm vi online, PvE offline hay online. ADR mới "Ranh giới offline và online". TDD 9.7: ghi rõ áp dụng cho chơi offline. ROADMAP: thêm giai đoạn Online sau M3, nếu làm. Dòng Status của PR #27: đổi thành Proposed và trỏ đến mã quyết định |
| Khi lập kế hoạch M1 (R5) | TDD mục 5 và 8: ID toàn cục, `content_version` |
| Khi bắt đầu Online Backend | ADR riêng cho: máy chủ và luật dùng chung; phiên, kết nối lại; lưu trữ và checkpoint; chọn database. GDD mục 3 và 12. ARCHITECTURE: thêm máy chủ |
| Không cần sửa | ADR-0004, ADR-0005 (vẫn đúng cho phần offline), tiêu chí thoát của M1 |

## 10. Câu hỏi còn mở

**Product Owner quyết định**
1. Bản phát hành đầu tiên là offline, online, hay không bao giờ online.
2. Nếu có PvP: chơi cốt truyện có cần mạng không.
3. Khi bắt đầu Online Backend: mục tiêu số người chơi, ngân sách hằng tháng, ai trực vận hành.

**Cần tư vấn pháp lý, trước khi cam kết online tại Việt Nam.** Claude không phải luật sư, và chỉ đọc bài tóm tắt, chưa đối chiếu văn bản gốc.
- Theo LuatVietnam, Nghị định 147/2024/NĐ-CP xếp game nhiều người chơi qua máy chủ vào loại G1 và cần giấy phép; game chỉ tương tác với máy chủ là G2; game tải về chơi không có tương tác là G4 ([phân loại](https://luatvietnam.vn/linh-vuc-khac/tro-choi-dien-tu-la-gi-883-95390-article.html)).
- Điều kiện G1 gồm có doanh nghiệp tại Việt Nam, xác thực bằng số điện thoại Việt Nam, và quản lý giờ chơi của người dưới 18 tuổi ([điều kiện](https://luatvietnam.vn/linh-vuc-khac/lam-the-nao-de-duoc-cung-cap-tro-choi-dien-tu-g1-883-99958-article.html)).
- G2, G3 và G4 cũng cần doanh nghiệp và giấy chứng nhận ([điều kiện](https://luatvietnam.vn/doanh-nghiep/dieu-kien-thu-tuc-de-cung-cap-dich-vu-tro-choi-dien-tu-g2-g3-g4-561-101208-article.html)). Vì vậy **ngay cả bản offline cũng nên được hỏi trước khi phát hành**, cùng lúc với N4.
- Đến tháng 7/2026 đã có dự thảo sửa nghị định này ([CCIA](https://ccianet.org/wp-content/uploads/securepdfs/2026/07/2026-07-30-Vietnams-Online-Services-Reforms-Leave-Gaming-Barriers-Unresolved.pdf)). Chưa rõ tình trạng hiện nay.

**Chưa kiểm chứng:** chưa đo database nào, chưa thử máy chủ Godot, chưa ước tính tiền thuê máy vì chưa có mục tiêu số người chơi.
