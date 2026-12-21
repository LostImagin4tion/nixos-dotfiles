-- 3840 x 2160 at 5/3 gives a 2304 x 1296 logical desktop.
hl.monitor({
    output = "desc:Microstep MPG 274U E16M",
    mode = "3840x2160@120",
    position = "auto",
    scale = 5 / 3,
})
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

hl.env("XCURSOR_SIZE", "22")
hl.env("HYPRCURSOR_SIZE", "22")

hl.config({
    input = {
        kb_layout = "us,ru",
        kb_options = "grp:alt_shift_toggle",
        follow_mouse = 1,
        touchpad = { natural_scroll = false },
    },
    dwindle = { preserve_split = true },
    master = { new_status = "master" },
    misc = { disable_hyprland_logo = true },
})

-- Match the executable in the current Nix store generation.
local portal = os.getenv("HYPRLAND_PORTAL_BINARY")
if portal then
    hl.permission({
        binary = "^" .. portal:gsub("%.", "[.]") .. "$",
        type = "screencopy",
        mode = "allow",
    })
end

hl.window_rule({
    name = "suppress-maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

require("modules.appearance")
require("modules.bindings")
