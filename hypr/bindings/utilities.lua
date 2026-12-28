local function bind(keys, desc, action, opts)
  opts = opts or {}
  opts.description = desc
  if type(action) == "string" then action = hl.dsp.exec_cmd(action) end
  hl.bind(keys, action, opts)
end

-- Replaces omarchy-hyprland-workspace-toggle-gaps
local no_gaps = {}
local function toggle_gaps()
  local ws = hl.get_active_workspace()
  if not ws then return end
  local id = tostring(ws.id)
  no_gaps[id] = not no_gaps[id]
  local off = no_gaps[id]
  hl.workspace_rule({
    workspace = id,
    gaps_in = off and 0 or 4,
    gaps_out = off and 0 or 6,
    border_size = off and 0 or 2,
    no_rounding = off,
  })
end


-- Menus
bind("SUPER + SPACE", "Launch apps", "omarchy-launch-walker")
bind("SUPER + CTRL + E", "Emoji picker", "omarchy-launch-walker -m symbols")
bind("SUPER + ALT + SPACE", "Omarchy menu", "omarchy-menu")
bind("SUPER + ESCAPE", "System menu", "omarchy-menu system")
bind("XF86PowerOff", "Power menu", "omarchy-menu system", { locked = true })
bind("SUPER + CONTROL + K", "Show key bindings", "omarchy-menu-keybindings")
bind("XF86Calculator", "Calculator", "gnome-calculator")

-- Aesthetics
bind("SUPER + SHIFT + SPACE", "Toggle top bar", "omarchy-toggle-waybar")
bind("SUPER + CTRL + SPACE", "Next background in theme", "omarchy-theme-bg-next")
bind("SUPER + SHIFT + CTRL + SPACE", "Theme menu", "omarchy-menu theme")
bind("SUPER + BACKSPACE", "Toggle window transparency",
  hl.dsp.window.set_prop({ prop = "opaque", value = "toggle" }))
bind("SUPER + SHIFT + BACKSPACE", "Toggle workspace gaps", toggle_gaps)

-- Notifications
bind("SUPER + COMMA", "Dismiss last notification", "makoctl dismiss")
bind("SUPER + SHIFT + COMMA", "Dismiss all notifications", "makoctl dismiss --all")
bind("SUPER + CTRL + COMMA", "Toggle silencing notifications", [==[makoctl mode -t do-not-disturb && makoctl mode | grep -q 'do-not-disturb' && notify-send "Silenced notifications" || notify-send "Enabled notifications"]==])
bind("SUPER + ALT + COMMA", "Invoke last notification", "makoctl invoke")
bind("SUPER + SHIFT + ALT + COMMA", "Restore last notification", "makoctl restore")

-- Toggles
bind("SUPER + CTRL + I", "Toggle locking on idle", "omarchy-toggle-idle")
bind("SUPER + CTRL + N", "Toggle nightlight", "omarchy-toggle-nightlight")

-- Apple Display brightness
bind("CTRL + F1", "Apple Display brightness down", "omarchy-cmd-apple-display-brightness -5000")
bind("CTRL + F2", "Apple Display brightness up", "omarchy-cmd-apple-display-brightness +5000")
bind("SHIFT + CTRL + F2", "Apple Display full brightness", "omarchy-cmd-apple-display-brightness +60000")

-- Captures
bind("PRINT", "Screenshot with editing", "omarchy-cmd-screenshot")
bind("SHIFT + PRINT", "Screenshot to clipboard", "omarchy-cmd-screenshot smart clipboard")
bind("ALT + PRINT", "Screenrecording", "omarchy-menu screenrecord")
bind("SUPER + PRINT", "Color picker", "pkill hyprpicker || hyprpicker -a")
bind("SUPER + CTRL + S", "Share", "omarchy-menu share")

-- Information
bind("SUPER + CTRL + ALT + T", "Show time", [==[notify-send "    $(date +"%A %H:%M  —  %d %B W%V %Y")"]==])
bind("SUPER + CTRL + ALT + B", "Show battery remaining", [==[notify-send "󰁹    Battery is at $(omarchy-battery-remaining)%"]==])

-- Control panels
bind("SUPER + CTRL + A", "Audio controls", "omarchy-launch-audio")
bind("SUPER + CTRL + B", "Bluetooth controls", "omarchy-launch-bluetooth")
bind("SUPER + CTRL + W", "Wifi controls", "omarchy-launch-wifi")
bind("SUPER + CTRL + T", "Activity", "omarchy-launch-tui btop")
bind("SUPER + CTRL + L", "Lock system", "omarchy-lock-screen")
