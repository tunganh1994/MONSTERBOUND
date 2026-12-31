# M0.2 bài 1 trên Windows

Ngày 2026-12-27. GTX 1650, Godot 4.7.2, bản export debug, cửa sổ 1920x1061, VSync tắt, sprite Alpha Scissor. Mỗi cấu hình chạy một lượt: làm nóng 30 giây, đo 60 giây. Lượt này để kiểm tra công cụ đo; không dùng để chọn renderer cho Android.

| Renderer | Ánh sáng | DOF | Average FPS | 1% Low FPS | P95 (ms) | GPU (ms) | RAM trung bình (MB) | RAM cao nhất (MB) |
|---|---|---|---|---|---|---|---|---|
| Mobile | Day | OFF | 147 | 142 | 6.9 | 6.2 | 491 | 491 |
| Mobile | Day | LOW | 125 | 120 | 8.2 | 7.3 | 502 | 502 |
| Mobile | Day | HIGH | 75 | 73 | 13.5 | 12.7 | 503 | 503 |
| Mobile | Night | OFF | 112 | 107 | 9.2 | 8.3 | 484 | 484 |
| Mobile | Night | LOW | 100 | 96 | 10.2 | 9.4 | 479 | 483 |
| Mobile | Night | HIGH | 65 | 64 | 15.6 | 14.7 | 477 | 477 |
| Compatibility | Day | OFF | 136 | 127 | 7.6 | 7.2 | 266 | 266 |
| Compatibility | Day | LOW | 128 | 115 | 8.6 | 7.7 | 268 | 268 |
| Compatibility | Day | HIGH | 124 | 115 | 8.6 | 8.0 | 264 | 264 |
| Compatibility | Night | OFF | 103 | 93 | 10.6 | 9.6 | 266 | 266 |
| Compatibility | Night | LOW | 98 | 92 | 10.7 | 10.1 | 268 | 268 |
| Compatibility | Night | HIGH | 95 | 85 | 10.8 | 10.4 | 268 | 268 |

RAM là working set của tiến trình, lấy mỗi 10 giây. Số gốc: `summary.csv`, `frames_*.csv`, `ram.csv`. DOF của hai renderer dùng cách làm khác nhau, nên chi phí phải được xem cùng với hình ảnh.

Chạy lại: export bản Windows, rồi chạy `tools/benchmark/run_windows.ps1 -Output <thư mục>`.
