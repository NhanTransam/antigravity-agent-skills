---
name: web-react-nextjs
description: "Viết, review và tối ưu ứng dụng React 19 & Next.js App Router: xóa async waterfalls, giảm bundle size, phân tách RSC/Client, Server Actions và chống re-render thừa. Không dùng cho cấu hình Postgres RLS (dùng web-supabase-postgres) hoặc chỉnh thẩm mỹ màu sắc (dùng web-ui-craft)."
---

# Web React & Next.js Engineering

Bộ quy tắc kỹ thuật sắp xếp theo **mức độ tác động giảm dần** (dựa trên *Vercel React Best Practices*, *Next.js App Router Patterns* và *Composition Patterns*).

## 1. Loại bỏ Async Waterfalls (CRITICAL)

- **Kiểm tra điều kiện đồng bộ trước khi `await`:** Nếu có điều kiện rẻ (check quyền, feature flag local, validate input), kiểm tra trước khi gọi `await`.
- **Chạy song song tác vụ độc lập:** Luôn dùng `Promise.all([...])` thay vì `await` nối tiếp cho các query/API không phụ thuộc nhau.
- **Đẩy `await` vào đúng nhánh cần dùng:** Không `await` ở đầu hàm nếu dữ liệu chỉ dùng trong 1 nhánh `if`.
- **Dùng `<Suspense>` để stream UI:** Tách phần dữ liệu chậm thành async Server Component riêng bọc `<Suspense fallback={<Skeleton />} />` thay vì chặn toàn trang.

## 2. Tối ưu Bundle Size (CRITICAL)

- **Tránh Barrel Imports (`index.ts`):** Import trực tiếp module con (ví dụ icon/chart/date helper) để tree-shaking hoạt động triệt để.
- **Dynamic Import cho component nặng:** Dùng `next/dynamic` (hoặc `React.lazy`) cho editor, chart, map, 3D canvas, modal ít mở.
- **Trì hoãn script bên thứ 3:** Chỉ tải analytics/chat widget sau khi hydration xong (`strategy="afterInteractive"` hoặc `lazyOnload`).
- **Preload theo ý định người dùng:** Preload chunk/data khi `onMouseEnter` hoặc `onFocus` trên các route/modal quan trọng.

## 3. Hiệu năng Server & RSC Boundaries (HIGH)

- **Mặc định là Server Component:** Chỉ thêm `'use client'` ở các leaf component thực sự cần state, browser API hoặc event handler.
- **Xác thực mọi Server Action như API Route:** Không tin tưởng UI ẩn nút — luôn kiểm tra session/role và validate payload bằng `zod` ngay đầu mỗi Server Action.
- **Giảm dữ liệu serialize từ Server sang Client:** Chỉ truyền đúng các field UI cần, không ném nguyên ORM record hay object nhạy cảm qua props của Client Component.
- **Khử trùng lặp query trong 1 request:** Dùng `React.cache()` cho hàm fetch/DB query được gọi ở nhiều Server Component trong cùng lượt render.
- **Tác vụ hậu kỳ không chặn response:** Dùng `after()` (Next.js) cho logging, analytics hoặc webhook sau khi đã trả kết quả cho user.

## 4. Data Fetching & Quản lý State (MEDIUM-HIGH)

- Phân loại đúng loại state trước khi chọn thư viện (chi tiết xem `references/state-and-data-matrix.md`):
  - **Server data:** RSC fetch / TanStack Query / SWR (tự động dedup & cache).
  - **Filter / Search / Pagination / Tab:** Lưu trong **URL Search Params** để share link và reload không mất trạng thái.
  - **UI state cục bộ:** `useState` / `useReducer`.
  - **Client state dùng chung nhiều nơi:** `Zustand` hoặc `Jotai` (tránh Context cho state thay đổi liên tục).

## 5. Chống Re-render thừa & Rendering Hygiene (MEDIUM)

- **Tính giá trị dẫn xuất ngay lúc render:** Không dùng `useEffect` + `setState` chỉ để đồng bộ dữ liệu tính được từ props/state khác.
- **Không định nghĩa component bên trong component khác:** Gây unmount/remount toàn bộ subtree mỗi lần render.
- **Tách tương tác nặng bằng `useTransition` / `useDeferredValue`:** Giữ ô nhập liệu mượt mà khi lọc danh sách lớn.
- **Tránh lỗi `0` bị render ra DOM:** Dùng toán tử 3 ngôi `count > 0 ? <Badge /> : null` thay vì `count && <Badge />`.
- **Dùng `content-visibility: auto`** cho danh sách dài (feed, comment, log) để trình duyệt bỏ qua layout/paint ngoài viewport.
- **Dùng functional `setState` (`prev => ...`)** và lazy initializer (`useState(() => computeExpensive())`).

## 6. Composition & TypeScript chuẩn mực

- Ưu tiên **Compound Components** (như `Card`, `Card.Header`, `Card.Body` hoặc `Dialog` + `DialogTrigger` + `DialogContent`) thay vì 1 component có 20 boolean props.
- Bật TypeScript `strict: true`, dùng `satisfies` cho config object, không dùng `any` (dùng `unknown` + type guard hoặc Zod schema).
