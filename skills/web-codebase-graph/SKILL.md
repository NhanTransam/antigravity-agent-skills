---
name: web-codebase-graph
description: "Xây dựng bản đồ kiến trúc và đồ thị phụ thuộc (routes, hub modules, SQL schemas) cho dự án web nhiều file trước khi refactor lớn. Không dùng cho dự án nhỏ 1-2 file hoặc kiểm thử giao diện trình duyệt (dùng web-verify-qa)."
---

# Web Codebase Graph — Bản Đồ Kiến Trúc & Phụ Thuộc

Lấy cảm hứng từ *Graphify (`Graphify-Labs/graphify`)*: thay vì grep rời rạc và đoán mò khi sửa dự án web nhiều file, hãy lập **bản đồ đồ thị phụ thuộc (Dependency & Architecture Graph)** trước khi động tay refactor.

## 1. Khi nào kích hoạt

- Mở một repo web mới hoặc dự án đã có > 20 file nguồn.
- Chuẩn bị refactor lớn (đổi schema DB, đổi API contract, tách Server/Client component, nâng cấp Next.js/React).
- Cần tìm chính xác: "Nếu sửa component/hook/table X thì những trang và API nào bị ảnh hưởng?".

## 2. Quy trình lập Graph nhanh (Local & Deterministic)

1. Chạy script quét đồ thị kiến trúc đi kèm skill:
   ```bash
   node scripts/build_codebase_graph.mjs .
   ```
   (Nếu dự án đã cài `graphify` CLI gốc, có thể chạy trực tiếp `/graphify` hoặc `graphify` để sinh đồ thị AST đầy đủ kết hợp docs/PDF).
2. Đọc file kết quả `codebase-graph.json` và bản tóm tắt `CODEBASE_MAP.md` để nắm:
   - **Entrypoints & Routes:** Các trang (`app/**/page.tsx`, `pages/**`), API routes (`route.ts`), layouts.
   - **Hub Nodes (File trung tâm nhiều nơi import):** Các module có độ ảnh hưởng cao nhất (sửa phải cực kỳ cẩn thận).
   - **Dependency Edges (`EXTRACTED`):** Liên kết import/export thật trích xuất trực tiếp từ source code.
   - **Schema & Config Nodes:** `prisma/schema.prisma`, `supabase/migrations/*.sql`, `drizzle/**`, `package.json`.

## 3. Quy tắc gắn nhãn bằng chứng (Giống Graphify)

Khi báo cáo phân tích kiến trúc hoặc đánh giá tác động thay đổi:
- Gắn nhãn **`[EXTRACTED]`** cho mọi quan hệ đọc trực tiếp từ import, route file, SQL schema hoặc type definition.
- Gắn nhãn **`[INFERRED]`** cho quan hệ suy luận (ví dụ: string URL gọi ngầm qua `fetch('/api/orders')` hoặc convention đặt tên).
- Tuyệt đối không trộn lẫn suy đoán với bằng chứng AST/source thật.

## 4. Chiến lược Refactor an toàn dựa trên Graph

1. Xác định các **Leaf Nodes** (ít phụ thuộc ngược) để sửa trước.
2. Với **Hub Nodes** (nhiều file import), ưu tiên mở rộng tương thích ngược (backward-compatible) rồi migrate từng nhánh gọi.
3. Kiểm tra các file mồ côi (0 inbound edges và không phải route/entrypoint) để dọn dead code an toàn.
