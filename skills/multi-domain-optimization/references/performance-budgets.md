# Performance Budgets Across All 4 Domains

| Mảng | Chỉ số đo lường | Ngưỡng Đạt (Good) | Báo động (Cần tối ưu ngay) |
| :--- | :--- | :--- | :--- |
| **Web** | LCP / INP / CLS | ≤ 2.5s / ≤ 200ms / ≤ 0.1 | > 4.0s / > 500ms / > 0.25 |
| **Web** | Initial JS (gzipped) | ≤ 150 KB | > 350 KB |
| **Video Web** | Hero Loop MP4 (10–15s) | ≤ 3–4 MB | > 10 MB |
| **Video Social** | Loudness / True Peak | `-14 LUFS` / ≤ `-1 dBTP` | Clipping > `0 dBTP` hoặc nhỏ < `-20 LUFS` |
| **3D Web** | File `.glb` + Draw Calls | ≤ 3–5 MB / ≤ 30 draw calls | > 15 MB / > 100 draw calls |
| **Game 60fps** | Frame Time / GC Pause | ≤ 16.6ms (mục tiêu 12ms) / 0ms spike | > 16.6ms / tụt FPS khi spawn vật thể |
