# Nguồn và license của asset

| File | Nguồn | License |
|---|---|---|
| `placeholder/characters/*.png` | Bộ hình mẫu nét rõ trong thư viện dự án: `art_samples/2026-12-27_clean_line/` | Hình tạm cho prototype M0.2, chưa phải art chính thức (G7) |
| `placeholder/valley.scn` | Tạo bằng code: `scripts/prototype/bake_valley.gd`, chuyển từ cảnh mẫu trong cùng thư mục | Thuộc dự án, chỉ dùng cho prototype |
| `placeholder/icon.png` | Cắt từ `characters/lynx.png` bằng `bake_valley.gd` | Icon tạm |
| `prototypes/aris_2d_001/sprites/*.png` | Cắt ghép bằng `prototypes/aris_2d_001/tools/build_sheet.py` từ ảnh CHAR-001 đã duyệt | Hình tạm cho thử nghiệm ARIS-2D-001, chưa duyệt làm asset |
| `characters/aris/` và `CHAR-001_ARIS_walk_sheet_v01.*` | Dựng bằng `prototypes/aris_2d_001/tools/build_sheet.py` từ ảnh CHAR-001 đã duyệt (Antigravity, generate_image) | Đã duyệt làm asset (G28). Quyền dùng thương mại chờ Product Owner xác nhận |
| `characters/vance/` và tấm gốc `CHAR-002_PROFESSOR_VANCE_front_layers_v01.png` | Cắt bằng `tools/characters/build_standing_figure.py` từ tấm tách lớp Product Owner gửi ngày 2026-12-29, do ChatGPT tạo theo metadata của file | Đã duyệt làm asset (G28). Quyền dùng thương mại chờ Product Owner xác nhận |
| `placeholder/characters/aris_placeholder_sheet.png` | Bản sao của sheet `prototypes/aris_2d_001/`, demo bản 1 và 2 | Hình tạm, chưa duyệt làm asset |
