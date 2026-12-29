# PROJECT PROGRESS

**Last updated:** 2026-12-29  
**Overall status:** PRE-PRODUCTION

## Completed
- [x] Duyệt hướng offline trước, PvP online sau (O1 đến O8, ADR-0012, 2026-12-29).
- [x] Product direction selected: massive scope, HD-2D, Windows + Android. *(nền tảng nay gồm cả iOS, xem bên dưới)*
- [x] Initial GDD draft prepared.
- [x] Initial TDD draft prepared.
- [x] Starter repository documentation package prepared.
- [x] Kế hoạch tổng thể 4 bước được Product Owner duyệt (2026-12-26).
- [x] M0.1: duyệt Godot 4.7.2 cho prototype, GUT 9.7.1, bài đo renderer, phạm vi Vertical Slice chính và quy tắc dùng tên "HD-2D" (2026-12-27).
- [x] M0.1: duyệt kiến trúc 4 lớp, save bằng JSON, màn hình ngang và phạm vi Vertical Slice (2026-12-27).
- [x] Chiến lược nền tảng chính thức: Windows, Android và iOS đều là nền tảng phát hành, một codebase Godot (ADR-0008, 2026-12-27). Chỉ việc build và kiểm thử iOS được hoãn.
- [x] Tạo `docs/decisions/DECISION_REGISTER.md`.
- [x] Hoàn thiện ADR-0004, 0005, 0006; đồng bộ Decision Matrix, GDD và TDD.
- [x] Bổ sung chỉ số đo cho M0.2 và viết hướng dẫn cài đặt.
- [x] **M0.1 đã đóng.** Final Review và kế hoạch M0.2 được duyệt (2026-12-27).
- [x] Viết Visual Style Guide và các tài liệu trong `docs/art/`; gộp luật hình ảnh về một nơi; thêm ảnh mẫu gốc, sổ đăng ký, `assets/art/` và quy trình kiểm tra trước khi tạo hình (G17, G18, 2026-12-28). Bản theo G25 có hiệu lực từ khi Product Owner merge PR 14.
- [x] Đổi phong cách đồ họa: người, NPC và sinh vật vẽ 2D nét rõ, thay pixel art (ADR-0009, 2026-12-27). *(ngày 2026-12-28 từng đổi sang model 3D, ADR-0010; nay quay lại 2D theo G23 và G29, ADR-0011)*
- [x] Quy trình cộng tác ba AI bằng Markdown và chính sách không phá hủy (C1 đến C9, 2026-12-28). Bổ sung duyệt bằng pull request và bảng tài liệu bắt buộc đọc (C10 đến C13), và phân lại vai trò Claude, Antigravity (C14 đến C16).
- [x] Chốt vai trò và trạng thái asset pipeline (C17, C18), đồ họa Hybrid ưu tiên 2D Sprite Animation (G23, ADR-0011, 2026-12-28).
- [x] ChatGPT dựng ảnh ban đầu, Antigravity làm asset sản xuất từ ảnh đã duyệt (C19, 2026-12-29).
- [x] Sao lưu dự án và khôi phục thử: 552 file khớp, test 6/6 đạt. Vị trí ảnh và tài liệu: [DATA_LOCATIONS_AND_BACKUP.md](DATA_LOCATIONS_AND_BACKUP.md) (2026-12-28).
- [x] Demo: giáo sư Vance có hoạt ảnh, dùng nguyên hình mẫu của tấm ảnh (2026-12-29).
- [x] Demo: Aris bản nét, giữ nguyên dáng đi (G27); viết hướng dẫn dựng dáng đi (2026-12-29).
- [x] Product Owner duyệt hoạt ảnh của Aris và giáo sư Vance làm bản chính thức (G28, 2026-12-29).
- [x] Đưa tài liệu và code lên GitHub `tunganh1994/MONSTERBOUND` (Public, C9), thay đổi đi qua pull request (C10).
- [x] Rà soát toàn bộ tài liệu cho khớp các quyết định đến O8 và G29 (2026-12-29).
- [x] Ngừng nhân vật 3D: T-001, T-002 và bộ 27 xương dừng, giữ làm lịch sử (G29, 2026-12-29).

