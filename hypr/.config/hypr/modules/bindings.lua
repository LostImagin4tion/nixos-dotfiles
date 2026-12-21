local bind, dsp = hl.bind, hl.dsp

bind("SUPER + T", dsp.exec_cmd("ghostty"))
bind("SUPER + E", dsp.exec_cmd("dolphin"))
bind("SUPER + space", dsp.exec_cmd("rofi -show drun"))
bind("ALT + space", dsp.exec_cmd("rofi -show drun"))
bind("ALT + Tab", dsp.window.cycle_next())
bind("ALT + SHIFT + Tab", dsp.window.cycle_next({ next = false }))
bind("SUPER + M", dsp.exec_cmd("uwsm stop"))
bind("CTRL + SHIFT + Q", dsp.exec_cmd("hyprlock"))
bind("CTRL + F9", dsp.exec_cmd("hyprshot -m output"))
bind("CTRL + F10", dsp.exec_cmd("hyprshot -m window"))
bind("CTRL + F11", dsp.exec_cmd("hyprshot -m region"))

-- Switch only on release so Alt+Shift+Tab can cycle windows backwards.
local layout = { locked = true, release = true, non_consuming = true }
for _, key in ipairs({
    "ALT + Shift_L",
    "ALT + Shift_R",
    "SHIFT + Alt_L",
    "SHIFT + Alt_R",
}) do
    bind(key, dsp.exec_cmd("hyprctl switchxkblayout all next"), layout)
end

bind("SUPER + C", dsp.window.close())
bind("SUPER + V", dsp.window.float({ action = "toggle" }))
bind("SUPER + P", dsp.window.pseudo())
bind("SUPER + J", dsp.layout("togglesplit"))
bind("SUPER + mouse:272", dsp.window.drag(), { mouse = true })
bind("SUPER + mouse:273", dsp.window.resize(), { mouse = true })

for _, direction in ipairs({
    "left",
    "right",
    "up",
    "down",
}) do
    bind("SUPER + " .. direction, dsp.focus({ direction = direction }))
end

for workspace = 1, 10 do
    local key = workspace % 10
    bind("SUPER + " .. key, dsp.focus({ workspace = workspace }))
    bind("SUPER + SHIFT + " .. key, dsp.window.move({ workspace = workspace }))
end

bind("SUPER + S", dsp.workspace.toggle_special("magic"))
bind("SUPER + SHIFT + S", dsp.window.move({ workspace = "special:magic" }))
bind("SUPER + mouse_down", dsp.focus({ workspace = "e+1" }))
bind("SUPER + mouse_up", dsp.focus({ workspace = "e-1" }))

local locked = { locked = true }
local repeating = { locked = true, repeating = true }
bind(
    "XF86AudioRaiseVolume",
    dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    repeating
)
bind(
    "XF86AudioLowerVolume",
    dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    repeating
)
bind(
    "XF86AudioMute",
    dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    locked
)
bind(
    "XF86AudioMicMute",
    dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    locked
)
bind(
    "XF86MonBrightnessUp",
    dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
    repeating
)
bind(
    "XF86MonBrightnessDown",
    dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
    repeating
)
bind("XF86AudioNext", dsp.exec_cmd("playerctl next"), locked)
bind("XF86AudioPause", dsp.exec_cmd("playerctl play-pause"), locked)
bind("XF86AudioPlay", dsp.exec_cmd("playerctl play-pause"), locked)
bind("XF86AudioPrev", dsp.exec_cmd("playerctl previous"), locked)
