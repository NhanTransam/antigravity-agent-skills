---
name: multi-domain-optimization
description: "Đo lường và tối ưu dung lượng, tốc độ tải, bitrate và FPS cho Web (bundle/CWV), Video (FFmpeg CRF/codec), Model 3D (gltf-transform Draco/Meshopt/WebP/KTX2) và Game (16.6ms frame budget, pooling). Không dùng khi dựng tính năng mới từ đầu chưa có bản chạy baseline."
---

# Multi-Domain Optimization — Tối Ưu Hóa Theo Quy Trình Đo Lường

Nguyên tắc vàng cho mọi mảng: **Đo trước (Baseline) → Xác định nút cổ chai lớn nhất → Tối ưu có mục tiêu → Đo lại (Before vs After)**. Tuyệt đối không tối ưu mò khi chưa có số liệu.

## 1. Tối ưu Web (Frontend & Full-stack)

- **Đo trước:** Lighthouse (Mobile preset), `next/bundle-analyzer` hoặc `vite-bundle-visualizer`, Chrome DevTools Performance trace.
- **Đòn bẩy lớn nhất (theo thứ tự):**
  1. Xóa waterfall request bằng `Promise.all` và streaming `<Suspense>`.
  2. Giảm JS bundle: bỏ barrel import, dynamic import module nặng, nén ảnh hero sang AVIF/WebP với `fetchpriority="high"`.
  3. Giảm main-thread blocking & re-render thừa (xem thêm `web-react-nextjs` và `web-quality-seo-perf`).

## 2. Tối ưu Video & Media (Dung lượng nhẹ, giữ độ nét)

- Chạy script có sẵn để nén video chuẩn web hoặc rút gọn model 3D:
  ```bash
  bash scripts/optimize_media_and_3d.sh video-web input.mp4 output_web.mp4
  ```
- **Quy tắc chọn codec:**
  - Tương thích tối đa mọi thiết bị: **H.264 (`libx264`, `-crf 20–24`, `-pix_fmt yuv420p`, `-movflags +faststart`)**.
  - Nén sâu giảm 30–50% dung lượng (archive / modern web): **H.265 (`libx265`)** hoặc **AV1 (`libsvtav1`)**.
  - Video nền web tự chạy lặp: tắt âm thanh (`-an`), giới hạn 720p–1080p 24–30fps, giữ < 4 MB.

## 3. Tối ưu Model 3D (`.glb` / `.gltf` cho Web & Game)

- Dùng pipeline `gltf-transform` (qua script `scripts/optimize_media_and_3d.sh glb input.glb output.glb`):
  1. `dedup` + `prune`: xóa vertex/material/node trùng lặp và không dùng.
  2. `resize` + `webp` (hoặc `ktx2` ETC1S/UASTC): giảm kích thước texture xuống ≤ 1024px–2048px và nén VRAM.
  3. `draco` (tối ưu file tải mạng cho static mesh) hoặc `meshopt` (tối ưu tốc độ giải nén & mesh có skinning/animation).
  4. Tạo LOD và gom vật thể lặp bằng `InstancedMesh` / GPU Instancing.

## 4. Tối ưu Game Realtime (Mục tiêu 60fps = 16.6ms / frame)

- **CPU Bound (Logic/Physics/GC):**
  - Dùng **Object Pooling** cho đạn, particle, enemy, popup damage — **0 cấp phát bộ nhớ (`new`/GC spike)** trong vòng lặp `Update`/`_process`.
  - Bật sleeping bodies & collision layer mask để physics không kiểm tra va chạm vô ích.
  - Chia nhỏ tác vụ nặng (pathfinding A*, sinh map procedural) qua nhiều frame (time-slicing).
- **GPU Bound (Draw Calls / Overdraw / Shaders):**
  - Gom material (texture atlas), bật Frustum Culling & Occlusion Culling.
  - Giảm số lượng lớp trong suốt (transparent overdraw) chồng lên nhau và giới hạn đèn realtime đổ bóng (shadow-casting lights).

Xem bảng ngưỡng chuẩn (budgets) cho cả 4 mảng tại `references/performance-budgets.md`.