## In progress
- [ ] Review and approve GDD/TDD.
- [ ] M0 technical validation.
- [ ] **M0.2** (kế hoạch 8 bước)
  - [x] Bước 1: cài đủ công cụ theo Setup Guide, checksum khớp. Tạo project, thêm GUT 9.7.1. Smoke test headless đạt; test cố ý sai trả mã lỗi 1.
  - [x] Kiểm tra export: bản Windows debug chạy được. APK debug arm64 (target API 36) export được khi tắt Gradle và không có SDK Platform, chữ ký hợp lệ. Đã cài lên điện thoại ở bước 5.
  - [x] Bước 2: cảnh thử có Day và Night, nhân vật đi lại; 4/4 test đạt. Ảnh: `m0_2/windows_day.png`, `m0_2/windows_night.png`.
  - [x] **Điểm dừng:** Product Owner duyệt Art Direction và cho tiếp tục M0.2 (2026-12-27). Chưa duyệt Foundation, gameplay hoặc chất lượng đồ họa cuối cùng.
  - [x] Bước 3: chuyển cảnh thử sang phong cách đã duyệt; DOF ba mức và ba cách vẽ sprite bật tắt được trên cả hai renderer; 5/5 test đạt. Ảnh: `m0_2/windows_mobile_*.png`, `m0_2/windows_compatibility_*.png`, `m0_2/sprite_methods_dof_high.png`. Kết quả trên Windows, chưa chạy trên điện thoại:
    - Alpha Scissor dùng được trên cả hai renderer, viền hơi răng cưa.
    - Alpha Hash dùng được trên Mobile, nhưng hiện nền đen trên Compatibility (Godot chưa hỗ trợ, issue 103094).
    - Depth Pre-Pass cho viền mịn, nhưng trên Mobile bị DOF làm mờ nhân vật. Trên Compatibility với DOF tự làm thì nhân vật vẫn nét.
    - Trên Mobile, DOF HIGH làm nhân vật trong vùng nét hơi mềm đi; LOW thì không thấy.
    - Compatibility cộng đèn có bóng sáng hơn Mobile, nên đèn đó được giảm còn 33% để hai ảnh gần giống nhau.
  - [ ] Khóa ký release: chờ Product Owner tự tạo. Redmi K100 Pro Max đã nối được qua adb (HyperOS 4.0, Android 17, 1200x2608).
  - [x] Bước 4: công cụ ghi số đo ra CSV; 6/6 test đạt. Đã chạy bài 1 một lượt trên Windows: `m0_2/windows_test1/README.md`.
  - [ ] Bước 5: hai APK debug đã cài và chạy trên Redmi K100 Pro Max (Vulkan và OpenGL ES 3.2, 2608x1200). Màn hình ngang, nút, Day/Night, DOF và đi lại bằng chạm hoạt động (chạm giả lập qua adb). Ảnh: `m0_2/android_*.png`. Lỗi Alpha Hash và Depth Pre-Pass giống trên Windows.
    - Đo thử bản debug, đang cắm USB, Mobile Day LOW, 3 lượt: 111/108/107 FPS, GPU trung bình 8,6 đến 9,1 ms, pin lên 36,1 °C. **Không phải số liệu chính thức.** Compatibility cùng cấu hình, 1 lượt: 120 FPS, chạm trần 120 Hz. Máy vẫn khóa theo tần số quét dù game tắt VSync, và Compatibility không trả thời gian GPU trên máy này, nên khi chạm trần chỉ biết là đủ nhanh, không biết còn dư bao nhiêu.
    - Product Owner chọn hình mẫu (2026-12-27): `android_mobile_day.png` cho ban ngày, `android_compatibility_night.png` cho ban đêm. Đây là lựa chọn hình ảnh, chưa phải lựa chọn renderer.
    - Còn lại: Product Owner tự cầm máy thử và nhận xét.
  - [x] Điều chỉnh camera theo yêu cầu Product Owner (2026-12-27): *(nay thay bằng camera G25)* chọn **phương án B, 1.8x**, góc 22°, nhân vật khoảng 15% chiều cao màn hình (thay mục tiêu ban đầu 8 đến 12%). Mức cũ là 1.0x, 17°, 30%. Ảnh so sánh: `m0_2/camera/`. Test 6/6 đạt.
  - [ ] Bước 6: đo bằng Aris 2D đã duyệt, camera G25 (G29, thay G16). Cảnh đo đã đổi nhân vật và camera, 54/54 test đạt trên Linux; ảnh: `m0_2/hero_2d/` (GPU mô phỏng). Đo lại đủ 12 cấu hình từ đầu trên Redmi K100 Pro Max. Số liệu cũ (`m0_2/android_test1/`, `m0_2/android_test1_old_camera/`) dùng nhân vật và camera khác, chỉ để tham khảo.
  - [ ] Bước 7 và 8: chưa bắt đầu.

- Thử nghiệm ARIS-2D-001 (2026-12-28): Aris 2D trong cảnh 3D, bản 2 dáng mũm mĩm và camera như ảnh mẫu, chạy riêng tại `prototypes/aris_2d_001/`. Khung hình là hình tạm; chưa chạy trên Windows hoặc điện thoại. [Báo cáo](../handoffs/ARIS-2D-001/report.md). Product Owner đồng ý dáng này cho demo (G24).
- [ ] DEMO-001 (2026-12-28): demo trọn vòng chơi, nội dung nhỏ; bản 3 có hoạt ảnh chính thức của Aris và giáo sư Vance (G28), sinh vật và cảnh còn là hình tạm; 53/53 test đạt trên Linux, chưa chạy trên Windows hoặc điện thoại. [Báo cáo](../handoffs/DEMO-001/report.md). Chờ chạy trên máy thật.
- [x] Chuẩn hình mới (2026-12-29, G25): nhân vật khoảng 2,5 đầu, 27% chiều cao màn hình; hai ảnh mẫu gốc mới; các tài liệu đang dùng đã khớp. Còn theo tỷ lệ cũ: 6 ảnh Aris v01, chỉ dùng cho mặt, tóc, trang phục và màu.

## Current blockers / unknowns
- Renderer và phiên bản Godot cho Foundation chờ kết quả prototype.
- Android minimum device tier not defined; hiện chỉ có một máy cao cấp (Redmi K100 Pro Max).
- Chưa build hoặc kiểm thử iOS: có iPhone và iPad, chưa có macOS/Xcode.
- Chưa chứng minh được đồ họa (2D trong cảnh 3D) chạy đủ nhanh trên điện thoại.
- Combat formulas, type chart (V6) và cách xử lý party đầy (V7) chưa duyệt.
- Tiêu chí của M1, Foundation, chưa duyệt (R5).
- Region của giáo sư Vance, nhân vật chính cố định hay tùy chỉnh (S1), ngôn ngữ phát hành đầu tiên (S2) chưa quyết định.
- Project/world/creature names are provisional.

## Next action
1. Đo bài 1 trên Redmi K100 Pro Max bằng Aris 2D (G29), sau đó bài 2 và Godot 4.8.x.
2. Product Owner chơi thử DEMO-001 trên Windows và điện thoại.
3. Product Owner chọn renderer và phiên bản Godot, đóng M0.
4. Claude soạn kế hoạch M1, ChatGPT góp ý, Product Owner duyệt (R5).
