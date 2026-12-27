# ADR-0007: GUT và build tự động

- Status: Accepted (2026-12-27)
- Date: 2026-12-26
- Decision owners: Product Owner

## Context
Mỗi phần của Foundation phải có kiểm thử thực tế.

## Options considered
1. GUT 9.7.1: MIT, có bản riêng cho Godot 4.7.x, có dòng lệnh
2. gdUnit4 6.2.x: MIT, danh sách hỗ trợ có 4.7 và 4.7.1, thêm mock và báo cáo JUnit
3. Tự viết công cụ test

## Decision
Dùng GUT 9.7.1, pin phiên bản và lưu trong repo. Chạy test headless trên máy trước, đưa lên GitHub Actions khi có repo.

## Rationale
GUT đủ cho test domain và scene, và có bản dành riêng cho nhánh Godot đang chọn.

## Consequences
- Positive: Phát hiện lỗi sớm.
- Negative: Thêm một addon phải nâng cấp cùng engine.
- Risks: CI không thay được việc thử trên điện thoại thật.
- Follow-up work: Loại GUT khỏi bản phát hành. Khóa ký app không được commit.

## Validation
Một test đúng và một test cố ý sai cho kết quả như mong đợi, và lệnh trả mã lỗi khi có test sai.
