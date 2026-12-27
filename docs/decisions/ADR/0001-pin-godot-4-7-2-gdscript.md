# ADR-0001: Dùng Godot 4.7.2 Standard và GDScript

- Status: Accepted (2026-12-27, áp dụng cho prototype M0.2)
- Date: 2026-12-26
- Decision owners: Product Owner

## Context
Cần một phiên bản engine cố định để build trên Windows và Android cho kết quả ổn định.

## Options considered
1. Godot 4.7.2: đã có hai bản vá, còn được hỗ trợ
2. Godot 4.8: mới nhất (10/12/2026), chưa có bản vá
3. Bản .NET với C#: export Android của C# còn ở mức thử nghiệm theo tài liệu 4.7

## Decision
Dùng Godot 4.7.2 Standard cho prototype M0.2. Chỉ dùng GDScript, ưu tiên khai báo kiểu tĩnh. Cuối M0.2 chạy lại prototype trên bản 4.8.x mới nhất, rồi mới khóa phiên bản cho Foundation.

## Rationale
Bản này đã được vá, có GUT 9.7.1 tương ứng, và mặc định target API 36. Tại ngày 2026-12-26, 4.8 còn các báo cáo lỗi mở về đồ họa trên Android và Compatibility; xem báo cáo M0.1.

## Consequences
- Positive: Mọi máy dùng cùng một phiên bản.
- Negative: Phải nâng cấp sau này.
- Risks: Nâng cấp muộn có thể tốn công.
- Follow-up work: Quyết định 4.7.2 hay 4.8.x cho Foundation bằng một ADR mới.

## Validation
Mở project, chạy test headless và export được cả hai nền tảng bằng đúng bản 4.7.2.
