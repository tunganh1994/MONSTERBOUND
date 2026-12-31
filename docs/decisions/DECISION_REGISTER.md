# DECISION REGISTER

Sổ ghi các quyết định **đã được Product Owner duyệt**, kèm lý do. Đọc file này trước khi đề xuất thay đổi kiến trúc, nền tảng, phạm vi hoặc công cụ.

**Cập nhật:** 2026-12-29. Các mục đang chờ, dời lại hoặc cần thử nghiệm nằm trong [Decision Matrix](../planning/M0.1_DECISION_MATRIX.md).

## Quy tắc
1. Chỉ thêm quyết định khi Product Owner đã duyệt rõ ràng.
2. Không xóa hoặc sửa ý nghĩa của một dòng cũ. Khi đổi quyết định, thêm dòng mới và ghi dòng cũ là "Được thay bởi ...".
3. Quyết định kiến trúc quan trọng phải có ADR. File này tóm tắt, ADR giữ chi tiết.
4. "Xem lại khi" là điều kiện để mở lại thảo luận, không phải quyền tự thay đổi.
5. Phần in nghiêng trong một dòng cho biết quyết định nào đã thay nó. Khi hai dòng khác nhau, theo dòng mới hơn.
6. M0, M1, M2 ở mục "Tên và quy trình" là mã quyết định cũ, không phải milestone M0, M1, M2 trong [MILESTONES](../planning/MILESTONES.md). "M0.3" là tên cũ của milestone M1, Foundation.

## Engine và công cụ

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| E1 | GDScript, chưa cần C# | Product Owner ưu tiên GDScript. Export C# lên Android và iOS còn ở mức thử nghiệm theo tài liệu Godot 4.7 | Có nhu cầu mà GDScript không đáp ứng được, kèm số đo | 2026-12-26 | 0001 |
| E2 | Godot 4.7.2 cho prototype M0.2, không dùng 4.8 ngay | 4.8 mới phát hành 10/12/2026, còn lỗi mở về đồ họa ở đúng phần cần đo, và GUT chưa ghi hỗ trợ 4.8 | Cuối M0.2, chạy lại prototype trên 4.8.x | 2026-12-27 | 0001 |
| E6 | Tiếp tục dùng Godot 4.x, không chuyển sang Flutter hoặc React Native | Game cần môi trường 3D, ánh sáng, bóng, DOF, sprite, animation và gameplay. Hai framework này không thay thế được game engine | Không dự kiến | 2026-12-27 | 0008 |
| E4 | GUT 9.7.1 | Có bản riêng cho Godot 4.7.x, license MIT, chạy được bằng dòng lệnh | Đổi phiên bản Godot | 2026-12-27 | 0007 |
| E5 | Commit `export_presets.cfg` | Cần cho build tự động. Mật khẩu ký app nằm ở file khác, không được commit | Không dự kiến | 2026-12-27 | |

