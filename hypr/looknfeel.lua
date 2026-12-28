hl.config({
  general = {
    gaps_in = 4,
    gaps_out = 6,
    border_size = 2,
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
  },
  decoration = {
    rounding = 18,
    shadow = { enabled = true, range = 2, render_power = 3, color = "rgba(1a1a1aee)" },
    blur = { enabled = true, size = 7, passes = 3, special = true, brightness = 1, contrast = 1 },
  },
  group = {
    groupbar = {
      font_size = 12,
      font_family = "monospace",
      font_weight_active = "ultraheavy",
      font_weight_inactive = "normal",
      indicator_height = 0,
      indicator_gap = 5,
      height = 22,
      gaps_in = 5,
      gaps_out = 0,
      text_color = "rgb(ffffff)",
      text_color_inactive = "rgba(ffffff90)",
      col = { active = "rgba(00000040)", inactive = "rgba(00000020)" },
      gradients = true,
      gradient_rounding = 0,
      gradient_round_only_edges = false,
    },
  },
  animations = { enabled = true },
  dwindle = { preserve_split = true, force_split = 2 },
  master = { new_status = "master" },
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    focus_on_activate = true,
    anr_missed_pings = 3,
    on_focus_under_fullscreen = 1,
  },
  cursor = { hide_on_key_press = true },
})

local function bezier(name, x1, y1, x2, y2)
  hl.curve(name, { type = "bezier", points = { { x1, y1 }, { x2, y2 } } })
end

bezier("easeOutQuint", 0.23, 1, 0.32, 1)
bezier("easeInOutCubic", 0.65, 0.05, 0.36, 1)
bezier("linear", 0, 0, 1, 1)
bezier("almostLinear", 0.5, 0.5, 0.75, 1.0)
bezier("quick", 0.15, 0, 0.1, 1)

local function anim(leaf, speed, curve, style)
  hl.animation({ leaf = leaf, enabled = true, speed = speed, bezier = curve, style = style })
end

anim("global", 10, "default")
anim("border", 5.39, "easeOutQuint")
anim("windows", 4.79, "easeOutQuint")
anim("windowsIn", 4.1, "easeOutQuint", "popin 87%")
anim("windowsOut", 1.49, "linear", "popin 87%")
anim("fadeIn", 1.73, "almostLinear")
anim("fadeOut", 1.46, "almostLinear")
anim("fade", 3.03, "quick")
anim("layers", 3.81, "easeOutQuint")
anim("layersIn", 4, "easeOutQuint", "fade")
anim("layersOut", 1.5, "linear", "fade")
anim("fadeLayersIn", 1.79, "almostLinear")
anim("fadeLayersOut", 1.39, "almostLinear")
anim("workspaces", 2, "default")

-- Gum confirm colours
hl.env("GUM_CONFIRM_PROMPT_FOREGROUND", "6")
hl.env("GUM_CONFIRM_SELECTED_FOREGROUND", "0")
hl.env("GUM_CONFIRM_SELECTED_BACKGROUND", "2")
hl.env("GUM_CONFIRM_UNSELECTED_FOREGROUND", "0")
hl.env("GUM_CONFIRM_UNSELECTED_BACKGROUND", "8")
