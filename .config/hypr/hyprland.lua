------------------
---- MONITORS ----
------------------

hl.monitor({
    output = '',
    mode = 'preferred',
    position = 'auto',
    scale = 'auto',
})

-------------------
---- AUTOSTART ----
-------------------

hl.on('hyprland.start', function ()
  hl.exec_cmd('hyprpaper')
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env('XCURSOR_SIZE', '24')
hl.env('HYPRCURSOR_SIZE', '24')

-----------------------
---- LOOK AND FEEL ----
-----------------------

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
})

hl.curve('easeOutQuint', { type = 'bezier', points = { {0.23, 1},    {0.32, 1}    } })
hl.curve('easeInOutCubic', { type = 'bezier', points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve('linear', { type = 'bezier', points = { {0, 0},       {1, 1}       } })
hl.curve('almostLinear', { type = 'bezier', points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve('quick', { type = 'bezier', points = { {0.15, 0},    {0.1, 1}     } })
hl.curve('easy', { type = 'spring', mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = 'global',        enabled = true,  speed = 10,   bezier = 'default' })
hl.animation({ leaf = 'border',        enabled = true,  speed = 5.39, bezier = 'easeOutQuint' })
hl.animation({ leaf = 'windows',       enabled = true,  speed = 4.79, spring = 'easy' })
hl.animation({ leaf = 'windowsIn',     enabled = true,  speed = 4.1,  spring = 'easy',         style = 'popin 87%' })
hl.animation({ leaf = 'windowsOut',    enabled = true,  speed = 1.49, bezier = 'linear',       style = 'popin 87%' })
hl.animation({ leaf = 'fadeIn',        enabled = true,  speed = 1.73, bezier = 'almostLinear' })
hl.animation({ leaf = 'fadeOut',       enabled = true,  speed = 1.46, bezier = 'almostLinear' })
hl.animation({ leaf = 'fade',          enabled = true,  speed = 3.03, bezier = 'quick' })
hl.animation({ leaf = 'layers',        enabled = true,  speed = 3.81, bezier = 'easeOutQuint' })
hl.animation({ leaf = 'layersIn',      enabled = true,  speed = 4,    bezier = 'easeOutQuint', style = 'fade' })
hl.animation({ leaf = 'layersOut',     enabled = true,  speed = 1.5,  bezier = 'linear',       style = 'fade' })
hl.animation({ leaf = 'fadeLayersIn',  enabled = true,  speed = 1.79, bezier = 'almostLinear' })
hl.animation({ leaf = 'fadeLayersOut', enabled = true,  speed = 1.39, bezier = 'almostLinear' })
hl.animation({ leaf = 'workspaces',    enabled = true,  speed = 1.94, bezier = 'almostLinear', style = 'fade' })
hl.animation({ leaf = 'workspacesIn',  enabled = true,  speed = 1.21, bezier = 'almostLinear', style = 'slide' })
hl.animation({ leaf = 'workspacesOut', enabled = true,  speed = 1.94, bezier = 'almostLinear', style = 'slide' })
hl.animation({ leaf = 'zoomFactor',    enabled = true,  speed = 7,    bezier = 'quick' })

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false,
    },
})

----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = 'us',
        follow_mouse = 2,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = 'horizontal',
    action = 'workspace'
})

---------------------
---- KEYBINDINGS ----
---------------------

