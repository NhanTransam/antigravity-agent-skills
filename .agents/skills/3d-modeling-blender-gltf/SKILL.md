---
name: 3d-modeling-blender-gltf
description: "Dựng model 3D tự động bằng Blender headless Python (bpy), chuẩn hóa transform/UV/PBR, xuất file glTF 2.0 (.glb) và tích hợp vào Three.js / React Three Fiber. Không dùng cho lập trình gameplay loop hoặc AI/physics trong game (dùng game-dev-core)."
---

# 3D Modeling & glTF Web/Game Pipeline (Blender `bpy` + Three.js)

Tổng hợp chuẩn từ *freshtechbro/blender-web-pipeline*, *viettranx/3dviz-pro-max*, *impertio-studio/three.js-claude-skill-package* và *CloudAI-X/threejs-skills*.

## 1. Quy ước hình học & đơn vị bắt buộc

- **Đơn vị thực tế:** `1 Blender Unit = 1 mét`.
- **Trục & Hướng chuẩn glTF 2.0:** Blender dùng `+Z up`, glTF/Three.js dùng `+Y up` — luôn bật `export_yup=True` khi xuất `.glb`.
- **Pivot (Origin):** Đặt tại tâm đáy (`Z = 0` ở mặt đất) cho nhân vật, nội thất, kiến trúc; đặt tại tâm khối cho vật phẩm xoay quanh trục (vũ khí, coin, hành tinh).
- **Transform sạch:** Trước khi export, bắt buộc chạy `Apply Rotation & Scale` để scale về `(1, 1, 1)` và tránh lỗi normal/physics.

## 2. Quy trình dựng & xuất model tự động (Headless Blender)

1. Viết script Python `bpy` dựng hình procedural hoặc dọn dẹp file `.blend` sẵn có, chạy không cần GUI:
   ```bash
   blender --background --python scripts/build_model.py
   ```
2. **Dọn mesh & kiểm tra topology:**
   - Gộp đỉnh trùng (`Merge by Distance`), tính lại normal hướng ra ngoài (`Recalculate Outside`), xóa mesh/material/image mồ côi.
   - Tránh n-gon phức tạp tại vùng khớp cử động (rigging/deformation); dùng quad sạch ở vùng uốn cong.
3. **UV & Vật liệu PBR chuẩn Metallic-Roughness:**
   - Mọi object có texture phải có UV map không chồng chéo (nếu bake lightmap/AO).
   - Dùng `Principled BSDF` chuẩn (Base Color, Metallic, Roughness, Normal, Ambient Occlusion) để tương thích 100% với glTF 2.0 và Three.js/Godot/Unity.
4. **Xuất `.glb` sạch & chụp ảnh preview kiểm lỗi:**
   - Dùng script chuẩn `scripts/export_clean_glb.py` để apply transform, dọn dữ liệu thừa, export `.glb` và tự động render ảnh góc 3/4 kiểm tra hình dáng.

## 3. Ngân sách Polygon & Texture (Chi tiết xem `references/3d-asset-budgets.md`)

- **Web 3D (Three.js / R3F):** Prop đơn giản < 5k tris, Hero product < 35k tris, tổng file `.glb` sau nén Draco/WebP < 3–5 MB.
- **Game Indie Realtime:** Character chính 15k–40k tris, prop môi trường 500–5k tris, texture kích thước lũy thừa của 2 (`512`, `1024`, `2048`).

## 4. Tích hợp vào Three.js / React Three Fiber

- Luôn bật `DRACOLoader` / `MeshoptDecoder` và `KTX2Loader` khi load model đã nén.
- Dùng `InstancedMesh` cho các vật thể lặp lại (cây cối, cột đèn, hạt, gạch) để gom hàng trăm vật thể thành 1 draw call.
- Luôn gọi `.dispose()` cho geometry, material và texture khi unmount component để tránh rò rỉ VRAM trên mobile.
