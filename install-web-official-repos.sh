#!/usr/bin/env bash
# Cài đặt trực tiếp các repo gốc từ danh sách Top 10 Web Agent Skills bằng Vercel Skills CLI (`npx skills`)
# Chạy script này bên trong thư mục dự án web của bạn (hoặc thêm cờ -g để cài global).
set -e

AGENT_FLAGS="${1:-}"

echo "=== Installing Top Web Agent Skills via npx skills ==="

# 1. UI/UX Pro Max
npx -y skills add nextlevelbuilder/ui-ux-pro-max-skill $AGENT_FLAGS

# 2. TasteSkill
npx -y skills add Leonxlnx/taste-skill $AGENT_FLAGS

# 3. Unslop
npx -y skills add heydamir/unslop $AGENT_FLAGS

# 4. Vercel Agent Skills (React Best Practices, Web Design Guidelines, Next.js)
npx -y skills add vercel-labs/agent-skills --skill vercel-react-best-practices $AGENT_FLAGS
npx -y skills add vercel-labs/agent-skills --skill web-design-guidelines $AGENT_FLAGS
npx -y skills add vercel-labs/next-skills $AGENT_FLAGS

# 5. Supabase Agent Skills (Supabase + Postgres Best Practices)
npx -y skills add supabase/agent-skills $AGENT_FLAGS

# 6. Anthropic Official Skills (Frontend Design + Webapp Testing)
npx -y skills add anthropics/skills --skill frontend-design $AGENT_FLAGS
npx -y skills add anthropics/skills --skill webapp-testing $AGENT_FLAGS

# 7. Superpowers (Workflow: Brainstorming, Plans, TDD, Systematic Debugging)
npx -y skills add obra/superpowers $AGENT_FLAGS

# 8. Graphify (Codebase Knowledge Graph)
npx -y skills add Graphify-Labs/graphify $AGENT_FLAGS

echo ""
echo "=== Done! ==="
echo "Gợi ý bổ sung (tham khảo kho tổng hợp):"
echo "  - Awesome Agent Skills: https://github.com/VoltAgent/awesome-agent-skills"
echo "  - Antigravity Awesome Skills: https://github.com/sickn33/antigravity-awesome-skills"
echo "  - Tìm thêm skill mới nhất: npx skills find"
