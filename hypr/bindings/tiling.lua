local function bind(keys, desc, action, opts)
  opts = opts or {}
  opts.description = desc
  hl.bind(keys, action, opts)
end

-- Replaces omarchy-hyprland-window-close-all
local function close_all()
  for _, w in ipairs(hl.get_windows()) do
    hl.dispatch(hl.dsp.window.close({ window = w }))
  end
  hl.dispatch(hl.dsp.focus({ workspace = "1" }))
end

-- Replaces omarchy-hyprland-window-pop
local function pop()
  local w = hl.get_active_window()
  if not w then return end
  if w.pinned then
    hl.dispatch(hl.dsp.window.pin({ window = w }))
    hl.dispatch(hl.dsp.window.float({ action = "toggle", window = w }))
    hl.dispatch(hl.dsp.window.tag({ tag = "-pop", window = w }))
  else
    hl.dispatch(hl.dsp.window.float({ action = "toggle", window = w }))
    hl.dispatch(hl.dsp.window.resize({ x = 1300, y = 900, window = w }))
    hl.dispatch(hl.dsp.window.center({ window = w }))
    hl.dispatch(hl.dsp.window.pin({ window = w }))
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = w }))
    hl.dispatch(hl.dsp.window.tag({ tag = "+pop", window = w }))
  end
end

bind("SUPER + W", "Close window", hl.dsp.window.close())
bind("CTRL + ALT + DELETE", "Close all windows", close_all)

bind("SUPER + P", "Pseudo window", hl.dsp.window.pseudo())
bind("SUPER + T", "Toggle window floating/tiling", hl.dsp.window.float({ action = "toggle" }))
bind("SUPER + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
bind("SUPER + CTRL + F", "Tiled full screen",
  hl.dsp.window.fullscreen_state({ internal = 0, client = 2, action = "toggle" }))
bind("SUPER + ALT + F", "Full width", hl.dsp.window.fullscreen({ mode = "maximized" }))
bind("SUPER + O", "Pop window out (float & pin)", pop)
bind("SUPER + Y", "Toggle split", hl.dsp.layout("togglesplit"))

-- Focus and swap with H J K L
for key, dir in pairs({ H = "left", L = "right", K = "up", J = "down" }) do
  bind("SUPER + " .. key, "Move window focus " .. dir, hl.dsp.focus({ direction = dir }))
  bind("SUPER + SHIFT + " .. key, "Swap window " .. dir, hl.dsp.window.swap({ direction = dir }))
end

-- Workspaces 1-10 (keycodes 10-19)
for i = 1, 10 do
  local key = "code:" .. (i + 9)
  local ws = tostring(i)
  bind("SUPER + " .. key, "Switch to workspace " .. i, hl.dsp.focus({ workspace = ws }))
  bind("SUPER + SHIFT + " .. key, "Move window to workspace " .. i, hl.dsp.window.move({ workspace = ws }))
  bind("SUPER + SHIFT + ALT + " .. key, "Move window silently to workspace " .. i,
    hl.dsp.window.move({ workspace = ws, follow = false }))
end

-- Scratchpad
bind("SUPER + S", "Toggle scratchpad", hl.dsp.workspace.toggle_special("scratchpad"))
bind("SUPER + ALT + S", "Move window to scratchpad",
  hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }))

bind("SUPER + TAB", "Next workspace", hl.dsp.focus({ workspace = "e+1" }))
bind("SUPER + SHIFT + TAB", "Previous workspace", hl.dsp.focus({ workspace = "e-1" }))
bind("SUPER + CTRL + TAB", "Former workspace", hl.dsp.focus({ workspace = "previous" }))

bind("ALT + TAB", "Cycle to next window", hl.dsp.window.cycle_next())
bind("ALT + SHIFT + TAB", "Cycle to prev window", hl.dsp.window.cycle_next({ next = false }))
bind("ALT + TAB", "Reveal active window on top", hl.dsp.window.bring_to_top())
bind("ALT + SHIFT + TAB", "Reveal active window on top", hl.dsp.window.bring_to_top())

-- Resize (code:20 is -, code:21 is =)
local function resize(x, y) return hl.dsp.window.resize({ x = x, y = y, relative = true }) end
bind("SUPER + code:20", "Expand window left", resize(-100, 0))
bind("SUPER + code:21", "Shrink window left", resize(100, 0))
bind("SUPER + SHIFT + code:20", "Shrink window up", resize(0, -100))
bind("SUPER + SHIFT + code:21", "Expand window down", resize(0, 100))

bind("SUPER + mouse_down", "Scroll active workspace forward", hl.dsp.focus({ workspace = "e+1" }))
bind("SUPER + mouse_up", "Scroll active workspace backward", hl.dsp.focus({ workspace = "e-1" }))

bind("SUPER + mouse:272", "Move window", hl.dsp.window.drag(), { mouse = true })
bind("SUPER + mouse:273", "Resize window", hl.dsp.window.resize(), { mouse = true })
