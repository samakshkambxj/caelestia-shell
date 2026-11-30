# Caelestia Shell for Omarchy

This directory contains the Omarchy integration layer for the Caelestia shell
fork. It turns the upstream Quickshell-based Caelestia shell into a drop-in
replacement for `omarchy-shell` on an Omarchy (Arch + Hyprland) system.

## What this is

> Note: Omarchy's own menu (SUPER+SPACE `omarchy.menu`) is part of
> `omarchy-shell` and does **not** run under Caelestia. This fork rebinds
> SUPER+SPACE to the Caelestia launcher, SUPER+ESCAPE to the session menu,
> and provides Caelestia's clipboard/emoji/wallpaper/theme flows. Other
> Omarchy menu routes (system/capture/share/etc.) are not ported — use the
> Caelestia launcher's `>` commands or the Caelestia CLI instead.

- **Shell source**: the Caelestia Quickshell modules in this repository
  (bar, dashboard, notifications, OSD, lock screen, launcher, ...).
- **Omarchy integration**: configs, hooks, keybindings, and an installer that
  wire the shell into Omarchy's Hyprland session, theming, and default apps.

## Status

This is a community fork. It replaces `omarchy-shell` entirely, so expect
Omarchy to not behave stock out of the box (see the compatibility notes).
Quattro/omarchy-shell plugins are **not** supported — Caelestia has a fixed
module set and no plugin loader.

## Install

```sh
git clone https://github.com/samakshkambxj/caelestia-shell.git ~/Projects/caelestia-shell
cd ~/Projects/caelestia-shell
./omarchy/install.sh
```

The installer:
1. Installs build/runtime dependencies (pacman + AUR where needed).
2. Builds and installs the shell via CMake.
3. Deploys `omarchy/config/caelestia/shell.json` to `~/.config/caelestia/`.
4. Installs the `caelestia-system-lock` helper and theme-sync hook.
5. Rebinds Hyprland autostart to launch Caelestia instead of `omarchy-shell`.
6. Adds the Caelestia keybindings.

## Uninstall

```sh
./omarchy/uninstall.sh
```

Restores stock Omarchy shell launch and configs (backups are kept under
`~/.config/omarchy/...*.bak.<timestamp>`).

## Theming

Theme switches are bridged live: `omarchy-theme-set` triggers
`omarchy/hooks/theme-set.d/caelestia-sync.sh`, which translates the active
Omarchy theme's `colors.toml` into Caelestia's Material 3 scheme and reloads
the shell.

## Files

- `config/caelestia/shell.json` — Caelestia shell defaults tuned for Omarchy.
- `config/hypr/` — Hyprland autostart/keybind overrides.
- `hooks/theme-set.d/caelestia-sync.sh` — theme bridge.
- `scripts/` — helper scripts (launch, lock, ...).
- `install.sh` / `uninstall.sh` — installers.
