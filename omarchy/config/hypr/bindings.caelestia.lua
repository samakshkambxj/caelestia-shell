-- Omarchy + Caelestia shell keybindings.
-- Omarchy's default binds route menu/panel actions into `omarchy-shell`, which
-- does not run when Caelestia is the shell. These rebinds point the same keys
-- at Caelestia's Hyprland global shortcuts (appid "caelestia") and CLI.

-- Launcher (was: Omarchy menu root)
o.rebind("SUPER + SPACE", "Launcher", hl.dsp.global("caelestia:launcher"))
o.rebind("SUPER + SHIFT + code:201", "Launcher", hl.dsp.global("caelestia:launcher"))

-- Session menu (was: System menu)
o.rebind("SUPER + ESCAPE", "Session menu", hl.dsp.global("caelestia:session"))

-- Dashboard
o.rebind("SUPER + D", "Dashboard", hl.dsp.global("caelestia:dashboard"))

-- Sidebar / utilities
o.rebind("SUPER + CTRL + SPACE", "Sidebar", hl.dsp.global("caelestia:sidebar"))

-- Show all panels (was: Omarchy panel chords are unavailable; map a single chord)
o.rebind("SUPER + CTRL + O", "Show all", hl.dsp.global("caelestia:showall"))

-- Notifications
o.rebind("SUPER + SHIFT + N", "Clear notifications", hl.dsp.global("caelestia:clearNotifs"), { locked = true })

-- Lock screen
o.rebind("SUPER + CTRL + L", "Lock screen", hl.dsp.global("caelestia:lock"), { locked = true })

-- Clipboard and emoji (were omarchy-shell panels)
o.rebind("SUPER + CTRL + V", "Clipboard", hl.dsp.exec_cmd("pkill fuzzel || caelestia clipboard"))
o.rebind("SUPER + PERIOD", "Emoji picker", hl.dsp.exec_cmd("pkill fuzzel || caelestia emoji -p"))

-- Wallpaper / theme switchers via the Caelestia launcher (open launcher; type >wallpaper / >scheme)
o.rebind("SUPER + CTRL + W", "Wallpaper switcher", hl.dsp.global("caelestia:launcher"))
o.rebind("SUPER + SHIFT + CTRL + SPACE", "Theme switcher", hl.dsp.global("caelestia:launcher"))