## Đồ họa

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| G1 | Người, NPC và sinh vật là model 3D cel shading, giữ outline rõ và màu đậm, không nhợt nhạt, trong môi trường 3D có ánh sáng nổi bật và DOF nhẹ (G17). *Phần "model 3D" được thay bởi G23 và G29: nhân vật và sinh vật là 2D.* *Ngoại hình nhân vật chính đã duyệt ở G20.* Giáo sư và sinh vật dựng lại sau. Ngoại hình cuối của nhân vật chính chưa duyệt | Cơ thể phải xoay mượt theo hướng đi và phối hợp được animation. Chỉ tham khảo phong cách, không dùng lại tài sản của bên khác | Prototype cho thấy không khả thi | 2026-12-28 | 0010 |
| G9 | Duyệt Art Direction mục tiêu theo hai hình prototype ngày 2026-12-27: 3D Stylized và Cel Shading, Cartoon Fantasy cho nhân vật và sinh vật, outline rõ ràng, môi trường 3D nhiều lớp chiều sâu, ánh sáng và bóng đổ kiểu hoạt hình. **Chỉ duyệt Art Direction và việc tiếp tục M0.2.** Chưa duyệt Foundation, gameplay hoặc chất lượng đồ họa cuối cùng | Product Owner đã xem hai hình và chấp nhận phong cách | Product Owner yêu cầu. Có thể tinh chỉnh cây cỏ và môi trường, không tự đổi Art Direction | 2026-12-27 | 0009 |
| G10 | Không tự ý hạ tiêu chuẩn mỹ thuật. Nếu Android không đạt được phong cách này, phải báo phương án và đánh đổi để Product Owner quyết định | Product Owner giữ quyền quyết định về mỹ thuật | Không dự kiến | 2026-12-27 | 0009 |
| G11 | Prototype phải là cảnh 3D thật chạy trong Godot, không dùng ảnh minh họa tĩnh thay cho môi trường. Báo cáo bằng screenshot, số đo benchmark và các vấn đề kỹ thuật | Ảnh tĩnh không chứng minh được pipeline và hiệu năng | Không dự kiến | 2026-12-27 | 0009 |
| G12 | Hai ảnh Product Owner gửi (nhân vật Aris và cảnh hồ) là chuẩn phong cách cho mọi đồ hoạ. *Hai ảnh đã được thay bằng bản mới theo G25.* Luật chung nằm ở [Visual Style Guide](../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md); mọi AI phải đọc trước khi tạo hình | Product Owner thấy hình nhân vật trước đó chưa đẹp, và yêu cầu mọi đồ hoạ nhất quán một kiểu dù do nhiều AI làm | Product Owner yêu cầu | 2026-12-28 | 0009 |
| G17 | `docs/art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md` là nguồn duy nhất về định hướng hình ảnh cho Claude, Antigravity và mọi công cụ khác. Tên phong cách: "Cute Stylized Anime Fantasy + 3D Cel-Shaded Environment". Gồm 12 luật STYLE-01 đến STYLE-12; tránh DOF quá mức, thay cụm "DOF nổi bật" trước đây. **Nội dung tài liệu đang chờ Product Owner xem lại** *(bản theo G25 có hiệu lực từ khi Product Owner merge PR 14, theo C10)* | Product Owner cần một tài liệu chung để mọi công cụ làm đồ hoạ nhất quán | Product Owner yêu cầu | 2026-12-28 | 0009, 0010 |
| G18 | Quy trình bắt buộc khi tạo hoặc sửa hình: đọc guide, xem ảnh mẫu gốc, đọc sổ đăng ký, viết PRE-FLIGHT SUMMARY; thiếu file thì dừng và hỏi. Hai ảnh trong `docs/art/references/` không được thay đổi, trừ khi Product Owner yêu cầu (lần đầu: G25). Hình mới vào `concept/` hoặc `review/`, chỉ vào `approved/` khi Product Owner duyệt rõ ràng. Mỗi tài sản có ID, thư mục riêng và `metadata.json` trong `assets/art/`. Godot bỏ qua thư mục này bằng `.gdignore`; hình đã duyệt được chép sang thư mục khác khi game cần dùng | Product Owner cần quản lý hình thống nhất và lâu dài giữa Claude, Antigravity và các công cụ khác | Product Owner yêu cầu | 2026-12-28 | |
| G13 | Camera của prototype: phương án B, khoảng cách 1.8x, góc nhìn xuống 22°, nhân vật khoảng 15% chiều cao màn hình, DOF LOW. *Góc và cỡ nhân vật được thay bởi G25; cảnh đo M0.2 cũng theo G25 từ G29.* | Thấy rộng hơn mà vẫn nhận ra nhân vật. Thay mục tiêu 8–12% nêu trước đó | Product Owner yêu cầu | 2026-12-27 | |
| G14 | Yêu cầu chuyển động nhân vật và 7 tình huống nghiệm thu ở mục 7.1 của TDD. Phải đề xuất kỹ thuật trước khi thay đổi lớn về AnimationTree, Skeleton hoặc điều khiển. Chỉ trong prototype M0.2, không mở rộng sang gameplay *Phần xoay mượt được thay bởi G29.* | Mẫu đi bộ đầu tiên chưa đạt. Người chơi phải thấy mình đang điều khiển một nhân vật RPG thật sự. Chỉ tham khảo nguyên tắc chuyển động của Pokémon Black 2, không sao chép sprite hoặc tài nguyên | Product Owner yêu cầu | 2026-12-27 | 0010 |
| G19 | Duyệt chuyển động của nhân vật chính theo video 7 tình huống `7_tinh_huong_nghiem_thu.mp4` ngày 2026-12-28. Chỉ duyệt chuyển động, chưa duyệt ngoại hình. Chỉ đưa vào prototype khi ngoại hình mới đã sẵn sàng *Chuyển động 3D, dừng theo G29; dáng đi đang dùng: G27.* | Ngoại hình hiện tại là mẫu thô, nên thay hình trước rồi đưa vào một lần sẽ gọn hơn | Ngoại hình mới của nhân vật chính sẵn sàng | 2026-12-28 | 0010 |
| G20 | Duyệt bộ 6 ảnh Aris (CHAR-001) trong `approved/` ngày 2026-12-28 làm ngoại hình chính thức của nhân vật chính: "bộ ảnh aris tôi duyệt ok nhé". Thay phần "ngoại hình chưa duyệt" trong G1, G19 và ADR-0010. Chưa duyệt model 3D | Có mẫu chính thức để dựng model 3D | Product Owner yêu cầu | 2026-12-28 | 0010 |
| G21 | Hướng ưu tiên để làm model 3D Aris (T-001) là Hybrid: AI hỗ trợ tạo hình ban đầu nếu phù hợp, artist hoặc chuyên gia 3D kiểm soát topology, geometry và deformation, Claude Code tích hợp Godot, shader và kiểm thử. Giữ bộ 27 xương, idle 3,0 giây và walk 0,60 giây. **Chưa duyệt thuê artist, mua công cụ hoặc tạo model** *Dừng theo G29.* | Product Owner chọn hướng này sau khi xem so sánh các cách làm | Sau báo cáo năng lực của Antigravity | 2026-12-28 | 0010 |
| G22 | Đồng ý định hướng Kịch bản 2 – Hybrid của T-002: artist 3D dựng Aris bằng Blender làm mẫu gốc humanoid, nhân vật sau dùng lại bộ 27 xương, rig và animation; Antigravity làm 2D; Claude Code tích hợp Godot và rendering. **Chưa thuê artist, chưa mua công cụ, chưa tạo asset mới** *Dừng theo G29.* | Product Owner đồng ý sau khi nhận báo cáo T-002 PART A | Sau khi xem PART B ([T-002](../handoffs/T-002_humanoid_reuse/task.md)) | 2026-12-28 | 0010 |
| G23 | Mô hình đồ họa Hybrid (2D + 3D), animation ưu tiên 2D Sprite Animation. Visual Style Guide giữ nguyên hoàn toàn. Với nhân vật và sinh vật làm mới, thay phần "model 3D" trong G1; outline, màu và môi trường 3D giữ nguyên. Phần 3D đã có (G19, G21, G22, bộ 27 xương) được giữ lại, không làm tiếp nếu Product Owner chưa yêu cầu. Hai câu sau "giữ nguyên hoàn toàn" là cách đọc của Claude, nêu rõ trong ADR-0011. **Chưa duyệt sprite nào.** *Dáng mũm mĩm, STYLE-03 và cỡ nhân vật: xem G25* *Phần 3D giữ lại để dùng sau: nay dừng hẳn, theo G29.* | Product Owner chốt định hướng sản xuất asset. Trước đó đã nêu cách làm 27 xương quá tốn công và token cho khoảng 100 nhân vật | Sau asset sprite đầu tiên đi hết quy trình C18 | 2026-12-28 | 0011 |
| G24 | Đồng ý dáng Aris mũm mĩm (khoảng 2,5 đầu) khi đứng và đi trong ARIS-2D-001 bản 2, dùng cho bản demo: "ok tôi thấy dáng này rất đẹp cả lúc đi đứng nữa bắt tay vào làm demo được rồi đó". Demo dùng luôn camera của bản đó (nhân vật khoảng 27% chiều cao màn hình). **Chưa duyệt khung hình nào làm asset chính thức.** *Dáng và cỡ này thành chuẩn chung theo G25* | Product Owner yêu cầu dáng và góc nhìn này theo ảnh mẫu | Khi quyết định dáng này có thành chuẩn chung không | 2026-12-28 | 0011 |
| G25 | Chuẩn mới cho mọi hình làm mới: nhân vật mũm mĩm, cao khoảng 2,5 đầu (thay 4–5 đầu ở STYLE-03), khoảng 27% chiều cao màn hình, camera nhìn xuống khoảng 28° (thay 15% và 22° ở G13). Ảnh mẫu nhân vật mới cắt từ ảnh Product Owner gửi ngày 2026-12-28; ảnh mẫu môi trường mới là cảnh hồ của bản demo, không có người. Ảnh cũ lưu ở `docs/art/references/archive/`. Bộ ảnh Aris đã duyệt (G20) vẫn dùng cho mặt, tóc, trang phục và màu. Lời Product Owner: "kích thước nhân vật mới mà hôm qua tôi chốt với bạn", "update hình dáng nhân vật mới và cảnh quan lúc ko có người cho nó đi". Các con số và việc áp dụng cho mọi nhân vật người là cách đọc của Claude, có hiệu lực khi Product Owner merge | Product Owner thấy dáng này đẹp cả khi đứng và khi đi, và yêu cầu mọi tài liệu khớp với điều đã chốt | Product Owner yêu cầu | 2026-12-29 | 0011 |
| G26 | Với CHAR-002 PROFESSOR_VANCE, dùng phương án hybrid cho reference sheet: ảnh Nexus là nguồn chuẩn về nhận diện nhân vật (mặt, tóc, tỷ lệ chibi, outfit, sách, đèn lồng, bảng màu); ảnh Antigravity là nguồn chuẩn về bố cục panel, nhóm layer và cách ghi nhãn. Sản phẩm kết hợp chỉ là production reference; Antigravity vẫn phải tạo các PNG RGBA độc lập, đúng canvas/tọa độ/pivot và composite kiểm chứng; Claude Code review kỹ thuật và asset. Quyết định này không phê duyệt artwork cuối cùng hoặc layer animation-ready | Giữ nhất quán identity đã duyệt trong khi tận dụng cách trình bày layer sheet rõ ràng | Khi PO duyệt một reference mới thay thế hoặc đổi concept CHAR-002 | 2026-12-29 | |
| G27 | Dáng đi của Aris trong demo là chuẩn cho nhân vật biết đi: "nhân vật chính đang di chuyển rất đẹp và tự nhiên". Demo dùng bản xuất nét của đúng dáng đó: "bản nét hơn đẹp quá, bạn ghi lại kinh nghiệm dựng hình đi để lần sau còn dựng chuẩn như này nhé". Cách làm ghi ở [WALK_ANIMATION_GUIDE](../art/WALK_ANIMATION_GUIDE.md). | Giữ chất lượng đồng đều cho các nhân vật sau | Có nhân vật thứ hai biết đi | 2026-12-29 | 0011 |
| G28 | Duyệt hoạt ảnh đứng và đi của Aris bản nét, và hoạt ảnh đứng, nói chuyện của giáo sư Vance (tay ôm sách, có đèn lồng) làm bản chính thức trong game: "cho hoạt ảnh của cả 2 vào bản chính thức luôn tôi duyệt nhé". Thay câu "chưa duyệt khung hình nào" ở G24. Chỉ gồm đúng các file ở `assets/characters/aris/` và `assets/characters/vance/`; bộ sáu ảnh tham chiếu của Vance và các sinh vật chưa được duyệt. Với hoạt ảnh này, hình của Vance được giữ nguyên nên không cần bộ layer rời nêu ở G26 (cách đọc của Claude) | Product Owner đã xem video trong game | Khi đổi hình hoặc dáng đi của hai nhân vật | 2026-12-29 | 0011 |
| G29 | Không dùng nhân vật 3D nữa: "tôi đồng ý ko dùng nhân vật 3D nữa quá phức tạp". Bài đo trên Redmi (bài 1 và bài 2) dùng Aris 2D đã duyệt (G28), camera theo G25, thay điều kiện của G16. Môi trường và đồ vật vẫn là 3D cel shading. T-001, T-002 và bộ 27 xương dừng, giữ làm lịch sử, không xóa. Ba điểm sau là cách đọc của Claude, có hiệu lực khi Product Owner merge: áp dụng cho cả NPC và sinh vật; bỏ yêu cầu xoay mượt ở G14 và TDD 7.1, nhân vật đổi hướng bằng cách chuyển giữa 4 hướng vẽ như bản demo; G15 không còn cần đo | Nhân vật 3D quá phức tạp | Product Owner yêu cầu | 2026-12-29 | 0011 |
| G16 | Tạm dừng đo hiệu năng trên điện thoại, chờ nhân vật chính 3D rồi mới đo bài 1 và bài 2 *Được thay bởi G29.* | Bài đo đang dở (2/12 cấu hình) dùng nhân vật 2D, nên số liệu không đại diện cho nhân vật 3D | Nhân vật chính 3D được duyệt và đã vào prototype | 2026-12-28 | 0010 |
| G2 | Thử Mobile trước, bắt buộc so với Compatibility trên Android thật | Mobile có sẵn DOF, nhưng hiệu ứng đồ họa không đủ để quyết định; phải xét cả hiệu năng và nhiệt độ | Có kết quả M0.2 | 2026-12-26 | 0002 |
| G4 | Dùng bài đo và ngưỡng ở mục 4 của báo cáo M0.1 | So sánh công bằng, quyết định bằng số đo | Có thêm thiết bị thử | 2026-12-27 | 0002 |
| G8 | M0.2 đo thêm Average FPS, 1% Low, P95, RAM, nhiệt độ và pin nếu đo được; ba mức DOF (OFF, LOW, HIGH); hai cấu hình ánh sáng (Day, Night) | FPS trung bình che mất hiện tượng giật và nóng máy. DOF và đèn là phần tốn nhất của phong cách này | Có kết quả M0.2 | 2026-12-27 | 0002 |
| G6 | Dùng placeholder có license phù hợp | Chưa có artist | Có artist | 2026-12-26 | |

