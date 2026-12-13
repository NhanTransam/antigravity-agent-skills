# NhanTransam Antigravity Agent Skills (13 Full-Stack & Creative Skills)

Bộ **13 Agent Skills** chuẩn mở `SKILL.md` tối ưu cho **Google Antigravity**, **Claude Code**, **Cursor**, **Codex**, **Gemini CLI** và hơn 35 coding agents khác.

## Cài đặt nhanh bằng 1 lệnh

```bash
# Cài toàn bộ 13 skills vào dự án hiện tại
npx skills add NhanTransam/antigravity-agent-skills -y

# Cài global cho toàn máy
npx skills add NhanTransam/antigravity-agent-skills -g -y

# Chỉ cài 1 skill cụ thể (ví dụ web-ui-craft)
npx skills add NhanTransam/antigravity-agent-skills --skill web-ui-craft
```

Hoặc trên **Google Antigravity Web / App**, chỉ cần gắn repository `NhanTransam/antigravity-agent-skills` vào **Project Resources** — Antigravity sẽ tự động nạp toàn bộ `.agents/skills/`.

---

# Master Skills Hub — Bộ 13 Skill Đa Mảng (Web + Video + 3D + Game + Tối Ưu)

Toàn bộ bộ skill đã được xây dựng theo chuẩn mở `SKILL.md` (dùng được cho Antigravity, Claude Code, Cursor, Codex, Windsurf...) và chia gọn thành **2 gói**:

## Gói 1: Code Web Full-Stack — `/home/antigravity/web-skills-suite/` (9 skills)
Tổng hợp từ: *UI/UX Pro Max, TasteSkill, Unslop, Graphify, Superpowers, Vercel Agent Skills, Supabase Agent Skills, Anthropic Official Skills, Agent Skills (skills.sh), Awesome Agent Skills*.

1. `web-superpowers-workflow` — Brainstorm → Plan → TDD → Systematic Debugging → Verification.
2. `web-codebase-graph` — Dựng bản đồ phụ thuộc codebase kiểu Graphify (`scripts/build_codebase_graph.mjs`).
3. `web-ui-craft` — Thiết kế UI/UX chuẩn studio, hệ màu OKLCH, font tiếng Việt, chống AI slop.
4. `web-tailwind-shadcn` — Tailwind v4 CSS-first `@theme`, semantic tokens, shadcn/ui + CVA.
5. `web-react-nextjs` — 8 tầng tối ưu React 19 & Next.js App Router (Vercel Engineering).
6. `web-supabase-postgres` — PostgreSQL, Indexing, RLS Row Level Security, `@supabase/ssr`.
7. `web-motion-micro` — Micro-interactions & animation 60fps (CSS-first, Motion, GSAP).
8. `web-quality-seo-perf` — Core Web Vitals, Technical SEO, WCAG 2.2 AA & Security.
9. `web-verify-qa` — Static audit (`scripts/audit_web_project.sh`), Bounded Visual QA & Playwright.

## Gói 2: Sáng Tạo & Tối Ưu Đa Mảng — `/home/antigravity/creative-skills-suite/` (4 skills)
Tổng hợp từ: *remotion-dev/skills, kajisho5/remotion-ffmpeg-skill, freshtechbro/blender-web-pipeline, viettranx/3dviz-pro-max, impertio-studio/three.js-claude-skill-package, gamedev-skills/awesome-gamedev-agent-skills*.

10. `video-edit-remotion-ffmpeg` — FFmpeg + WhisperX + Remotion (`scripts/probe_and_cut.sh`, preset TikTok/YouTube).
11. `3d-modeling-blender-gltf` — Blender headless `bpy` + glTF 2.0 `.glb` + Three.js (`scripts/export_clean_glb.py`).
12. `game-dev-core` — Engine router (Godot 4 / Unity 6 / Unreal 5 / Phaser / Three.js), fixed timestep, Game Feel.
13. `multi-domain-optimization` — Quy trình "Đo trước – Tối ưu sau" cho Web, Video, 3D (`gltf-transform`) và Game (`scripts/optimize_media_and_3d.sh`).

## Cài bản full các repo gốc từ GitHub (tùy chọn)
- Chỉ nhóm Web (10 repo): `bash /home/antigravity/web-skills-suite/install-official-repos.sh`
- Tất cả các mảng (Web + Video + 3D + Game): `bash /home/antigravity/install-all-official-skills.sh`
