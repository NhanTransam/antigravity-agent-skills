# Engine Router & Game Architecture Patterns

## 1. Engine Detection & Core Idioms

| Dấu hiệu dự án | Engine | Idiom bắt buộc |
| :--- | :--- | :--- |
| `project.godot` | **Godot 4.x** | Typed GDScript (`var hp: int = 100`), dùng `signal` truyền lên, gọi hàm truyền xuống ("Call down, signal up"), dùng `Resource` chia sẻ dữ liệu, `call_deferred()` khi đổi scene tree trong callback physics |
| `Assets/` + `ProjectSettings/` | **Unity 6** | Tách dữ liệu bằng `ScriptableObject`, cache `GetComponent` trong `Awake()`, không cấp phát `new` hay LINQ trong `Update()`/`FixedUpdate()`, dùng `ObjectPool<T>` cho đạn/enemy |
| `package.json` (`phaser` / `three`) | **Web Game (TS)** | Fixed-timestep accumulator (`const STEP = 1 / 60; clamp dt <= 0.05` để tránh spiral of death khi chuyển tab trình duyệt), hủy event listener & GPU buffer khi đổi scene |

## 2. Mẫu Fixed-Timestep Accumulator chuẩn (Web / Custom Engine)

```ts
const FIXED_DT = 1 / 60;
let accumulator = 0;
let lastTime = performance.now();

function frame(now: number) {
  const frameDt = Math.min((now - lastTime) / 1000, 0.05); // Chống giật khi đổi tab
  lastTime = now;
  accumulator += frameDt;

  while (accumulator >= FIXED_DT) {
    stepPhysicsAndLogic(FIXED_DT);
    accumulator -= FIXED_DT;
  }

  const alpha = accumulator / FIXED_DT;
  renderInterpolated(alpha);
  requestAnimationFrame(frame);
}
```
