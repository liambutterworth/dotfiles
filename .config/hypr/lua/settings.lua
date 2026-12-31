hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 8,
        border_size = 1,
        layout = 'dwindle',

        col = {
            active_border = 'rgba(33ccffee)',
            inactive_border = 'rgba(595959aa)',
        },
    },

    decoration = {
        rounding = 4,
        rounding_power = 2,

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },
    },

    animations = {
        enabled = true,
    },

    render = {
        cm_auto_hdr = 0,
    },

    dwindle = {
        preserve_split = true,
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false,
    },

    input = {
        kb_layout = 'us',
        follow_mouse = 2,

        touchpad = {
            natural_scroll = true,
        },
    },
})