### Đã được thay (chỉ để tra cứu)

| ID | Quyết định cũ | Vì sao lúc đó | Được thay bởi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| G1 cũ | Phong cách theo hướng Octopath Traveler: pixel art, môi trường 3D, ánh sáng và DOF nổi bật | Định hướng hình ảnh ban đầu của Product Owner | Bản nét rõ 2D bên dưới. Chỉ phần pixel art thay đổi | 2026-12-26 | 0002 |
| G1 cũ (2D nét rõ) | Người, NPC và sinh vật vẽ 2D nét rõ, màu đậm, trong môi trường 3D | Người và sinh vật cùng một phong cách nên đồng bộ | G1. Outline và màu giữ nguyên, hình vẽ 2D đổi thành model 3D. *Từ G23 và G29, quay lại hình 2D nét rõ* | 2026-12-27 | 0009 |

## Nền tảng

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| P1-W | Windows là nền tảng phát hành chính thức | Product Owner quyết định. Có máy để build và kiểm thử ngay | Không dự kiến | 2026-12-27 | 0008 |
| P1-A | Android là nền tảng phát hành chính thức | Product Owner quyết định. Có điện thoại thật để kiểm thử ngay | Không dự kiến | 2026-12-27 | 0008 |
| P2 | Màn hình ngang là hướng duy nhất trên Android trong initial scope | Product Owner chọn. Dùng chung bố cục với Windows, chỉ cần thiết kế một giao diện | Sau initial scope | 2026-12-27 | 0008 |
| P3 | Thử trên Redmi K100 Pro Max | Là máy Android duy nhất hiện có. Đây là máy cao cấp, không đại diện cho máy phổ thông | Có máy tầm trung hoặc yếu | 2026-12-27 | 0008 |
| P1-I | iOS là nền tảng phát hành chính thức | Product Owner quyết định. iOS không bị loại khỏi phạm vi sản phẩm | Không dự kiến | 2026-12-27 | 0008 |
| P1-B | Hoãn việc build và kiểm thử iOS | Có iPhone và iPad nhưng chưa có Mac. Godot chỉ export iOS trên macOS có Xcode | Có môi trường macOS và Xcode | 2026-12-27 | 0008 |
| P8 | Một codebase dùng chung cho ba nền tảng, thiết kế đa nền tảng ngay từ đầu | Tránh phải viết lại UI, save và input khi làm iOS | Không dự kiến | 2026-12-27 | 0004, 0008 |
| P10 | Áp dụng các yêu cầu đa nền tảng ở mục 9 của TDD từ M0.3 trở đi. M0.2 giữ nguyên phạm vi Windows và Android | Product Owner yêu cầu. Không over-engineer hoặc tạo abstraction không cần thiết | Không dự kiến | 2026-12-27 | 0008 |
| P11 | iOS Release Gate: phải build trên macOS/Xcode, cài và kiểm thử trên iPhone và iPad thật trước khi phát hành iOS | Kết quả trên Windows và Android không chứng minh được iOS | Không dự kiến | 2026-12-27 | 0008 |
| P12 | Android và iOS (iPhone và iPad) đều dùng màn hình ngang | Product Owner quyết định. Một hướng màn hình cho cả ba nền tảng | Không dự kiến | 2026-12-27 | 0008 |
| P13 | Chạy thử một bản iOS rút gọn ngay khi có macOS/Xcode hoặc dịch vụ build macOS, trước khi sản xuất nội dung | Phát hiện lỗi riêng của iOS sớm, khi còn dễ sửa | Có môi trường build macOS | 2026-12-27 | 0008 |
| P6 | Kênh phát hành dự kiến: Steam, Google Play và App Store. Là định hướng, chưa cam kết | Khớp với ba nền tảng phát hành chính thức | Trước Phase 6 | 2026-12-27 | |

