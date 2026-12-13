# Anti-AI-Slop Checklist (Rà soát trước khi bàn giao UI)

Sử dụng danh sách này để tự kiểm tra mã nguồn và ảnh chụp màn hình trước khi kết thúc tác vụ UI:

## Màu sắc & Bề mặt
- [ ] Không dùng gradient tím/indigo/cyan mặc định trừ khi người dùng yêu cầu đúng màu thương hiệu đó.
- [ ] Không dùng `#000000` thuần trên dark mode hoặc `#FFFFFF` tương phản gắt không có phân tầng bề mặt.
- [ ] Không đặt viền `border-left` / `border-right` dày ≥ 2px làm trang trí trên card.
- [ ] Không dùng `box-shadow` phát sáng màu neon trên nền tối.
- [ ] Tất cả chữ, placeholder và nút bấm đạt tương phản WCAG AA (≥ 4.5:1 cho body text, ≥ 3:1 cho UI controls).

## Bố cục & Nhịp điệu
- [ ] Hero vừa tầm nhìn ban đầu (above the fold), tiêu đề + CTA chính hiển thị rõ ngay khi mở trang, không dùng `h-screen` cứng.
- [ ] Không bọc toàn bộ nội dung vào card, tuyệt đối không có card lồng trong card.
- [ ] Không lặp lại cấu trúc lưới 3 cột giống hệt nhau quá 1 section trên cùng một trang.
- [ ] Khoảng cách section rõ ràng, sử dụng hệ spacing nhất quán (4px / 8px scale).
- [ ] Không bị tràn ngang (`overflow-x`) ở màn hình 375px–390px.

## Typography & Nội dung
- [ ] Không tô màu riêng 1 từ trong tiêu đề theo kiểu sáo mòn nếu không gắn với bản sắc thương hiệu.
- [ ] Không gắn eyebrow badge viết hoa phía trên mọi section heading.
- [ ] Văn bản hành động ngắn gọn, chủ động (ví dụ: "Tạo dự án" thay vì "Bắt đầu hành trình kiến tạo tương lai").
- [ ] Không có emoji thay thế icon UI; toàn bộ icon cùng 1 thư viện và cùng kích thước/nét vẽ.
- [ ] Không còn dữ liệu giả kiểu `John Doe`, `test@example.com`, `Lorem ipsum`, `99.99%`.
