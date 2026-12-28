local function rule(match, effects)
	effects.match = match
	hl.window_rule(effects)
end

rule({ class = ".*" }, { suppress_event = "maximize" })
rule({ class = ".*" }, { opacity = "0.97 0.9" })

-- XWayland dragging fix
rule(
	{ class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
	{ no_focus = true }
)

-- Browser types
rule(
	{ class = "((google-)?[cC]hrom(e|ium)|[bB]rave-browser|[mM]icrosoft-edge|Vivaldi-stable|helium)" },
	{ tag = "+chromium-based-browser" }
)
rule({ class = "([fF]irefox|zen|librewolf)" }, { tag = "+firefox-based-browser" })
rule({ tag = "chromium-based-browser" }, { tile = true })

-- No opacity on some video sites
rule({ initial_title = [[((?i)(?:[a-z0-9-]+\.)*youtube\.com_/|app\.zoom\.us_/wc/home)]] }, { opacity = "1.0 1.0" })

hl.layer_rule({ match = { namespace = "selection" }, no_anim = true })

-- LocalSend and file picker
rule({ class = "(Share|localsend)" }, { float = true, center = true })

-- Picture-in-picture
rule({ title = "(Picture.?in.?[Pp]icture)" }, { tag = "+pip" })
rule({ tag = "pip" }, {
	float = true,
	pin = true,
	size = { 600, 338 },
	keep_aspect_ratio = true,
	border_size = 0,
	opacity = "1 1",
	move = { "(monitor_w-window_w-40)", "(monitor_h*0.04)" },
})

rule({ class = "qemu" }, { opacity = "1 1" })

-- Steam
rule({ class = "steam" }, { float = true, opacity = "1 1", idle_inhibit = "fullscreen" })
rule({ class = "steam", title = "Steam" }, { center = true, size = { 1100, 700 } })
rule({ class = "steam", title = "Friends List" }, { size = { 460, 800 } })

-- Floating windows
rule({ tag = "floating-window" }, { float = true, center = true, size = { 1000, 800 } })
rule({
	class = "(org.omarchy.bluetui|org.omarchy.impala|org.omarchy.wiremix|org.omarchy.btop|org.omarchy.terminal|org.omarchy.bash|org.gnome.NautilusPreviewer|org.gnome.Evince|com.gabm.satty|Omarchy|About|TUI.float|imv|mpv)",
}, { tag = "+floating-window" })
rule({
	class = "(xdg-desktop-portal-gtk|sublime_text|DesktopEditors|org.gnome.Nautilus)",
	title = "^(Open.*Files?|Open [F|f]older.*|Save.*Files?|Save.*As|Save|All Files|.*wants to [open|save].*|[C|c]hoose.*)",
}, { tag = "+floating-window" })
rule({ class = "(org.omarchy.calcure)" }, { tag = "+floating-window" })
rule({ class = "(org.gnome.baobab)" }, { tag = "+floating-window" })
rule({ class = "(org.localsend.localsend_app)" }, { tag = "+floating-window" })

rule({ class = "org.gnome.Calculator" }, { float = true })

-- Screensaver
rule({ class = "org.omarchy.screensaver" }, { fullscreen = true, float = true })

-- No transparency on media windows
rule({
	class = "^(zoom|vlc|mpv|org.kde.kdenlive|com.obsproject.Studio|com.github.PintaProject.Pinta|imv|org.gnome.NautilusPreviewer)$",
}, { opacity = "1 1" })

rule({ tag = "pop" }, { rounding = 8 })
rule({ tag = "noidle" }, { idle_inhibit = "always" })
rule({ class = "(Alacritty|kitty|com.mitchellh.ghostty)" }, { tag = "+terminal" })

hl.layer_rule({ match = { namespace = "walker" }, no_anim = true })

-- Webcam overlay
rule({ title = "WebcamOverlay" }, {
	float = true,
	pin = true,
	no_initial_focus = true,
	no_dim = true,
	move = { "(monitor_w-window_w-40)", "(monitor_h-window_h-40)" },
})
