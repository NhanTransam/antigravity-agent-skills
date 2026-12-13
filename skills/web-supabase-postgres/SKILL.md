---
name: web-supabase-postgres
description: "Thiết kế schema PostgreSQL, viết migration, đánh index, cấu hình Row Level Security (RLS), tích hợp @supabase/ssr Auth, Storage và Edge Functions. Không dùng cho styling giao diện hoặc animation frontend (dùng web-tailwind-shadcn hoặc web-motion-micro)."
---

# Web Supabase & PostgreSQL Best Practices

Tổng hợp chuẩn từ *Supabase Agent Skills (`supabase` & `supabase-postgres-best-practices`)*.

## 1. Bảo mật Row Level Security (RLS) — Bắt buộc 100%

- **Mọi bảng trong schema `public` đều PHẢI bật RLS:** `alter table public.<table> enable row level security;`.
- **Không bao giờ để bảng bật RLS mà quên tạo policy** (sẽ chặn toàn bộ query) hoặc tạo policy `using (true)` cho thao tác ghi (`INSERT`/`UPDATE`/`DELETE`).
- **Tối ưu hiệu năng RLS:** Bọc `auth.uid()` trong subquery `(select auth.uid())` để Postgres tính 1 lần mỗi statement thay vì lặp lại từng dòng:
  ```sql
  create policy "Users manage own records"
  on public.projects
  for all
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
  ```
- **Không bao giờ lộ `SUPABASE_SERVICE_ROLE_KEY` ra client** (`NEXT_PUBLIC_*` / `VITE_*`); chỉ dùng trong Server Route / Edge Function bảo vệ chặt chẽ.

## 2. Thiết kế Schema & Tối ưu PostgreSQL

- **Khóa chính & Kiểu dữ liệu:** Dùng `uuid primary key default gen_random_uuid()` hoặc `bigint generated always as identity`; dùng `timestamptz` (không dùng `timestamp` không múi giờ); dùng `text` thay vì `varchar(n)` giới hạn tùy tiện; dùng `numeric` cho tiền tệ (tuyệt đối không dùng `float`).
- **Đánh Index cho Foreign Key & Cột lọc RLS:** Postgres **không tự tạo index cho foreign key**. Luôn tạo index cho `user_id`, `org_id`, các cột `WHERE`, `JOIN`, `ORDER BY`:
  ```sql
  create index idx_projects_user_id on public.projects (user_id);
  ```
- **Composite Index đúng thứ tự:** Cột so sánh bằng (`=`) đặt trước, cột khoảng (`>`, `<`, `ORDER BY`) đặt sau.
- **Tránh N+1 & Select dư thừa:** Luôn liệt kê cột cụ thể `.select('id, title, created_at')` thay vì `.select('*')`, và luôn phân trang (`.range(from, to)` hoặc cursor pagination).

## 3. Supabase Auth + Next.js App Router (SSR)

- Dùng `@supabase/ssr` (không dùng package cũ `@supabase/auth-helpers-nextjs`).
- Tạo 2 client riêng biệt: `createBrowserClient` (client) và `createServerClient` (server/middleware).
- **Xác thực trên Server luôn dùng `supabase.auth.getUser()`** (hoặc `getClaims()`), **không tin tưởng `getSession()`** trong Server Component/API Route vì dữ liệu session từ cookie có thể bị giả mạo nếu chưa verify JWT.

## 4. Migrations, Storage & Edge Functions

- Mọi thay đổi DB đều viết thành file SQL migration có thể chạy lặp lại an toàn (idempotent), không sửa tay lén trên dashboard production.
- **Storage Buckets:** Đặt bucket private cho dữ liệu nhạy cảm, dùng Signed URL có thời hạn (`createSignedUrl`), kiểm soát MIME type & file size limit.
- **Edge Functions (Deno):** Validate đầu vào bằng Zod, xử lý CORS rõ ràng, kiểm tra JWT từ header `Authorization` khi endpoint không public.
