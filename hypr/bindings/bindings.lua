local function run(keys, desc, cmd)
  hl.bind(keys, hl.dsp.exec_cmd(cmd), { description = desc })
end

local brave = "uwsm app -- brave --new-window --ozone-platform=wayland"
local helium = "uwsm app -- helium-browser --new-window --ozone-platform=wayland"

run("SUPER + RETURN", "Terminal", [[uwsm-app -- xdg-terminal-exec --dir="$(omarchy-cmd-terminal-cwd)"]])
run("SUPER + SHIFT + F", "File manager", "omarchy-launch-tui fish -c yazi")
hl.bind("SUPER + SHIFT + ALT + F", hl.dsp.exec_cmd("nautilus"))
run("SUPER + SHIFT + B", "Browser", brave)
run("SUPER + SHIFT + C", "Chromium", helium)
run("SUPER + SHIFT + N", "Editor", "omarchy-launch-tui nvim")
run("SUPER + SHIFT + T", "Activity", "omarchy-launch-tui btop")
run("SUPER + SHIFT + D", "Docker", "omarchy-launch-tui lazydocker")
run("SUPER + CTRL + P", "Suspend", "systemctl suspend")
