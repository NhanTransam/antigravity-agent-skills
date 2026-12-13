# 3D Asset Budgets & Export Checklist

## Ngân sách khuyến nghị theo nền tảng

| Mục tiêu | Triangles (Mesh) | Texture Max | Kích thước `.glb` sau nén | Draw Calls mục tiêu |
| :--- | :--- | :--- | :--- | :--- |
| **Web Mobile / E-commerce 3D** | 5k – 20k tris | 1024×1024 (WebP / KTX2) | ≤ 2 MB | ≤ 20 / scene |
| **Web Desktop Hero Showcase** | 20k – 50k tris | 2048×2048 (KTX2) | ≤ 5 MB | ≤ 50 / scene |
| **Game Indie PC (Godot / Unity)** | Hero: 15k–40k, Prop: 0.5k–5k | 2048px (Hero), 512–1024px (Prop) | Nén engine (VRAM-compressed) | ≤ 200–500 (batched) |

## Checklist kiểm tra trước khi bàn giao Model 3D
- [ ] Scale đã Apply về `(1, 1, 1)`, không có scale âm làm lật mặt (inverted normals).
- [ ] Face orientation toàn bộ hướng ra ngoài (không bị xuyên thấu khi bật Backface Culling).
- [ ] Đóng gói ORM texture (R=Ambient Occlusion, G=Roughness, B=Metallic) để giảm số lượng ảnh tải xuống.
- [ ] Có tối thiểu 2 mức LOD (`LOD0` gần, `LOD1`/`LOD2` xa) cho các mesh xuất hiện nhiều trong game/web 3D.
