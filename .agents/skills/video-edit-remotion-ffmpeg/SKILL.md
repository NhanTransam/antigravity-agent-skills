---
name: video-edit-remotion-ffmpeg
description: "Xử lý và dựng video bằng FFmpeg, WhisperX và Remotion (React video): đo ffprobe, cắt khoảng lặng, burn phụ đề, chuẩn hóa -14 LUFS và xuất preset TikTok/Reels/YouTube. Không dùng cho CSS hover/scroll animation trên trang web (dùng web-motion-micro)."
---

# Video Editing & Motion Graphics (FFmpeg + Remotion)

Áp dụng kiến trúc **"Measure → Cut/Draw → Verify → Deliver"** tổng hợp từ *remotion-dev/skills*, *kajisho5/remotion-ffmpeg-skill* và *browser-use/video-use*.

## 1. Chọn đúng công cụ theo tác vụ

| Nhu cầu | Công cụ tối ưu | Lý do |
| :--- | :--- | :--- |
| Cắt/ghép, xóa im lặng, đổi tỉ lệ 16:9 ↔ 9:16, nén file, burn phụ đề SRT/ASS, chuẩn hóa âm thanh | **FFmpeg + ffprobe** | Nhanh gấp 10–50x, hỗ trợ stream copy không giảm chất lượng khi cắt đơn giản |
| Motion graphics, chữ nhảy theo beat/từng từ, punch-in zoom mượt, biểu đồ động, intro/outro thương hiệu, video tạo tự động từ dữ liệu | **Remotion (React + TypeScript)** | Kiểm soát chính xác từng frame (`useCurrentFrame`, `spring`, `interpolate`), tái sử dụng component |
| Tách phụ đề chuẩn từng từ (word-level timestamps) | **Whisper / WhisperX** | Lấy SRT/JSON chính xác từng từ để dựng caption kiểu TikTok/CapCut |

## 2. Quy trình 4 bước bắt buộc

### Bước 1: Đo thông số nguồn trước khi xử lý (`ffprobe`)
Không bao giờ đoán FPS, độ phân giải hay audio sample rate. Luôn chạy:
```bash
bash scripts/probe_and_cut.sh probe input.mp4
```

### Bước 2: Xử lý nội dung
- **Cắt khoảng lặng (Silence Removal):** Dùng filter `silencedetect=noise=-32dB:d=0.45` để tìm đoạn im lặng, giữ padding `80–120ms` đầu/cuối câu nói để tiếng không bị cụt.
- **Dựng bằng Remotion:**
  - Mọi `Composition` lấy đúng `fps`, `width`, `height`, `durationInFrames` từ nguồn đã `ffprobe`.
  - Dùng `staticFile()` cho asset nội bộ, `spring()` cho hiệu ứng nổi chữ/card, không dùng CSS transition không đồng bộ frame.
  - Tính thời lượng từng scene từ độ dài voiceover/SRT thực tế, tránh chữ chạy lệch tiếng.
- **Âm thanh chuẩn nền tảng:** Chuẩn hóa độ lớn về **-14 LUFS** (True Peak ≤ -1.0 dBTP) bằng bộ lọc `loudnorm=I=-14:TP=-1.0:LRA=11`.

### Bước 3: Kiểm chứng đầu ra (Verify)
1. Kiểm tra file kết quả bằng `ffprobe` (đủ luồng video + audio, không mất tiếng, đúng FPS/tỉ lệ).
2. Xuất 1 tấm **contact sheet** (lưới 3×3 hoặc 4×3 frame mẫu) để nhìn bằng mắt xem phụ đề có bị che bởi UI TikTok/Reels hoặc tràn lề hay không:
   ```bash
   bash scripts/probe_and_cut.sh sheet output.mp4 preview_sheet.jpg
   ```

### Bước 4: Đóng gói xuất bản (Deliver)
Dùng đúng thông số khung hình, vùng an toàn (safe zones) và bitrate theo từng nền tảng trong `references/ffmpeg-platform-presets.md`.
- Luôn thêm `-movflags +faststart` và `-pix_fmt yuv420p` để phát mượt trên mọi trình duyệt, iOS và Android.