### Đã được thay (chỉ để tra cứu)

| ID | Quyết định cũ | Vì sao lúc đó | Được thay bởi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| P1-W cũ | Windows là nền tảng được kiểm thử và nghiệm thu | Product Owner có máy Windows | P1-W | 2026-12-27 | 0003 |
| P1-A cũ | Android là nền tảng được kiểm thử và nghiệm thu | Product Owner có điện thoại Android thật | P1-A | 2026-12-27 | 0003 |
| P1-I cũ | iOS: Deferred for validation, không nằm trong cam kết nghiệm thu | Khi đó chưa xác nhận có Mac hoặc iPhone | P1-I và P1-B | 2026-12-27 | 0003 |
| P8 cũ | Giữ code dùng chung không phụ thuộc nền tảng, để mở rộng sang iOS sau này | iOS khi đó chưa phải nền tảng chính thức | P8 | 2026-12-27 | 0003, 0004 |

## Kiến trúc

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| A1 | 4 lớp: Presentation, Application, Domain, Infrastructure. Domain độc lập với UI và Scene Tree | Luật chơi kiểm thử được mà không cần mở scene. Đổi giao diện không làm hỏng luật chơi. AI và người chơi dùng chung luật | Kiến trúc cản trở việc làm tính năng, có ví dụ cụ thể | 2026-12-27 | 0004 |
| A7 | Không over-engineering, không tạo abstraction chưa cần | Giữ dự án một người có thể bảo trì | Không dự kiến | 2026-12-27 | 0004 |
| A5 | Sinh vật theo Definition/Instance, data-driven | Thêm loài bằng dữ liệu. Cân bằng một loài áp dụng cho mọi cá thể. Save gọn hơn | Không dự kiến | 2026-12-26 | 0006 |
| A10 | Luật chiến đấu (gồm hệ), thu phục, AI và tiến hóa là các phần thay được, chọn ở một chỗ, không gắn vào phần lõi. Loài, chiêu, vật phẩm là dữ liệu. Save, ID, thứ tự xử lý lượt và đội hình giữ cố định. Nội dung thay thế cũng phải là bản gốc hoặc có giấy phép. Không cho phép làm sớm tính năng đang hoãn (V2) | Product Owner: "tôi ko muốn những phần đó gắn chặt vào code toàn cục, tôi muốn nó linh hoạt để thoải mái sáng tạo theo ý muốn". Duyệt bằng cách chọn "Duyệt" trên thẻ quyết định | Giao diện không đủ cho một thiết kế mới | 2026-12-31 | 0013 |

