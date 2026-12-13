---
name: web-tailwind-shadcn
description: "Xây dựng design system với Tailwind CSS v4 (@theme CSS-first), semantic tokens, shadcn/ui, Radix UI, CVA, dark mode và form accessibility. Không dùng cho animation timeline phức tạp (dùng web-motion-micro) hoặc viết API backend."
---

# Web Tailwind v4 & shadcn/ui Component System

Chuẩn hóa cách dựng Design System và Component Library hiện đại (tổng hợp từ *shadcn/ui official skill*, *Tailwind v4 patterns* và *Vercel components.build*).

## 1. Kiểm tra ngữ cảnh dự án trước khi viết code

Trước khi thêm component hoặc class mới, kiểm tra nhanh `package.json` và file CSS gốc:
- Tailwind phiên bản nào? (**v4** dùng `@import "tailwindcss";` + `@theme` trong CSS; **v3** dùng `tailwind.config.*`).
- Có `components.json` (shadcn/ui) không? Đang dùng thư viện icon nào (`lucide-react`, `tabler`, `phosphor`)?
- Nếu dự án đã có CLI shadcn, ưu tiên cài primitive bằng CLI (`npx shadcn@latest add ...`) rồi tùy biến token thay vì tự code lại logic Dialog/Popover/Select từ đầu.

## 2. Nguyên tắc Tailwind CSS v4 (CSS-First)

- **Định nghĩa Design Token bằng `@theme` và CSS variables:** Màu sắc, font, radius, shadow đặt tập trung trong `globals.css`.
- **Chỉ dùng Semantic Tokens trong component:** Viết `bg-background`, `text-foreground`, `text-muted-foreground`, `border-border`, `bg-primary text-primary-foreground` — **không hardcode mã hex** (`bg-[#121212]`) rải rác trong JSX.
- **Dark mode tự động qua biến CSS:** Đổi giá trị token trong `.dark { ... }` thay vì viết `dark:bg-... dark:text-... dark:border-...` dày đặc ở mọi thẻ HTML.
- **Dùng `gap-*` thay cho `space-y-*` / `space-x-*`** trong Flex và Grid để tránh lỗi margin khi có conditional element.
- **Ưu tiên Container Queries (`@container`, `@md:grid-cols-2`)** cho card và widget tái sử dụng ở cả sidebar hẹp lẫn trang rộng.

## 3. Chuẩn kiến trúc Component (CVA + `cn()`)

- Mọi component tái sử dụng đều:
  1. Nhận `className` và gộp bằng `cn(...)` (`clsx` + `tailwind-merge`).
  2. Hỗ trợ truyền tiếp thuộc tính HTML chuẩn (`React.ComponentProps<'button'>` trong React 19 — không cần `forwardRef` rườm rà nếu đã trên React 19).
  3. Dùng `class-variance-authority` (`cva`) cho `variant` và `size` rõ ràng.
  4. Gắn `data-slot="component-name"` để dễ styling/debug theo chuẩn shadcn mới.
- Tham khảo mẫu code chuẩn trong `references/component-patterns.md`.

## 4. Form & Accessibility bắt buộc

- Mọi ô nhập liệu phải có `<label htmlFor="...">` liên kết rõ ràng, thông báo lỗi gắn `aria-invalid` và `aria-describedby`.
- Nút chỉ có icon bắt buộc có `aria-label` (hoặc `<span className="sr-only">`).
- Luôn giữ `focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2` để điều hướng bàn phím rõ ràng.
- Kích thước vùng chạm tối thiểu trên mobile: **44×44px** cho button/link tương tác chính.
