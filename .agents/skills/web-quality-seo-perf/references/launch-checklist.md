# Pre-Deploy Launch Checklist (Performance, SEO, A11y, Security)

## Performance (Lighthouse ≥ 90)
- [ ] Ảnh Hero có `fetchpriority="high"` / `priority`, không bị `loading="lazy"`.
- [ ] Tất cả `<img>` có `width`/`height` hoặc `aspect-ratio`, dung lượng hợp lý (WebP/AVIF).
- [ ] Không có console error, hydration warning hoặc 404 asset trong DevTools Network.
- [ ] Bundle JS chính không kéo theo thư viện khổng lồ không cần thiết (kiểm tra barrel imports).

## Technical SEO
- [ ] Mỗi trang có `<title>` và `<meta name="description">` riêng biệt.
- [ ] Có đủ OpenGraph tags (`og:title`, `og:description`, `og:image`) và favicon (`.ico`, `.svg`, `apple-touch-icon`).
- [ ] Có `sitemap.xml`, `robots.txt` và trang `404` thân thiện.
- [ ] JSON-LD hợp lệ cho loại nội dung chính.

## Accessibility
- [ ] Độ tương phản chữ đạt ≥ 4.5:1; nút/input có `focus-visible` rõ ràng.
- [ ] Điều hướng được toàn bộ luồng chính chỉ bằng bàn phím.
- [ ] Nút chỉ có icon đều có `aria-label`; form có `<label>` và thông báo lỗi rõ ràng.

## Security & Reliability
- [ ] Không có secret/API key bị leak trong bundle client (`NEXT_PUBLIC_*`, `VITE_*`).
- [ ] Mọi API route & Server Action đều kiểm tra authentication/authorization và validate input.
- [ ] Đã xử lý đầy đủ trạng thái lỗi mạng, timeout và empty state.
