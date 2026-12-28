-- OSD on the focused monitor only
local osd = [[swayosd-client --monitor "$(hyprctl monitors -j | jq -r '.[] | select(.focused == true).name')"]]

local function media(keys, desc, args, repeating)
  hl.bind(keys, hl.dsp.exec_cmd(osd .. " " .. args),
    { description = desc, locked = true, repeating = repeating })
end

media("XF86AudioRaiseVolume", "Volume up", "--output-volume raise", true)
media("XF86AudioLowerVolume", "Volume down", "--output-volume lower", true)
media("XF86AudioMute", "Mute", "--output-volume mute-toggle", true)
media("XF86AudioMicMute", "Mute microphone", "--input-volume mute-toggle", true)
media("XF86MonBrightnessUp", "Brightness up", "--brightness raise", true)
media("XF86MonBrightnessDown", "Brightness down", "--brightness lower", true)

media("ALT + XF86AudioRaiseVolume", "Volume up precise", "--output-volume +1", true)
media("ALT + XF86AudioLowerVolume", "Volume down precise", "--output-volume -1", true)
media("ALT + XF86MonBrightnessUp", "Brightness up precise", "--brightness +1", true)
media("ALT + XF86MonBrightnessDown", "Brightness down precise", "--brightness -1", true)

media("XF86AudioNext", "Next track", "--playerctl next", false)
media("XF86AudioPause", "Pause", "--playerctl play-pause", false)
media("XF86AudioPlay", "Play", "--playerctl play-pause", false)
media("XF86AudioPrev", "Previous track", "--playerctl previous", false)

hl.bind("SUPER + XF86AudioMute", hl.dsp.exec_cmd("omarchy-cmd-audio-switch"),
  { description = "Switch audio output", locked = true })
