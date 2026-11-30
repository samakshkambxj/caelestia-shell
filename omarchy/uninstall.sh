#!/bin/bash
set -euo pipefail

echo "==> Uninstalling Caelestia Shell for Omarchy"

# Restore most recent autostart backup
latest=$(ls -t "$HOME/.config/hypr"/autostart.lua.bak.* 2>/dev/null | head -1)
if [ -n "$latest" ]; then
    cp -f "$latest" "$HOME/.config/hypr/autostart.lua"
    echo "    restored $latest"
fi

rm -f "$HOME/.config/omarchy/hooks/theme-set.d/caelestia-sync.sh"
rm -f "$HOME/.local/bin/caelestia-shell"

echo "==> Done. omarchy-shell will be used again after restarting the session."
