#!/usr/bin/env bash
# Cài đặt trực tiếp các repo gốc nổi bật cho cả 5 mảng (Web, Video, 3D, Game, Optimization) qua `npx skills`.
set -e

AGENT_FLAGS="${1:-}"

echo "=== [1/4] Web Full-Stack (Top 10 Skills) ==="
bash /home/antigravity/web-skills-suite/install-official-repos.sh "$AGENT_FLAGS"

echo ""
echo "=== [2/4] Video Editing (Remotion + FFmpeg) ==="
npx -y skills add remotion-dev/skills $AGENT_FLAGS
npx -y skills add kajisho5/ffmpeg-skill $AGENT_FLAGS
npx -y skills add kajisho5/remotion-ffmpeg-skill $AGENT_FLAGS

echo ""
echo "=== [3/4] 3D Modeling (Blender + Three.js + glTF) ==="
npx -y skills add viettranx/3dviz-pro-max $AGENT_FLAGS
npx -y skills add CloudAI-X/threejs-skills $AGENT_FLAGS
npx -y skills add freshtechbro/claudedesignskills --skill blender-web-pipeline $AGENT_FLAGS

echo ""
echo "=== [4/4] Game Dev & Cross-Engine Optimization ==="
npx -y skills add gamedev-skills/awesome-gamedev-agent-skills $AGENT_FLAGS
npx -y skills add addyosmani/web-quality-skills $AGENT_FLAGS

echo ""
echo "=== All upstream skill repositories installed! ==="