## Save

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| A3 | JSON là định dạng save chính, không lưu trực tiếp Godot Resource | JSON dễ đọc, dễ kiểm tra và migration. Resource có thể kèm script nên không an toàn với file người dùng sửa được | Đo được JSON quá chậm hoặc quá lớn | 2026-12-27 | 0005 |
| A2 | Bắt buộc có `save_version`, stable ID, validation, backup, atomic write và migration | Người chơi không mất tiến trình khi game cập nhật hoặc bị tắt giữa lúc lưu | Không dự kiến | 2026-12-27 | 0005 |
| A8 | Không lưu Node reference, array index hoặc absolute path | Các giá trị này thay đổi khi scene, dữ liệu hoặc máy thay đổi, làm hỏng save | Không dự kiến | 2026-12-27 | 0005 |
| A9 | Có test cho save hỏng, ghi bị ngắt và migration | Đây là những lỗi gây mất dữ liệu | Không dự kiến | 2026-12-27 | 0005 |

## Online

Nguồn: Product Owner, 2026-12-29: "tôi đồng ý cả 6 ý kiến trên", và "mình trực tiếp duyệt làm online nhé. dù cho có làm off từ đầu thì cũng phải thiết kế trước để sau khớp pvp online". Chi tiết ở ADR-0012.

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| O1 | Duyệt hướng làm online: bản đầu chơi đơn, offline; PvP online là dự án riêng sau Vertical Slice. **Chưa bắt đầu dựng máy chủ.** Thứ tự và thời điểm này là cách đọc của Claude, có hiệu lực khi Product Owner merge | Vòng chơi cần được chứng minh trước khi trả chi phí máy chủ và vận hành | Vertical Slice hoàn thành | 2026-12-29 | 0012 |
| O2 | Chơi cốt truyện không cần mạng | Mất mạng hoặc máy chủ tắt thì vẫn chơi được | Product Owner yêu cầu | 2026-12-29 | 0012 |
| O3 | Trong PvP, máy chủ quyết định kết quả | Người chơi không tự sửa được máu hoặc sát thương | Không dự kiến | 2026-12-29 | 0012 |
| O4 | Lưu trận PvP sau mỗi lượt, thay đề xuất 45 giây | Máy chủ sập không làm mất đòn đã đánh | Có số đo cho thấy quá chậm | 2026-12-29 | 0012 |
| O5 | Mất kết nối trong PvP: chờ 30 giây mỗi lần, tối đa 60 giây cả trận, quá hạn thì thua | Đủ để vào lại, nhưng không ai câu giờ được | Sau đợt bạn bè chơi thử | 2026-12-29 | 0012 |
| O6 | Bắt đầu với một máy chủ và PostgreSQL. Không so sánh cả 12 công nghệ | Một người khó vận hành nhiều hệ thống, và quy mô chưa có | Số đo cho thấy không đủ | 2026-12-29 | 0012 |
| O7 | Thiết kế bản offline sẵn cho PvP theo bảng quy tắc M1 và M2 trong ADR-0012. M1 thêm vào save ID sinh vật toàn cục và `content_version` | Sửa sau khi đã phát hành sẽ tốn công và phải chuyển đổi save của người chơi. Các quy tắc M2 là cách Claude cụ thể hóa yêu cầu "thiết kế trước", có hiệu lực khi Product Owner merge | Khi lập kế hoạch M1 và M2 | 2026-12-29 | 0012 |
| O8 | Lần mở online đầu tiên chỉ cho bạn của Product Owner chơi thử: "game online mình tạm chỉ mở cho bạn mình chơi thử". Trước khi mở rộng sẽ hỏi ý kiến ChatGPT và Claude | Thử ở quy mô nhỏ trước | Trước khi mở rộng hoặc phát hành | 2026-12-29 | 0012 |

