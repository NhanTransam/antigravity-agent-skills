---
name: web-motion-micro
description: "Thiết kế micro-interactions, chuyển cảnh và scroll animation 60fps bằng CSS Transitions, Framer Motion (Motion) hoặc GSAP có hỗ trợ prefers-reduced-motion. Không dùng cho dựng video MP4 xuất file (dùng video-edit-remotion-ffmpeg) hoặc animation xương 3D Blender (dùng 3d-modeling-blender-gltf)."
---

# Web Motion & Micro-Interactions (60fps)

Tổng hợp từ *Emil Kowalski Design Engineering*, *GSAP Official Skills* và *UI Animation Guidelines*.

## 1. Chọn đúng công cụ chuyển động

- **CSS Transitions / Keyframes (Ưu tiên mặc định):** Hover, active press (`scale(0.98)`), focus ring, mở/đóng tooltip, fade/slide đơn giản. Zero JS overhead.
- **Motion / Framer Motion:** Shared layout transition (`layoutId` cho tab indicator), exit animation (`AnimatePresence`), gesture drag/swipe, spring physics có thể ngắt giữa chừng (interruptible).
- **GSAP + ScrollTrigger:** Storytelling landing page phức tạp, timeline đồng bộ nhiều lớp, pin section, scroll-scrubbing.

## 2. Luật hiệu năng 60fps (Không bao giờ vi phạm)

- **Chỉ animate thuộc tính GPU-composited:** `transform` (`translate`, `scale`, `rotate`), `opacity`, và `clip-path`.
- **Cấm animate thuộc tính gây Layout Reflow:** `width`, `height`, `top`, `left`, `margin`, `padding`, `border-width`.
- **Animate wrapper `<div>`, không animate trực tiếp phần tử `<svg>` phức tạp** để tránh giật frame.
- **Không lạm dụng `will-change`:** Chỉ gắn khi thực sự có animation liên tục và gỡ bỏ sau khi xong; tránh gắn `will-change: transform` tràn lan gây tốn VRAM.

## 3. Nhịp độ & Easing tự nhiên (Tactile Feel)

- **Thời lượng chuẩn (chi tiết xem `references/easing-and-timings.md`):**
  - Phản hồi bấm/hover (button, switch, icon): `120ms – 180ms`.
  - Xuất hiện popover/dropdown/tooltip: `180ms – 240ms`.
  - Mở modal/drawer/sheet: `240ms – 320ms`.
  - Đóng/ẩn phần tử luôn **nhanh hơn 20–30%** so với lúc mở.
- **Đường cong Easing:**
  - Dùng **ease-out mạnh** cho phần tử đi vào màn hình (`cubic-bezier(0.22, 1, 0.36, 1)`).
  - **Tránh `linear`** cho giao diện (trừ spinner quay liên tục hoặc marquee).
  - **Tránh bounce / elastic easing** phóng đại trong app UI chuyên nghiệp.
- **Stagger có chừng mực:** Cách nhau `40ms – 60ms` mỗi phần tử, tổng thời gian trễ không vượt quá `350ms` để người dùng không phải chờ.
- **Interruptible:** Chuyển động phải phản hồi tức thì nếu người dùng click lại giữa chừng (không khóa tương tác khi đang animate).

## 4. Accessibility bắt buộc (`prefers-reduced-motion`)

Mọi dự án có animation bắt buộc phải tôn trọng cài đặt giảm chuyển động của hệ điều hành:

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

Với Framer Motion, bọc app trong `<MotionConfig reducedMotion="user">`.
