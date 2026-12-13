# Motion Tokens: Easing & Timings

## CSS Custom Properties khuyến nghị

```css
:root {
  --ease-out-expo: cubic-bezier(0.16, 1, 0.3, 1);
  --ease-out-quint: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-in-out-cubic: cubic-bezier(0.65, 0, 0.35, 1);

  --dur-fast: 150ms;
  --dur-base: 220ms;
  --dur-slow: 320ms;
}
```

## Framer Motion / Motion Presets

```ts
export const EASE_OUT = [0.22, 1, 0.36, 1] as const;

export const SPRING_SNAPPY = {
  type: "spring" as const,
  stiffness: 420,
  damping: 32,
  mass: 0.8,
};

export const fadeUpItem = {
  hidden: { opacity: 0, y: 12 },
  show: {
    opacity: 1,
    y: 0,
    transition: { duration: 0.28, ease: EASE_OUT },
  },
};
```

## Checklist chống giật & khó chịu
- Không dùng `transition-all` trong Tailwind; ghi rõ `transition-colors`, `transition-transform`, hoặc `transition-[transform,opacity]`.
- Scroll reveal (`whileInView`) luôn đặt `viewport={{ once: true, amount: 0.2 }}` để không nhấp nháy khi cuộn lên xuống.
- Popover/Dropdown luôn đặt `transform-origin` đúng hướng mở ra (ví dụ `origin-top-right`).
