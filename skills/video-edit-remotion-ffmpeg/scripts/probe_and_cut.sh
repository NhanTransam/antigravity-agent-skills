#!/usr/bin/env bash
# Helper script for probing media, generating QA contact sheets, and exporting normalized platform videos.
set -euo pipefail

CMD="${1:-help}"
shift || true

require_bin() {
  command -v "$1" >/dev/null 2>&1 || { echo "Error: '$1' is not installed. Install with: sudo apt-get install -y ffmpeg"; exit 1; }
}

case "$CMD" in
  probe)
    require_bin ffprobe
    INPUT="${1:?Usage: $0 probe <input_video>}"
    ffprobe -v quiet -print_format json -show_format -show_streams "$INPUT"
    ;;
  sheet)
    require_bin ffmpeg
    INPUT="${1:?Usage: $0 sheet <input_video> [output_jpg]}"
    OUTPUT="${2:-contact_sheet.jpg}"
    ffmpeg -y -i "$INPUT" -vf "fps=1/5,scale=320:-1,tile=4x3" -frames:v 1 "$OUTPUT"
    echo "Saved contact sheet to $OUTPUT"
    ;;
  tiktok)
    require_bin ffmpeg
    INPUT="${1:?Usage: $0 tiktok <input_video> [output_mp4]}"
    OUTPUT="${2:-output_tiktok_9x16.mp4}"
    ffmpeg -y -i "$INPUT" \
      -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1" \
      -af "loudnorm=I=-14:TP=-1.0:LRA=11" \
      -c:v libx264 -preset medium -crf 19 -pix_fmt yuv420p \
      -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$OUTPUT"
    echo "Exported TikTok/Reels/Shorts master: $OUTPUT"
    ;;
  youtube)
    require_bin ffmpeg
    INPUT="${1:?Usage: $0 youtube <input_video> [output_mp4]}"
    OUTPUT="${2:-output_youtube_16x9.mp4}"
    ffmpeg -y -i "$INPUT" \
      -vf "scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2,setsar=1" \
      -af "loudnorm=I=-14:TP=-1.0:LRA=11" \
      -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p \
      -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$OUTPUT"
    echo "Exported YouTube 1080p master: $OUTPUT"
    ;;
  silence)
    require_bin ffmpeg
    INPUT="${1:?Usage: $0 silence <input_video> [noise_db] [min_sec]}"
    NOISE="${2:--32dB}"
    DUR="${3:-0.45}"
    ffmpeg -i "$INPUT" -af "silencedetect=noise=${NOISE}:d=${DUR}" -f null - 2>&1 | grep -E "silence_(start|end)" || true
    ;;
  *)
    cat <<EOF
Usage: $0 <command> [args...]
Commands:
  probe   <input>                   Print JSON metadata via ffprobe
  sheet   <input> [out.jpg]         Generate 4x3 QA contact sheet
  silence <input> [-32dB] [0.45]    Detect silent segments for jump cuts
  tiktok  <input> [out.mp4]         Export 1080x1920 (9:16) normalized (-14 LUFS)
  youtube <input> [out.mp4]         Export 1920x1080 (16:9) normalized (-14 LUFS)
EOF
    ;;
esac