## Vertical Slice

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| V1 | Có đủ Movement, NPC Interaction, Quest cơ bản, Wild Encounter, Turn-based Battle, Wild Battle AI cơ bản, Capture, Party Management, Save/Load | Phải chứng minh vòng chơi hoàn chỉnh, không chỉ một khu vực đi lại được | Không dự kiến | 2026-12-27 | |
| V11 | Làm bản demo trước khi M0.2 xong: trọn vòng chơi của V1, nội dung nhỏ, sinh vật và NPC dùng hình tạm có sẵn. Với riêng bản demo, quyết định này thay điều kiện chờ của R2. Công thức chiến đấu (V6) và đội đầy (V7) chỉ là bản tạm | Product Owner chọn "Trọn vòng chơi, nội dung nhỏ" | Sau khi Product Owner chơi thử | 2026-12-28 | |
| V2 | Hoãn Inventory, XP và Leveling, Evolution, Shop, Trainer AI nâng cao | Giữ phạm vi nhỏ. Các hệ thống này không cần để chứng minh vòng chơi | Vertical Slice hoàn thành | 2026-12-27 | |
| V5 | Capture là hành động trong trận, chưa cần Inventory; XP và Leveling để sau | Chứng minh được Capture mà không phải làm hệ thống túi đồ | Khi làm Inventory | 2026-12-27 | |
| V4 | Wild Battle AI cơ bản, dùng chung Battle Engine với người chơi | Tránh hai bộ luật khác nhau, và chỉ phải test một nơi | Không dự kiến | 2026-12-27 | 0004 |
| V8 | Capture có xác suất thành công và thất bại, có xử lý khi party đầy | Capture là vòng lặp trọng tâm, và mọi kết quả phải có đường xử lý | Khi viết đặc tả Capture | 2026-12-27 | |
| V9 | Sinh vật dùng dữ liệu chiến đấu cố định | Chưa có XP và Leveling, đủ cho prototype | Khi làm XP và Leveling | 2026-12-27 | |
| V10 | Save/load phải đúng sau khi khởi động lại game | Tải lại trong cùng phiên chạy có thể che lỗi | Không dự kiến | 2026-12-27 | 0005 |

