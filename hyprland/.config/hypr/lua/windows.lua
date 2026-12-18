-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/

hl.window_rule({
    name = "Plarium-RAID",
    match = {title = "^Plarium.*" },
    float = true,
    center = true
})

hl.window_rule({
    name = "suppress-maximize-events",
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

hl.window_rule({
    name = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name = "android-emulator-float",
    match = { class = "^Emulator$" },
    float = true,
})

hl.window_rule({
    name = "steam-games-fullscreen",
    match = { class = "^steam_app_[0-9]+$" },
    float = true,
    fullscreen = true,
})

hl.window_rule({
    name = "gamescope-fullscreen",
    match = { class = "^gamescope$" },
    float = true,
    fullscreen = true,
})

hl.window_rule({
    name = "conky-below",
    --match = { class = "^[Cc]onky$" },
    match = { class = "^(conky)$" },
    float = true,
    pin = true,
    no_shadow =  true,
    no_anim = true,
    no_focus = true,
    keep_aspect_ratio = true,
    no_initial_focus = true,
})

hl.window_rule({
    name = "floating-terminal",
    match = { class = "^floating-terminal$" },
    float = true,
    size = "750 500",
    center = true,
})

hl.window_rule({
    name = "wifi-popup",
    match = { class = "^wifi-popup$" },
    float = true,
    size = "520 420",
    center = true,
})






