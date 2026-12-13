#!/usr/bin/env bash
# Multi-domain optimization helper for Web Videos (FFmpeg) and 3D GLB assets (gltf-transform).
set -euo pipefail

CMD="${1:-help}"
shift || true

size_kb() {
  du -k "$1" | awk '{print $1}'
}

case "$CMD" in
  video-web)
    command -v ffmpeg >/dev/null 2>&1 || { echo "Error: ffmpeg not found."; exit 1; }
    IN="${1:?Usage: $0 video-web <input> [output.mp4] [crf]}"
    OUT="${2:-optimized_web.mp4}"
    CRF="${3:-23}"
    BEFORE=$(size_kb "$IN")
    ffmpeg -y -i "$IN" \
      -vf "scale='min(1920,iw)':-2" \
      -c:v libx264 -preset slow -crf "$CRF" -pix_fmt yuv420p \
      -c:a aac -b:a 128k -movflags +faststart "$OUT"
    AFTER=$(size_kb "$OUT")
    echo "[OK] Video optimized: ${BEFORE} KB -> ${AFTER} KB ($OUT)"
    ;;
  video-bg)
    command -v ffmpeg >/dev/null 2>&1 || { echo "Error: ffmpeg not found."; exit 1; }
    IN="${1:?Usage: $0 video-bg <input> [output_bg.mp4]}"
    OUT="${2:-hero_bg.mp4}"
    BEFORE=$(size_kb "$IN")
    ffmpeg -y -i "$IN" -an \
      -vf "scale='min(1280,iw)':-2,fps=30" \
      -c:v libx264 -preset slow -crf 26 -pix_fmt yuv420p \
      -movflags +faststart "$OUT"
    AFTER=$(size_kb "$OUT")
    echo "[OK] Silent background video: ${BEFORE} KB -> ${AFTER} KB ($OUT)"
    ;;
  glb)
    command -v npx >/dev/null 2>&1 || { echo "Error: npx (Node.js) not found."; exit 1; }
    IN="${1:?Usage: $0 glb <input.glb> [output_opt.glb]}"
    OUT="${2:-optimized.glb}"
    BEFORE=$(size_kb "$IN")
    npx -y @gltf-transform/cli optimize "$IN" "$OUT" --compress draco --texture-compress webp --texture-size 1024
    AFTER=$(size_kb "$OUT")
    echo "[OK] GLB optimized (Draco + WebP 1024px): ${BEFORE} KB -> ${AFTER} KB ($OUT)"
    ;;
  *)
    cat <<EOF
Usage: $0 <command> [args...]
Commands:
  video-web <in> [out.mp4] [crf=23]   Compress MP4 for web playback (H.264 + faststart)
  video-bg  <in> [out.mp4]            Compress silent 720p/30fps loop video for hero backgrounds
  glb       <in.glb> [out.glb]        Optimize 3D GLB via gltf-transform (Draco + WebP 1024px)
EOF
    ;;
esac