## Cộng tác giữa các AI

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| C1 | Claude là Primary Developer. ChatGPT là Architect, Antigravity là Visual Asset Producer và Researcher; cả hai chỉ được gọi khi cần. *Phần vai trò của Claude và Antigravity được thay bởi C14* | Tiết kiệm hạn mức, rõ trách nhiệm | Product Owner yêu cầu | 2026-12-28 | |
| C2 | AI tạo ra sản phẩm không tự nghiệm thu | Tránh bỏ sót lỗi của chính mình | Product Owner yêu cầu | 2026-12-28 | |
| C3 | Trao đổi qua `docs/handoffs/T-xxx/`, mỗi AI một file báo cáo. Quy trình ở [WORKFLOW](../WORKFLOW.md#ai-collaboration) | Không ghi đè nhau, dùng thư mục có sẵn | Sau task T-001 | 2026-12-28 | |
| C4 | Mỗi task chỉ có một AI được ghi tại một thời điểm. Giới hạn số lượt trao đổi | Tránh xung đột Git và tốn hạn mức | Sau task T-001 | 2026-12-28 | |
| C5 | `docs/decisions/` là nơi duy nhất lưu quyết định, chia nhỏ và có ID. Thiếu ngữ cảnh thì báo `MISSING_CONTEXT`, không đoán | Không có hai bản quyết định lệch nhau | Product Owner yêu cầu | 2026-12-28 | |
| C6 | Không xóa, ghi đè, di chuyển hoặc đổi tên file hiện có nếu Product Owner chưa duyệt cụ thể. Chính sách đầy đủ ở [AGENTS.md](../../AGENTS.md) | Bảo toàn dữ liệu dự án | Product Owner yêu cầu | 2026-12-28 | |
| C7 | Dùng CLI và gói thuê bao hiện có. Không phát sinh chi phí API nếu Product Owner chưa đồng ý | Kiểm soát chi phí | Product Owner yêu cầu | 2026-12-28 | |
| C8 | Chỉ viết script tự động khi quy trình thủ công chứng minh có nhu cầu. Chưa dùng SQLite hoặc orchestrator | Đơn giản, không làm chậm game | Sau task T-001 | 2026-12-28 | |
| C9 | Repository để Public | ChatGPT cần truy cập được repository | Product Owner yêu cầu | 2026-12-28 | |
| C10 | Thay đổi repo đi qua pull request; Product Owner merge là duyệt. AI không merge và không đẩy thẳng lên nhánh chung. Tên commit không phải bằng chứng duyệt. Chi tiết ở [WORKFLOW](../WORKFLOW.md#approval) | Duyệt bằng hành động thật, gắn với đúng danh sách file, làm được trên điện thoại | Product Owner yêu cầu | 2026-12-28 | |
| C11 | Không dùng `ai_state` ở MVP. Lời duyệt cho việc ngoài repo ghi trong `task.md` | Tránh nguồn trạng thái thứ hai mà ChatGPT không đọc được | Quy trình thủ công thực sự bất tiện | 2026-12-28 | |
| C12 | Bảng loại task và tài liệu bắt buộc đọc nằm trong [WORKFLOW](../WORKFLOW.md#required-reading-by-task-type), không tạo `ROUTING.md` | Một nơi để cập nhật, tiết kiệm token | Product Owner yêu cầu | 2026-12-28 | |
| C13 | Nexus là ChatGPT trong vai trò Architect | Hai tên cho cùng một vai trò dễ gây nhầm | Product Owner yêu cầu | 2026-12-28 | |
| C14 | Claude Code là Lead Developer: code, Godot và tích hợp asset, không tạo hoặc thay thế asset hình ảnh, model 3D, texture, rig hay animation. Antigravity phụ trách Art Production, gồm cả model 3D nếu công cụ hỗ trợ; nếu không đủ công cụ thì báo giới hạn và đề xuất pipeline khác. *Phần dựng ảnh ban đầu được thay bởi C19.* Chi tiết ở [AGENTS.md](../../AGENTS.md#roles-and-boundaries-c14-to-c19) | Hai bên đang chồng lấn việc tạo nhân vật 3D | Product Owner yêu cầu | 2026-12-28 | |
| C15 | Duyệt asset chỉ có hiệu lực với đúng asset được nêu. Duyệt bản 2D không phải là duyệt bản 3D, và không cho phép làm các asset liên quan. Product Owner duyệt mỹ thuật và nghiệm thu trong game | Tránh tự mở rộng phạm vi | Product Owner yêu cầu | 2026-12-28 | |
| C16 | Claude Code phụ trách shader viền, shader cel shading, rendering pipeline, ánh sáng và tích hợp material trong Godot. Antigravity phụ trách mesh, UV, texture, material input và thông số hình ảnh thuộc asset. Nexus và Product Owner định hướng và duyệt kết quả hình ảnh. Claude không tự thay đổi visual direction hoặc tự tạo asset để bù cho lỗi model | Phân vai C14 chưa nói ai lo shader | Product Owner yêu cầu | 2026-12-28 | |
| C17 | Claude là Lead Developer và Asset Reviewer: trả PASS hoặc REVISION_REQUIRED kèm lỗi cụ thể, không có quyền duyệt, không tham gia concept art hoặc tạo hình thuần túy. Antigravity là Asset Producer, không tự nghiệm thu. Nexus lập kế hoạch và viết Asset Specification, chỉ tham gia review khi có vấn đề kiến trúc, thiết kế hoặc bất đồng tiêu chí. *Phần dựng ảnh ban đầu: xem C19.* Bổ sung C14; thay phần Nexus duyệt kết quả hình ảnh trong C16 và phần "chỉ gọi khi cần" của ChatGPT trong C1 đối với Asset Specification | Tách người đặc tả, người làm, người kiểm tra và người duyệt; giảm token của Claude | Sau task asset đầu tiên | 2026-12-28 | |
| C18 | Trạng thái asset: PROPOSED → IN_PRODUCTION → READY_FOR_REVIEW → REVIEW_PASSED → APPROVED → INTEGRATED; lỗi thì READY_FOR_REVIEW → REVISION_REQUIRED → READY_FOR_REVIEW. Chỉ Product Owner quyết định APPROVED hoặc REJECTED. Chỉ sửa phần bị lỗi. Chỉ chuyển specification, manifest và báo cáo liên quan cho Claude, không chuyển hội thoại. Báo cáo số lượt sửa và token nếu có dữ liệu. Không tạo registry thứ hai. Chi tiết ở [WORKFLOW](../WORKFLOW.md#asset-pipeline) | Mỗi bước có một người chịu trách nhiệm, ít vòng lặp | Sau task asset đầu tiên | 2026-12-28 | |
| C19 | ChatGPT dựng ảnh ban đầu: "tôi thấy chatgpt dựng khung hình ảnh rất đẹp nên từ giờ dựng ảnh ban đầu cứ để nó làm nhé". ChatGPT vẽ concept và ảnh gốc; Antigravity tách lớp, làm sprite sheet và đóng gói file từ ảnh đã duyệt. Product Owner xác nhận cách chia này: "bạn hiểu rất đunga rồi nhé". Riêng việc Antigravity vẽ các góc còn lại là cách đọc của Claude, có hiệu lực khi Product Owner merge. Thay phần thiết kế và concept của Antigravity trong C14 và C17. Claude vẫn review, Product Owner vẫn là người duy nhất duyệt; ChatGPT không tự nghiệm thu ảnh của mình | Product Owner thấy ảnh ChatGPT dựng đẹp hơn | Product Owner yêu cầu | 2026-12-29 | |

## Tên và quy trình

| ID | Quyết định | Vì sao | Xem lại khi | Ngày duyệt | ADR |
|---|---|---|---|---|---|
| N1 | MONSTERBOUND là codename nội bộ, giữ tên repository | Đã có một game bắt quái vật tên "Monsterbound" trên itch.io, nên cần nghiên cứu tên khác | Trước khi công bố game | 2026-12-26 | |
| N3 | Không dùng cụm "HD-2D" khi quảng bá | Square Enix đã nộp đơn đăng ký nhãn hiệu cụm này | Có tư vấn pháp lý | 2026-12-27 | |
| R1 | Trước mỗi milestone phải trình bày kế hoạch, file thay đổi, rủi ro và acceptance criteria | Product Owner kiểm soát phạm vi trước khi có code | Product Owner yêu cầu | 2026-12-26 | |
| R4 | Công cụ và cache đặt ở ổ D. Không thay đổi vĩnh viễn biến môi trường, không cài plugin ngoài danh sách được duyệt | Ổ C còn ít dung lượng, và máy của Product Owner không bị thay đổi ngoài ý muốn | Product Owner yêu cầu | 2026-12-27 | |
| R3 | Đọc Decision Register và Decision Matrix trước khi làm việc, ghi trong `CLAUDE.md` | Tránh quên lý do của các quyết định cũ sau nhiều tháng | Không dự kiến | 2026-12-27 | |
| M0 | Đóng M0.1 theo Final Review | Các điều kiện kết thúc M0.1 đã đạt | Không dự kiến | 2026-12-27 | |
| M1 | Kế hoạch M0.2: phạm vi prototype, 12 cấu hình đo, bài đo nhiệt 20 phút, điểm dừng gửi ảnh | Kiểm chứng rủi ro đồ họa trước khi làm Foundation | Có kết quả M0.2 | 2026-12-27 | 0001, 0002 |
| M2 | Tải và cài công cụ theo Setup Guide phiên bản 2: Godot 4.7.2 và export templates, Temurin JDK 17, Android command-line tools, platform-tools, build-tools 36.1.0, GUT 9.7.1. Kiểm tra checksum trước khi dùng. Không cài SDK Platform, NDK, CMake, Gradle hoặc công cụ khác; nếu báo thiếu thì dừng và gửi nguyên văn thông báo. Không commit keystore hoặc mật khẩu | Chỉ cài phần thật sự cần cho M0.2 | Có lỗi hoặc thiếu thành phần | 2026-12-27 | |
| R6 | Bám theo [STORY_DESIGN_GUIDE](../design/STORY_DESIGN_GUIDE.md) khi làm cốt truyện, thiết kế game và các bước làm. Chỗ nào khác với quyết định đã duyệt thì theo quyết định đã duyệt | Product Owner cung cấp và đồng ý với tài liệu này | Product Owner đổi quyết định liên quan | 2026-12-27 | |
| R2 | Không mở rộng gameplay trước khi chứng minh được pipeline đồ họa | Đồ họa trên Android là rủi ro kỹ thuật lớn nhất | M0.2 hoàn thành | 2026-12-26 | |

Cột "Vì sao" ghi lý do Product Owner nêu, hoặc lý do trong đề xuất đã được duyệt.
