-- Keep the packaged defaults until the legacy Hyprlang modules are ported.
dofile("/run/current-system/sw/share/hypr/hyprland.lua")

hl.unbind("SUPER + Q")
hl.bind("SUPER + T", hl.dsp.exec_cmd("ghostty"))
