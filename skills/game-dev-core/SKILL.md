---
name: game-dev-core
description: "Thiết kế kiến trúc game, nhận diện engine (Godot 4, Unity 6, Unreal 5, Phaser, Three.js), lập trình fixed-timestep loop, signals, save system và Game Feel (coyote time, jump buffer, hitstop). Không dùng cho dựng mesh 3D trong Blender (dùng 3d-modeling-blender-gltf) hoặc làm web SaaS thường."
---

# Game Dev Core — Kiến Trúc Gameplay, Engine Router & Game Feel

Tổng hợp chuẩn thực chiến từ *gamedev-skills/awesome-gamedev-agent-skills* (hỗ trợ Godot 4, Unity 6, Unreal 5, Phaser, Three.js, PixiJS).

## 1. Nhận diện Engine tự động trước khi viết code

Kiểm tra file gốc của dự án để chọn đúng API phiên bản mới nhất (chi tiết xem `references/engine-router-and-feel.md`):
- `project.godot` → **Godot 4** (GDScript 2.0 typed, `@onready`, Signals, Resources, `_physics_process`).
- `Assets/` + `ProjectSettings/` → **Unity 6** (C#, `FixedUpdate` cho physics, ScriptableObjects, Input System mới).
- `*.uproject` → **Unreal Engine 5** (C++ / Blueprints, Enhanced Input, Gameplay Ability System).
- `package.json` có `phaser` / `pixi.js` / `three` → **Web Game** (TypeScript, fixed timestep accumulator, Canvas/WebGL cleanup).

## 2. Kiến trúc tách lớp bắt buộc (Không trộn Logic với Render)

1. **Input Layer:** Chuẩn hóa input thành hành động logic (`move_axis`, `jump_pressed`, `attack_pressed`) để hỗ trợ cả bàn phím, chuột, gamepad và mobile touch.
2. **Simulation / State Layer:** Chạy trong **Fixed Timestep** (`60Hz` hoặc `120Hz`) độc lập với tốc độ khung hình hiển thị; mọi biến động vị trí/vận tốc phải nhân với `dt` cố định.
3. **Decoupled Events / Signals:** Hệ thống không gọi chéo cứng vào nhau — UI lắng nghe signal/event (`health_changed`, `score_updated`, `enemy_died`) thay vì query trạng thái nhân vật mỗi frame.
4. **Data-Driven Config:** Lưu chỉ số nhân vật, vũ khí, màn chơi trong file dữ liệu (`Resource`, `ScriptableObject`, JSON) để cân bằng gameplay không cần sửa code.

## 3. Game Feel ("Juice") — Tạo cảm giác chơi đã tay

Với mọi game hành động / platformer / arcade, áp dụng ngay bộ 5 kỹ thuật cốt lõi:
- **Coyote Time (`80–120ms`):** Cho phép nhảy thêm một tích tắc sau khi vừa rời mép bục.
- **Jump / Action Buffering (`100–140ms`):** Ghi nhớ nút bấm ngay trước khi nhân vật chạm đất để hành động kích hoạt mượt không bị hụt.
- **Hitstop / Freeze Frame (`30–70ms`):** Khựng nhẹ đúng khoảnh khắc đánh trúng đòn mạnh để tạo sức nặng.
- **Camera Shake có suy giảm (Trauma-based):** Dùng `trauma²` và noise mượt, kèm tùy chọn tắt trong Settings cho người dễ chóng mặt.
- **Phản hồi đa giác quan:** Kết hợp flash trắng sprite/mesh + particle gọn + âm thanh pitch ngẫu nhiên (`0.92–1.08`) để không bị chói tai khi lặp lại.

## 4. Save System & Nghiệm thu Gameplay

- Lưu game bằng **Atomic Write** (ghi file tạm rồi rename) và luôn gắn `schema_version` trong JSON/binary save file để dễ migrate khi update game.
- Kiểm tra smoke test: game chạy mượt ở 60fps, không memory leak khi restart màn chơi nhiều lần, Pause/Resume dừng đúng timer và physics.
