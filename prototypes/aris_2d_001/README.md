# ARIS-2D-001: Aris 2D trong cảnh 3D (thử nghiệm)

Thử nghiệm đã xong và thành hướng chính thức (G25, G28, G29). Bản game dùng nằm ở `assets/characters/aris/`; thư mục này giữ công cụ và cảnh thử gốc.

- **Chạy trong Godot 4.7.2:** mở `prototypes/aris_2d_001/aris_2d_001.tscn` rồi nhấn F6. Đi bằng mũi tên hoặc WASD, hoặc chạm giữ màn hình.
- **`aris_2d.tscn`:** nhân vật (CharacterBody3D, CollisionShape3D, Sprite3D, Shadow, AnimationController).
- **`scripts/clearing_builder.gd`:** dựng cảnh từ hình khối, mỗi cây, đá, đèn, cụm hoa là một node riêng.
- **`sprites/`:** khung hình tạm. File JSON ghi kích thước ô, đường chân và quãng đường của một vòng bước (tính theo chiều cao nhân vật).
- **`tools/build_sheet.py`:** cắt ghép khung hình từ ảnh đã duyệt, thu về dáng khoảng 2,5 đầu (Python, numpy, scipy, opencv, Pillow):
  `python build_sheet.py assets/art/characters/region_01/CHAR-001_ARIS/approved OUT_DIR`

Thay khung hình thật: giữ nguyên bố cục sheet (4 hàng down, up, left, right; 4 cột đứng yên rồi 6 cột đi) và sửa số trong JSON. Không cần sửa code.

Báo cáo: [docs/handoffs/ARIS-2D-001/report.md](../../docs/handoffs/ARIS-2D-001/report.md)
