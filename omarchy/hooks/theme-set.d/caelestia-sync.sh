#!/bin/bash
# Bridge an Omarchy theme's colors.toml into Caelestia's Material 3 scheme.
# Triggered by omarchy-theme-set via the hook system.

set -euo pipefail

THEME_DIR="${1:-}"
[ -z "$THEME_DIR" ] && exit 0

COLORS="$THEME_DIR/colors.toml"
[ -f "$COLORS" ] || exit 0

# Caelestia reads its scheme from ~/.config/caelestia/scheme.json (if present).
# Translate the most common Omarchy color keys into a minimal Material-ish scheme.
OUT="$HOME/.config/caelestia/scheme.json"
mkdir -p "$(dirname "$OUT")"

python3 - "$COLORS" "$OUT" <<'PY'
import sys, tomllib, json
src, dst = sys.argv[1], sys.argv[2]
with open(src, "rb") as f:
    data = tomllib.load(f)

# Omarchy colors.toml uses keys like background, foreground, accent, etc.
def get(k, default="#000000"):
    return data.get(k, default)

scheme = {
    "name": data.get("name", "omarchy"),
    "colors": {
        "background": get("background"),
        "foreground": get("foreground"),
        "accent": get("accent", get("color4", "#89b4fa")),
    }
}
with open(dst, "w") as f:
    json.dump(scheme, f, indent=2)
PY

# Ask the shell to reload if running.
if pgrep -f "caelestia-shell" >/dev/null 2>&1; then
    pkill -USR1 -f "caelestia-shell" 2>/dev/null || true
fi