hl.bind('super + backspace', hl.dsp.workspace.toggle_special('magic'))
hl.bind('super + shift + backspace', hl.dsp.window.move({ workspace = 'special:magic' }))
hl.bind('super + comma', hl.dsp.focus({ monitor = 'left' }))
hl.bind('super + shift + comma', hl.dsp.window.move({ monitor = 'left' }))
hl.bind('super + semicolon', hl.dsp.focus({ monitor = 'right' }))
hl.bind('super + shift + semicolon', hl.dsp.window.move({ monitor = 'right' }))
hl.bind('super + q', hl.dsp.window.close())
hl.bind('super + r', hl.dsp.exec_cmd('ghostty --class=terminal.launcher -e fish -c launcher'))
hl.bind('super + shift + r', hl.dsp.exec_cmd('pkill hyprpaper; hyprpaper &'))
hl.bind('super + t', hl.dsp.exec_cmd('ghostty'))
hl.bind('super + g', hl.dsp.exec_cmd('obsidian'))
hl.bind('super + b', hl.dsp.exec_cmd('vivaldi'))
hl.bind('super + s', hl.dsp.exec_cmd('hyprshot -m region'))
hl.bind('super + shift + s', hl.dsp.exec_cmd('hyprshot -m output'))
hl.bind('super + f', hl.dsp.window.fullscreen({ mode = 'fullscreen', action = 'toggle' }))
hl.bind('super + shift + y', hl.dsp.layout('splitratio 0.5 exact'))
hl.bind('super + y', hl.dsp.layout('rotatesplit 90'))
hl.bind('super + shift + y', hl.dsp.layout('rotatesplit -90'))
hl.bind('super + u', hl.dsp.layout('swapsplit'))
hl.bind('super + shift + u', hl.dsp.layout('splitratio 1 exact'))
hl.bind('super + i', hl.dsp.layout('splitratio -0.05'))
hl.bind('super + shift + i', hl.dsp.layout('splitratio 0.66 exact'))
hl.bind('super + o', hl.dsp.layout('splitratio +0.05'))
hl.bind('super + shift + o', hl.dsp.layout('splitratio 1.33 exact'))
hl.bind('super + m', hl.dsp.layout('movetoroot'))
hl.bind('super + n', hl.dsp.focus({ workspace = 'm+1' }))
hl.bind('super + shift + n', hl.dsp.window.move({ workspace = 'r+1' }))
hl.bind('super + p', hl.dsp.focus({ workspace = 'm-1' }))
hl.bind('super + shift + p', hl.dsp.window.move({ workspace = 'r-1' }))
hl.bind('super + h', hl.dsp.focus({ direction = 'left' }))
hl.bind('super + shift + h', hl.dsp.window.swap({ direction = 'left' }))
hl.bind('super + j', hl.dsp.focus({ direction = 'down' }))
hl.bind('super + shift + j', hl.dsp.window.swap({ direction = 'down' }))
hl.bind('super + k', hl.dsp.focus({ direction = 'up' }))
hl.bind('super + shift + k', hl.dsp.window.swap({ direction = 'up' }))
hl.bind('super + l', hl.dsp.focus({ direction = 'right' }))
hl.bind('super + shift + l', hl.dsp.window.swap({ direction = 'right' }))

hl.bind('xf86audioraisevolume', hl.dsp.exec_cmd('wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+'), { locked = true, repeating = true })
hl.bind('xf86audiolowervolume', hl.dsp.exec_cmd('wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-'), { locked = true, repeating = true })
hl.bind('xf86audiomute', hl.dsp.exec_cmd('wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle'), { locked = true, repeating = true })
hl.bind('xf86audiomicmute',hl.dsp.exec_cmd('wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle'), { locked = true, repeating = true })
hl.bind('xf86monbrightnessup', hl.dsp.exec_cmd('brightnessctl -e4 -n2 set 5%+'), { locked = true, repeating = true })
hl.bind('xf86monbrightnessdown',hl.dsp.exec_cmd('brightnessctl -e4 -n2 set 5%-'), { locked = true, repeating = true })
hl.bind('xf86audionext', hl.dsp.exec_cmd('playerctl next'), { locked = true })
hl.bind('xf86audiopause', hl.dsp.exec_cmd('playerctl play-pause'), { locked = true })
hl.bind('xf86audioplay', hl.dsp.exec_cmd('playerctl play-pause'), { locked = true })
hl.bind('xf86audioprev', hl.dsp.exec_cmd('playerctl previous'), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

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
