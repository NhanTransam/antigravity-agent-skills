# State Management & Next.js App Router Decision Matrix

## 1. Chọn đúng nơi lưu State

| Loại State | Công cụ chuẩn | Ví dụ |
| :--- | :--- | :--- |
| **Server / Remote Data** | RSC `fetch` / TanStack Query / SWR | Danh sách sản phẩm, hồ sơ user, chi tiết đơn hàng |
| **Navigation / Filter State** | URL Search Params (`useSearchParams` / `nuqs`) | `?q=iphone&page=2&sort=price_asc&tab=reviews` |
| **Form State** | `react-hook-form` + `zod` (hoặc Server Actions `useActionState`) | Form đăng ký, thanh toán, cài đặt tài khoản |
| **Local UI State** | `useState` / `useReducer` | Mở/đóng dropdown, accordion, hover preview |
| **Global Client State** | `Zustand` (store nhỏ) hoặc `Jotai` (atomic) | Giỏ hàng client, trình phát nhạc, trạng thái sidebar |
| **Transient High-Frequency** | `useRef` (không trigger re-render) | Tọa độ chuột, timer ID, scroll position |

## 2. Quy tắc ranh giới Server vs Client Component (Next.js App Router)

- **Giữ layout & page là Server Component** để fetch dữ liệu song song ngay trên server và giảm JS tải xuống trình duyệt.
- **Pattern "Donut" (Slot `children`):** Khi Client Component cần bọc nội dung Server Component (ví dụ `SidebarProvider` bọc `ServerPage`), hãy truyền qua `children` thay vì import trực tiếp Server Component vào file `'use client'`.
- **Async `params` & `searchParams` (Next.js 15+):** Luôn `await params` và `await searchParams` trong Page/Layout/Route Handler.
- **Lỗi Hydration:** Không đọc `window`, `localStorage`, `Date.now()` hoặc `Math.random()` trực tiếp trong nhánh render đầu tiên của Client Component. Dùng inline script cho theme/preference trước paint, hoặc cập nhật sau mount khi cần dữ liệu chỉ có trên browser.
