---
name: web-verify-qa
description: "Kiểm thử dự án web bằng static audit (TypeScript, Lint, Build, quét AI-slop), Bounded Visual QA trên Desktop/Mobile và viết E2E test với Playwright. Không dùng khi mới bắt đầu lên ý tưởng thiết kế UI (dùng web-ui-craft)."
---

# Web Verify & QA — Kiểm Thử & Nghiệm Thu Có Kỷ Luật

Áp dụng mô hình **Reconnaissance → Bounded Inspection → Batched Fix** (tổng hợp từ *Anthropic webapp-testing*, *Playwright Best Practices*, *Impeccable QA* và *React Doctor*).

## 1. Kiểm tra tĩnh tự động (Static Gate)

Trước khi mở trình duyệt, luôn chạy script audit đi kèm skill (hoặc các lệnh tương đương):

```bash
bash scripts/audit_web_project.sh .
```

Script tự động kiểm tra:
1. TypeScript type-check (`tsc --noEmit`).
2. ESLint / Lint (nếu có script trong `package.json`).
3. Production build (`npm run build` / `pnpm build`).
4. Quét nhanh các lỗi AI-slop & hiệu năng hay gặp: `h-screen`, `transition-all`, `#000000`, `console.log` sót lại, `<img>` thiếu `alt`, `dangerouslySetInnerHTML`.

## 2. Kiểm tra trực quan theo vòng giới hạn (Bounded Visual QA)

Không sửa lặt vặt rồi chụp đi chụp lại hàng chục lần. Thực hiện đúng tối đa **2 lượt**:

1. **Lượt 1 (Inspection Batch):** Mở trang chạy thật ở cả **Desktop (`1440×900`)** và **Mobile (`390×844`)** trong cùng 1 lượt:
   - Kiểm tra Console & Network: 0 lỗi JS, 0 lỗi Hydration, 0 ảnh/font 404.
   - Kiểm tra Layout: không tràn ngang (`document.documentElement.scrollWidth <= window.innerWidth`), Hero nằm gọn tầm nhìn, không cắt chữ, không chồng đè phần tử.
   - Kiểm tra Tương tác: thử click CTA, mở/đóng menu mobile, mở modal, submit form (cả case hợp lệ và case báo lỗi), chuyển Dark/Light mode nếu có.
2. **Sửa gom 1 lần (Batched Fix):** Tổng hợp toàn bộ vấn đề tìm thấy (phân loại `P0: Crash/Broken`, `P1: Layout/UX lỗi`, `P2: Polish nhỏ`) và sửa dứt điểm trong 1 đợt.
3. **Lượt 2 (Confirm Pass):** Build và xác nhận lại các lỗi đã khắc phục sạch sẽ, sau đó dừng và bàn giao.

## 3. Chuẩn viết test Playwright E2E (khi dự án cần test tự động)

- **Ưu tiên user-facing locators:** `getByRole()`, `getByLabel()`, `getByPlaceholder()`, `getByText()` thay vì CSS selector dễ vỡ (`.div > span:nth-child(2)`).
- **Không dùng `waitForTimeout(3000)` cứng:** Luôn dựa vào web-first assertions tự động chờ (`await expect(locator).toBeVisible()`).
- **Cô lập dữ liệu test:** Mỗi test case tự tạo/dọn state sạch, không phụ thuộc thứ tự chạy của test trước.
- **Test đúng luồng sống còn (Critical Paths):** Auth/Login, luồng mua hàng/tạo bản ghi chính, tìm kiếm/lọc, responsive menu và xử lý lỗi API.
