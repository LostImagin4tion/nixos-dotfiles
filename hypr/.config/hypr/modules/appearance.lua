hl.config({
    general = {
        layout = "dwindle",
        gaps_in = 4,
        gaps_out = 4,
        border_size = 2,
        col = {
            active_border = {
                colors = { "rgba(33ccffee)", "rgba(00ff99ee)" },
                angle = 45,
            },
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = false,
        allow_tearing = false,
    },
    decoration = {
        rounding = 10,
        rounding_power = 2,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },
    animations = { enabled = true },
})

hl.curve("easeOutQuint", {
    type = "bezier",
    points = { { 0.23, 1 }, { 0.32, 1 } },
})
hl.curve("linear", {
    type = "bezier",
    points = { { 0, 0 }, { 1, 1 } },
})
hl.curve("almostLinear", {
    type = "bezier",
    points = { { 0.5, 0.5 }, { 0.75, 1 } },
})
hl.curve("quick", {
    type = "bezier",
    points = { { 0.15, 0 }, { 0.1, 1 } },
})

local function animate(leaf, speed, bezier, style)
    hl.animation({
        leaf = leaf,
        enabled = true,
        speed = speed,
        bezier = bezier,
        style = style,
    })
end

animate("global", 10, "default")
animate("border", 5.39, "easeOutQuint")
animate("windows", 4.79, "easeOutQuint")
animate("windowsIn", 4.1, "easeOutQuint", "popin 87%")
animate("windowsOut", 1.49, "linear", "popin 87%")
animate("fade", 3.03, "quick")
animate("fadeIn", 1.73, "almostLinear")
animate("fadeOut", 1.46, "almostLinear")
animate("layers", 3.81, "easeOutQuint")
animate("layersIn", 4, "easeOutQuint", "fade")
animate("layersOut", 1.5, "linear", "fade")
animate("fadeLayersIn", 1.79, "almostLinear")
animate("fadeLayersOut", 1.39, "almostLinear")
animate("workspaces", 1.94, "almostLinear", "fade")
animate("workspacesIn", 1.21, "almostLinear", "fade")
animate("workspacesOut", 1.94, "almostLinear", "fade")
