---
name: web-quality-seo-perf
description: "Tối ưu Core Web Vitals (LCP, INP, CLS), Technical SEO (metadata, OpenGraph, JSON-LD, sitemap), WCAG 2.2 AA accessibility và bảo mật frontend trước khi deploy. Không dùng cho nén file video/GLB độc lập (dùng multi-domain-optimization) hoặc viết test Playwright (dùng web-verify-qa)."
---

# Web Quality: Core Web Vitals, SEO, Accessibility & Security

Tổng hợp chuẩn từ *Addy Osmani Web Quality Skills*, *Vercel Web Design Guidelines* và *OWASP Frontend Security*.

## 1. Core Web Vitals & Tối ưu tải trang

Mục tiêu chuẩn production: **LCP ≤ 2.5s**, **INP ≤ 200ms**, **CLS ≤ 0.1**.

- **Hình ảnh (LCP & CLS):**
  - Luôn khai báo `width` và `height` (hoặc `aspect-ratio`) để chống nhảy layout (CLS = 0).
  - Ảnh Hero (LCP element) dùng `priority` / `fetchpriority="high"`, **tuyệt đối không `loading="lazy"`** cho ảnh đầu trang.
  - Dùng định dạng hiện đại (`AVIF` / `WebP`) và `sizes` responsive chuẩn.
- **Font chữ:**
  - Dùng `next/font` hoặc tự host WOFF2 với `font-display: swap` và subset đúng bảng mã (`latin`, `vietnamese`).
  - Giới hạn tối đa 2 họ font và chỉ load các weight thực sự dùng (`400`, `500`, `600`, `700`).
- **Tài nguyên & Caching:**
  - Nén Brotli/Gzip, bật cache bất biến (`Cache-Control: public, max-age=31536000, immutable`) cho static hashed assets.
  - Không để tác vụ JS nặng chạy đồng bộ trên main thread (> 50ms); chia nhỏ hoặc đẩy vào `requestIdleCallback` / Web Worker.

## 2. Technical SEO (Chuẩn Google Search & Social)

- **Cấu trúc ngữ nghĩa (Semantic HTML):** Đúng 1 thẻ `<h1>` duy nhất mỗi trang, phân cấp heading liền mạch (`h1 → h2 → h3`), dùng đúng `<header>`, `<nav>`, `<main>`, `<article>`, `<section>`, `<footer>`.
- **Metadata đầy đủ từng trang:** `title` duy nhất (50–60 ký tự), `description` súc tích (140–160 ký tự), `canonical` URL, `lang="vi"` (hoặc ngôn ngữ chính xác) trên `<html>`.
- **Social Sharing:** Khai báo đủ OpenGraph (`og:title`, `og:description`, `og:image` tỉ lệ 1200×630, `og:type`) và `twitter:card="summary_large_image"`.
- **Crawlability & Structured Data:** Có `robots.txt`, `sitemap.xml` và JSON-LD (`Organization`, `WebSite`, `Article`, `Product`, `FAQPage`) cho các trang nội dung/thương mại.

## 3. Accessibility (WCAG 2.2 AA)

- Mọi thao tác đều dùng được bằng bàn phím (`Tab`, `Enter`, `Space`, `Escape`, phím mũi tên trong menu/tabs).
- Có link ẩn `"Bỏ qua đến nội dung chính"` (skip-to-content) khi nhấn `Tab` đầu tiên.
- Mọi ảnh nội dung có `alt` mô tả rõ; ảnh trang trí đặt `alt=""` và `aria-hidden="true"`.
- Không truyền tải thông tin quan trọng chỉ bằng màu sắc (luôn kèm icon hoặc text trạng thái).

## 4. Bảo mật Frontend & Full-stack cơ bản

- **Chống XSS:** Không dùng `dangerouslySetInnerHTML` / `v-html` với dữ liệu từ user nếu chưa sanitize bằng `DOMPurify`.
- **Không lộ bí mật ra client:** Tuyệt đối không đặt API key bí mật trong biến có tiền tố `NEXT_PUBLIC_` / `VITE_`.
- **Validation hai đầu:** Validate dữ liệu cả ở client (UX nhanh) và server (bảo mật thật bằng Zod).
- **Security Headers:** Cấu hình `X-Content-Type-Options: nosniff`, `Referrer-Policy: strict-origin-when-cross-origin`, `X-Frame-Options` / `CSP frame-ancestors`.

Tham khảo danh sách nghiệm thu đầy đủ trong `references/launch-checklist.md`.
