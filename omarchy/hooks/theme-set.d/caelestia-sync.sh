#!/bin/bash
# Bridge an Omarchy theme into Caelestia's colour scheme.
# Triggered by omarchy-theme-set via the hook system.

set -euo pipefail

THEME_DIR="${1:-}"
[ -z "$THEME_DIR" ] && exit 0
[ -d "$THEME_DIR" ] || exit 0

THEME_NAME="$(basename "$THEME_DIR")"

# Map Omarchy theme names to Caelestia scheme names.
case "$THEME_NAME" in
    catppuccin|catppuccin-latte)  SCHEME="catppuccin" ;;
    everforest)                    SCHEME="everforest" ;;
    gruvbox)                       SCHEME="gruvbox" ;;
    nord)                          SCHEME="nord" ;;
    rose-pine)                     SCHEME="rosepine" ;;
    tokyo-night)                   SCHEME="tokyonight" ;;
    *)                             SCHEME="dynamic" ;;
esac

if command -v caelestia >/dev/null 2>&1; then
    caelestia scheme set -n "$SCHEME" >/dev/null 2>&1 || true
fi
