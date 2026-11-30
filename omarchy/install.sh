#!/bin/bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OMARCHY_DIR="$REPO_DIR/omarchy"

echo "==> Caelestia Shell for Omarchy — installer"
echo "    source: $REPO_DIR"

# 1. Dependencies
echo "==> Installing dependencies (pacman)"
sudo pacman -S --needed --noconfirm \
    quickshell qt6-base qt6-declarative qt6-imageformats qt6-multimedia \
    qt6-shadertools cmake ninja gcc \
    ddcutil brightnessctl lm_sensors aubio libpipewire libqalculate \
    power-profiles-daemon ttf-material-symbols-variable ttf-rubik-vf \
    ttf-cascadia-code-nerd fish bash networkmanager pipewire swappy || true

# AUR deps (best effort)
if command -v paru >/dev/null 2>&1; then
    paru -S --needed --noconfirm caelestia-cli qt6-m3shapes-git quickshell-git 2>/dev/null || true
elif command -v yay >/dev/null 2>&1; then
    yay -S --needed --noconfirm caelestia-cli qt6-m3shapes-git quickshell-git 2>/dev/null || true
fi

# 2. Build
echo "==> Building shell"
cd "$REPO_DIR"
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/
cmake --build build
sudo cmake --install build

# 3. Deploy caelestia config
echo "==> Deploying Caelestia config"
mkdir -p "$HOME/.config/caelestia"
cp -f "$OMARCHY_DIR/config/caelestia/shell.json" "$HOME/.config/caelestia/shell.json"

# 4. Hyprland autostart override (backup first)
echo "==> Installing Hyprland autostart override"
if [ -f "$HOME/.config/hypr/autostart.lua" ]; then
    cp -f "$HOME/.config/hypr/autostart.lua" "$HOME/.config/hypr/autostart.lua.bak.$(date +%s)"
fi
cp -f "$OMARCHY_DIR/config/hypr/autostart.lua" "$HOME/.config/hypr/autostart.lua"

# 4b. Append Caelestia keybindings (idempotent)
echo "==> Installing Caelestia keybindings"
BINDINGS="$HOME/.config/hypr/bindings.lua"
touch "$BINDINGS"
MARKER_BEGIN="-- >>> caelestia (omarchy) >>>"
MARKER_END="-- <<< caelestia (omarchy) <<<"
# Strip any previous block
python3 - "$BINDINGS" "$MARKER_BEGIN" "$MARKER_END" <<'PY2'
import sys
path, b, e = sys.argv[1], sys.argv[2], sys.argv[3]
try:
    txt = open(path).read()
except FileNotFoundError:
    txt = ""
import re
pat = re.compile(re.escape(b) + ".*?" + re.escape(e) + "\n?", re.S)
txt = pat.sub("", txt)
open(path, "w").write(txt)
PY2
{
  echo ""
  echo "$MARKER_BEGIN"
  cat "$OMARCHY_DIR/config/hypr/bindings.caelestia.lua"
  echo "$MARKER_END"
} >> "$BINDINGS"

# 5. Theme hook
echo "==> Installing theme-sync hook"
mkdir -p "$HOME/.config/omarchy/hooks/theme-set.d"
cp -f "$OMARCHY_DIR/hooks/theme-set.d/caelestia-sync.sh" "$HOME/.config/omarchy/hooks/theme-set.d/caelestia-sync.sh"
chmod +x "$HOME/.config/omarchy/hooks/theme-set.d/caelestia-sync.sh"

# 6. Helper launch script
echo "==> Installing launch helper"
mkdir -p "$HOME/.local/bin"
cat > "$HOME/.local/bin/caelestia-shell" <<'LAUNCH'
#!/bin/bash
# Launch Caelestia shell (Omarchy integration)
QS_DISABLE_FILE_WATCHER=1 QS_NO_RELOAD_POPUP=1 QS_DISABLE_CRASH_HANDLER=1 \
    exec quickshell -c caelestia -n -d
LAUNCH
chmod +x "$HOME/.local/bin/caelestia-shell"

echo "==> Done. Restart Hyprland (log out / log in) to use Caelestia shell."
