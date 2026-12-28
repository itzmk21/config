hl.on("hyprland.start", function()
  local commands = {
    "uwsm-app -- hypridle",
    "uwsm-app -- mako",
    "uwsm-app -- waybar",
    "uwsm-app -- fcitx5",
    "uwsm-app -- swaybg -i ~/.config/omarchy/current/background -m fill",
    "uwsm-app -- swayosd-server",
    "/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1",
    "omarchy-cmd-first-run",
    -- Slow app launch fix
    "systemctl --user import-environment $(env | cut -d'=' -f 1)",
    "dbus-update-activation-environment --systemd --all",
    "uwsm app -- hyprsunset",
    "uwsm app -- localsend --hidden",
  }
  for _, cmd in ipairs(commands) do
    hl.exec_cmd(cmd)
  end
end)
