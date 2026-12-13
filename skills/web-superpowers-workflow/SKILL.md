---
name: web-superpowers-workflow
description: "Điều phối quy trình phát triển tính năng web mới hoặc sửa bug phức tạp theo 5 bước: Brainstorming, lập Plan, TDD, Systematic Debugging và Verification. Không dùng cho tinh chỉnh màu sắc/font thuần túy (dùng web-ui-craft) hoặc nén media (dùng multi-domain-optimization)."
---

# Web Superpowers Workflow — Quy Trình Code Web Kỷ Luật

Áp dụng tư duy kỹ sư phần mềm thực thụ (tổng hợp từ *obra/superpowers*): không nhảy thẳng vào viết code khi yêu cầu còn mơ hồ, không sửa mò khi gặp bug, và không bao giờ báo "xong" khi chưa có bằng chứng chạy thật.

## 1. Brainstorming & Thiết kế trước khi code (Design-First)

Khi nhận yêu cầu tính năng mới hoặc dựng web app:
1. Làm rõ mục tiêu, đối tượng người dùng, luồng chính và các giới hạn kỹ thuật (chỉ hỏi 1–3 câu quan trọng nhất nếu thiếu thông tin cốt lõi).
2. Chốt nhanh kiến trúc dữ liệu, các route/màn hình chính, và ranh giới Server/Client.
3. Chia nhỏ công việc thành các bước độc lập có thể kiểm chứng từng phần (mỗi bước hoàn thành được trong 1 lượt edit gọn).

## 2. Test-Driven Development (TDD) cho Logic & API

Với business logic, utility, parser, API handler, Server Action hoặc hook phức tạp:
1. **RED:** Viết test case cho hành vi mong muốn (bao gồm edge cases) và chạy để xác nhận test **fail đúng lý do**.
2. **GREEN:** Viết lượng code tối giản nhất để test **pass**.
3. **REFACTOR:** Dọn code sạch, giữ nguyên test xanh.

## 3. Systematic Debugging (4 bước sửa bug, cấm đoán mò)

Khi gặp lỗi runtime, hydration, build fail hoặc bug UI:
1. **Reproduce & Thu thập bằng chứng:** Đọc nguyên văn stack trace, console log, network response và tái hiện được lỗi.
2. **Khoanh vùng nguyên nhân gốc (Root Cause):** Truy ngược luồng dữ liệu/trạng thái thay vì vá triệu chứng (ví dụ: không thêm `try/catch` nuốt lỗi hay `setTimeout` chữa cháy).
3. **Giả thuyết tối giản:** Đặt 1 giả thuyết cụ thể, kiểm chứng bằng log/test trước khi sửa diện rộng.
4. **Sửa + Thêm Regression Test:** Khắc phục tận gốc và thêm test để lỗi đó không bao giờ quay lại.

## 4. Verification Before Completion (Bắt buộc)

Không bao giờ tuyên bố hoàn thành dựa trên suy đoán. Trước khi trả lời người dùng, phải có bằng chứng thực thi mới nhất:
- TypeScript type-check pass (`tsc --noEmit`).
- Test suite pass (nếu có).
- Build pass (`npm run build` / `pnpm build`).
- Kiểm tra giao diện chạy thật nếu có thay đổi UI.
