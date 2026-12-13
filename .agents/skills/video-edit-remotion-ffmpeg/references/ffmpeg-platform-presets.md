# FFmpeg & Platform Video Delivery Presets

## 1. Thông số chuẩn theo nền tảng

| Nền tảng | Tỉ lệ & Độ phân giải | FPS | Codec & CRF | Âm thanh | Vùng an toàn chữ (Safe Zone) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **TikTok / Reels / Shorts** | 9:16 (`1080×1920`) | 30 hoặc 60 | H.264 (`yuv420p`), CRF 18–20 | AAC 192k, 48kHz, `-14 LUFS` | Tránh 150px trên, 320px dưới, 120px mép phải (nút tim/comment) |
| **YouTube 1080p** | 16:9 (`1920×1080`) | 24 / 30 / 60 | H.264 High, CRF 17–19 | AAC 192k–256k, `-14 LUFS` | Lề 5% xung quanh |
| **YouTube 4K** | 16:9 (`3840×2160`) | 30 / 60 | H.265 / H.264, CRF 18 | AAC 256k, `-14 LUFS` | Lề 5% xung quanh |
| **Web Hero Background** | 16:9 (`1280×720` / `1920×1080`) | 24 / 30 | MP4 H.264 + WebM VP9/AV1, CRF 24–28 | Bỏ audio (`-an`) | Dưới 3–5 MB, luôn kèm `poster` WebP |

## 2. Lệnh FFmpeg nhanh hay dùng

### Burn phụ đề ASS/SRT (hỗ trợ dấu tiếng Việt UTF-8)
```bash
ffmpeg -i input.mp4 -vf "subtitles=subs.ass:fontsdir=/usr/share/fonts" -c:v libx264 -crf 19 -pix_fmt yuv420p -c:a copy -movflags +faststart out_sub.mp4
```

### Cắt nhanh không re-encode (lossless trim)
```bash
ffmpeg -ss 00:00:12 -to 00:00:45 -i input.mp4 -c copy -avoid_negative_ts make_zero clip.mp4
```
