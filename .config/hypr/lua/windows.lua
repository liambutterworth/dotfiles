hl.window_rule({
    name  = 'suppress-maximize-events',
    match = { class = '.*' },
    suppress_event = 'maximize',
})

hl.window_rule({
    name = 'fix-xwayland-drags',
    no_focus = true,

    match = {
        class = '^$',
        title = '^$',
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
})

hl.window_rule({
    name = 'move-hyprland-run',
    match = { class = 'hyprland-run' },
    move = '20 monitor_h-120',
    float = true,
})

hl.window_rule({
    name = 'terminal-launcher',
    match = { class = '^(terminal.launcher)$' },
    float = true,
    size = { 512, 256 },
    center = true,
    stay_focused = true,
})
