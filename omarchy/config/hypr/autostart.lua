-- Omarchy + Caelestia shell autostart.
-- Replaces omarchy-launch-shell with the Caelestia shell.
hl.on("hyprland.start", function()
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")

  hl.exec_cmd("caelestia-shell")
  hl.exec_cmd("omarchy-provision-first-run")
  hl.exec_cmd("omarchy-powerprofiles-init")
  hl.exec_cmd("omarchy-hyprland-software-rendering")
  hl.exec_cmd(o.launch("omarchy-hyprland-monitor-watch"))

  hl.exec_cmd(
    "sleep 2 && " .. o.launch("udiskie --automount --no-notify --no-tray --password-prompt 'omarchy-drive-unlock {device_file}'")
  )

  hl.exec_cmd("sleep 2 && omarchy-hook post-boot")
end)
