# Design Tokens & Font Pairings Starter

## Cặp Font khuyến nghị (Google Fonts / Local)

| Lĩnh vực | Display / Heading | Body | Mono / Số liệu |
| :--- | :--- | :--- | :--- |
| **SaaS / DevTools** | `Geist` hoặc `Plus Jakarta Sans` | `Geist` hoặc `DM Sans` | `Geist Mono` / `JetBrains Mono` |
| **Editorial / Portfolio / Agency** | `Instrument Serif` hoặc `Fraunces` | `Plus Jakarta Sans` | `IBM Plex Mono` |
| **Fintech / Enterprise** | `Manrope` hoặc `Satoshi` | `IBM Plex Sans` | `JetBrains Mono` (`tabular-nums`) |
| **E-commerce / Lifestyle** | `Playfair Display` hoặc `Syne` | `Be Vietnam Pro` | `Space Mono` |
| **Tiếng Việt tối ưu dấu** | `Be Vietnam Pro` / `Plus Jakarta Sans` | `Be Vietnam Pro` / `Lexend` | `JetBrains Mono` |

> **Lưu ý tiếng Việt:** Khi giao diện bằng tiếng Việt, luôn ưu tiên các font hỗ trợ đầy đủ dấu tiếng Việt (`Be Vietnam Pro`, `Plus Jakarta Sans`, `Manrope`, `Lexend`, `IBM Plex Sans`, `Newsreader`, `Playfair Display`) để không bị lỗi fallback font.

## Bộ màu OKLCH gợi ý (Copy vào CSS `@theme` hoặc `:root`)

### 1. Warm Editorial Light (Blog, Portfolio, Agency, F&B)
```css
:root {
  --bg: oklch(0.98 0.006 85);
  --surface: oklch(0.955 0.008 85);
  --fg: oklch(0.18 0.015 60);
  --muted: oklch(0.48 0.012 60);
  --border: oklch(0.88 0.01 80);
  --accent: oklch(0.55 0.16 32); /* Terracotta / Burnt Orange */
  --accent-fg: oklch(0.99 0.005 85);
}
```

### 2. Precision Slate SaaS (App quản trị, Dashboard, B2B)
```css
:root {
  --bg: oklch(0.99 0.003 250);
  --surface: oklch(0.965 0.005 250);
  --fg: oklch(0.16 0.015 255);
  --muted: oklch(0.47 0.015 255);
  --border: oklch(0.90 0.008 250);
  --accent: oklch(0.52 0.18 255); /* Deep Cobalt */
  --accent-fg: oklch(0.99 0 0);
}
```

### 3. Tactile Obsidian Dark (DevTools, Creative Studio, AI Product)
```css
:root {
  --bg: oklch(0.14 0.008 260);
  --surface: oklch(0.18 0.01 260);
  --surface-elevated: oklch(0.22 0.012 260);
  --fg: oklch(0.95 0.005 260);
  --muted: oklch(0.68 0.01 260);
  --border: oklch(1 0 0 / 0.10);
  --accent: oklch(0.78 0.15 155); /* Crisp Emerald */
  --accent-fg: oklch(0.14 0.01 155);
}
```
