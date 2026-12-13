#!/usr/bin/env bash
# Quick static audit script for modern web projects (React/Next.js/Vite/Tailwind)
set -u

TARGET_DIR="${1:-.}"
echo "=== Web Project Audit: $TARGET_DIR ==="

if [ ! -d "$TARGET_DIR" ]; then
  echo "Error: Directory '$TARGET_DIR' not found."
  exit 1
fi

SRC_DIRS=()
for d in "$TARGET_DIR/src" "$TARGET_DIR/app" "$TARGET_DIR/components" "$TARGET_DIR/pages"; do
  [ -d "$d" ] && SRC_DIRS+=("$d")
done
if [ ${#SRC_DIRS[@]} -eq 0 ]; then
  SRC_DIRS=("$TARGET_DIR")
fi

echo ""
echo "[1/4] Scanning for common UI/Performance anti-patterns..."

scan_pattern() {
  local label="$1"
  local pattern="$2"
  local matches
  matches=$(rg -n --glob '!node_modules/**' --glob '!.next/**' --glob '!dist/**' --glob '!build/**' "$pattern" "${SRC_DIRS[@]}" 2>/dev/null | head -n 10)
  if [ -n "$matches" ]; then
    echo "  [WARN] $label:"
    echo "$matches" | sed 's/^/    /'
  else
    echo "  [OK]   $label"
  fi
}

scan_pattern "h-screen (prefer min-h-[100dvh] for mobile safety)" '\bh-screen\b'
scan_pattern "transition-all (prefer explicit transition-colors/transform)" '\btransition-all\b'
scan_pattern "Pure black #000000 (prefer near-black/semantic token)" '#000000\b'
scan_pattern "AI-slop purple/indigo gradient classes" '(from-purple-|from-violet-|to-purple-|to-indigo-)'
scan_pattern "Leftover console.log statements" 'console\.log\('
scan_pattern "Raw dangerouslySetInnerHTML usage" 'dangerouslySetInnerHTML'

echo ""
echo "[2/4] Checking TypeScript..."
if [ -f "$TARGET_DIR/tsconfig.json" ]; then
  (cd "$TARGET_DIR" && npx --no-install tsc --noEmit) && echo "  [OK] TypeScript check passed" || echo "  [FAIL] TypeScript errors found"
else
  echo "  [SKIP] No tsconfig.json found"
fi

echo ""
echo "[3/4] Checking ESLint..."
if [ -f "$TARGET_DIR/package.json" ] && rg -q '"lint"' "$TARGET_DIR/package.json"; then
  (cd "$TARGET_DIR" && npm run lint) && echo "  [OK] Lint passed" || echo "  [FAIL] Lint issues found"
else
  echo "  [SKIP] No lint script in package.json"
fi

echo ""
echo "[4/4] Checking Production Build..."
if [ -f "$TARGET_DIR/package.json" ] && rg -q '"build"' "$TARGET_DIR/package.json"; then
  (cd "$TARGET_DIR" && npm run build) && echo "  [OK] Build succeeded" || echo "  [FAIL] Build failed"
else
  echo "  [SKIP] No build script in package.json"
fi

echo ""
echo "=== Audit Complete ==="
