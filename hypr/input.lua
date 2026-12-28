hl.config({
  input = {
    -- kb_layout = "us,dk,eu",
    kb_layout = "gb",
    kb_options = "caps:escape",
    repeat_rate = 40,
    repeat_delay = 600,
    numlock_by_default = true,
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      -- natural_scroll = true,
      -- clickfinger_behavior = true,
      scroll_factor = 0.4,
    },
  },
  misc = {
    key_press_enables_dpms = false,
    mouse_move_enables_dpms = false,
  },
})

-- Scroll nicely in the terminal
hl.window_rule({ match = { class = "(Alacritty|kitty)" }, scroll_touchpad = 1.5 })
hl.window_rule({ match = { class = "com.mitchellh.ghostty" }, scroll_touchpad = 0.2 })

-- hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
