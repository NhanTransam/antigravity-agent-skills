# Tailwind v4 & shadcn/ui Component Patterns

## 1. Cấu hình `globals.css` chuẩn Tailwind v4

```css
@import "tailwindcss";

:root {
  --background: oklch(0.99 0.003 250);
  --foreground: oklch(0.16 0.015 255);
  --surface: oklch(0.965 0.005 250);
  --muted-foreground: oklch(0.47 0.015 255);
  --border: oklch(0.90 0.008 250);
  --primary: oklch(0.52 0.18 255);
  --primary-foreground: oklch(0.99 0 0);
  --ring: oklch(0.52 0.18 255 / 0.45);
  --radius: 0.75rem;
}

.dark {
  --background: oklch(0.14 0.008 260);
  --foreground: oklch(0.95 0.005 260);
  --surface: oklch(0.19 0.01 260);
  --muted-foreground: oklch(0.68 0.01 260);
  --border: oklch(1 0 0 / 0.10);
  --primary: oklch(0.76 0.15 155);
  --primary-foreground: oklch(0.14 0.01 155);
}

@theme inline {
  --color-background: var(--background);
  --color-foreground: var(--foreground);
  --color-surface: var(--surface);
  --color-muted-foreground: var(--muted-foreground);
  --color-border: var(--border);
  --color-primary: var(--primary);
  --color-primary-foreground: var(--primary-foreground);
  --color-ring: var(--ring);
  --radius-lg: var(--radius);
}
```

## 2. Helper `cn()` chuẩn

```ts
import { clsx, type ClassValue } from "clsx";
import { twMerge } from "tailwind-merge";

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}
```

## 3. Mẫu Button React 19 + CVA + `data-slot`

```tsx
import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";
import { cn } from "@/lib/utils";

const buttonVariants = cva(
  "inline-flex items-center justify-center gap-2 rounded-lg text-sm font-medium transition-[background-color,color,transform,opacity] duration-150 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 active:scale-[0.98]",
  {
    variants: {
      variant: {
        default: "bg-primary text-primary-foreground hover:opacity-90",
        outline: "border border-border bg-transparent hover:bg-surface",
        ghost: "hover:bg-surface text-foreground",
      },
      size: {
        sm: "h-9 px-3 text-xs",
        md: "h-10 px-4",
        lg: "h-11 px-6 text-base",
        icon: "size-10",
      },
    },
    defaultVariants: {
      variant: "default",
      size: "md",
    },
  }
);

export function Button({
  className,
  variant,
  size,
  ...props
}: React.ComponentProps<"button"> & VariantProps<typeof buttonVariants>) {
  return (
    <button
      data-slot="button"
      className={cn(buttonVariants({ variant, size }), className)}
      {...props}
    />
  );
}
```
