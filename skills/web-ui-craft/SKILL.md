---
name: web-ui-craft
description: "Thiết kế giao diện web chuẩn studio với hệ màu OKLCH, cặp font hỗ trợ tiếng Việt, bố cục có cá tính và loại bỏ AI slop (TasteSkill + Unslop + UI/UX Pro Max). Không dùng cho tối ưu SQL/Supabase (dùng web-supabase-postgres) hoặc tối ưu Server Actions/RSC (dùng web-react-nextjs)."
---

# Web UI Craft — Thiết Kế Giao Diện "Không Mùi AI"

Tổng hợp các nguyên tắc thiết kế thực chiến từ *TasteSkill (`Leonxlnx/taste-skill`)*, *Unslop (`heydamir/unslop`)*, *UI/UX Pro Max (`nextlevelbuilder/ui-ux-pro-max-skill`)*, *Impeccable (`pbakaus/impeccable`)* và *Anthropic Frontend Design*.

## 1. Xác định hướng thiết kế trước khi viết dòng code đầu tiên

Trước khi dựng layout, chốt nhanh 4 quyết định (ghi thành comment đầu file CSS hoặc `DESIGN.md` nếu dự án nhiều trang):

1. **Chiến lược màu sắc (chọn đúng 1):**
   - **Restrained (Mặc định cho SaaS/App):** Nền trung tính có pha sắc nhẹ (tinted neutral) + 1 màu nhấn chiếm ≤ 10% diện tích.
   - **Committed (Landing page thương hiệu):** 1 màu thương hiệu đậm chiếm 30–60% diện tích chủ đạo.
   - **Full Palette (Dashboard dữ liệu / Campaign):** 3–4 vai trò màu có tên rõ ràng, mỗi màu gắn 1 ngữ nghĩa.
   - **Drenched (Hero/Editorial táo bạo):** Toàn bộ nền là màu thương hiệu, chữ tương phản cao.
2. **Hệ màu OKLCH / HSL có chiều sâu:**
   - Không dùng đen tuyệt đối `#000000` hay trắng gắt cho mọi thứ; dùng near-black (`#0A0A0C`, `oklch(0.14 0.01 260)`) và off-white ấm/lạnh có pha sắc nhẹ (`#FAFAF9`, `oklch(0.985 0.004 80)`).
   - Giữ tỉ lệ tương phản tối thiểu **4.5:1** cho văn bản thường và **3:1** cho chữ lớn/icon.
3. **Typography có chủ đích:**
   - Chọn cặp font phù hợp ngữ cảnh thay vì mặc định `Inter` cho mọi dự án (ví dụ: `Geist` + `Geist Mono` cho dev/SaaS, `Instrument Serif` + `Plus Jakarta Sans` cho editorial/brand, `Space Grotesk` + `DM Sans` cho sản phẩm sáng tạo).
   - **App UI:** dùng thang cỡ chữ cố định (fixed scale), dùng `font-variant-numeric: tabular-nums` cho số liệu, giá tiền, bảng.
   - **Marketing / Landing page:** dùng fluid typography (`clamp(...)`), tracking âm nhẹ (`-0.02em` đến `-0.04em`) cho tiêu đề lớn.
4. **Bố cục & Nhịp điệu không gian:**
   - Ưu tiên căn trái (left-aligned) và bố cục bất đối xứng có chủ đích; không căn giữa mọi section một cách máy móc.
   - Hero section luôn dùng `min-h-[100dvh]` (hoặc chiều cao vừa màn hình thật), **không dùng `h-screen`** để tránh nhảy layout trên mobile browser.

## 2. Luật chống "AI Slop" (Bắt buộc tuân thủ)

| Dấu hiệu "AI Slop" (Cấm dùng mặc định) | Cách làm chuẩn studio thay thế |
| :--- | :--- |
| Nền gradient tím-xanh (`from-purple-500 to-blue-600`) | Chọn bảng màu theo ngành & thương hiệu (xem `references/design-tokens-starter.md`) |
| Bóng phát sáng neon tím/cyan trên nền tối (`dark-glow`) | Dùng viền hairline tinh tế (`border-white/10`), nâng độ sáng bề mặt (surface elevation) |
| Viền màu dày bên trái card/alert (`border-l-4`) | Dùng nền sắc thái nhẹ (tinted surface) hoặc chấm trạng thái gọn |
| Bọc mọi thứ trong card, hoặc lồng card trong card | Phân tách bằng khoảng trắng (whitespace), đường kẻ mảnh (`1px`), và phân cấp typography |
| Lưới 3 cột y hệt nhau (icon tròn + tiêu đề + 2 dòng mô tả) lặp lại nhiều section | Đổi nhịp giữa các section: Bento grid lệch tỉ lệ, split 60/40, danh sách biên tập, demo tương tác thật |
| Dùng emoji làm icon giao diện (🚀, ✨, 🔥) | Dùng bộ icon vector đồng nhất (`lucide-react`, `phosphor-icons`, `heroicons`) với cùng `strokeWidth` |
| Dữ liệu mẫu giả tạo (`John Doe`, `Acme Corp`, `99.99% uptime`, `Lorem ipsum`) | Viết nội dung cụ thể, tự nhiên, sát ngành nghề của sản phẩm |
| Nhãn eyebrow viết hoa + tracking rộng phía trên MỌI tiêu đề | Chỉ dùng eyebrow ở tối đa 1–2 vị trí chiến lược (ví dụ Hero) |

## 3. Quy trình thực hiện (Bounded Polish)

1. Đọc tài liệu tham khảo nếu cần chọn palette hoặc kiểm tra lỗi:
   - `references/design-tokens-starter.md` — Bảng màu OKLCH & cặp font theo từng lĩnh vực.
   - `references/anti-slop-checklist.md` — Checklist rà soát 15 lỗi thẩm mỹ phổ biến.
2. Định nghĩa CSS variables / `@theme` tokens trước, rồi mới dựng component.
3. Tạo đầy đủ các trạng thái thật: default, hover, focus-visible, active, disabled, loading skeleton, empty state và error state.
4. Chạy 1 vòng kiểm tra giao diện trên cả Desktop (1440px) và Mobile (390px), gom toàn bộ lỗi thẩm mỹ sửa trong 1 lần, kiểm tra lại tối đa 1 lần rồi dừng.
