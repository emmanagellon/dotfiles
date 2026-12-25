-- section: window rules
local suppressMaximizeRule = hl.window_rule({
    -- ignore maximize requests from all apps
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- fixes some dragging problems with xwayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- float and center these apps
hl.window_rule({
    name = "float-satty",
    match = {
        class = "^com\\.gabm\\.satty$",
    },
    float  = true,
    center = true,
    size   = "1000 700",
})

hl.window_rule({
    name = "float-impala",
    match = {
        class = "^waybar-impala$",
    },
    float  = true,
    center = true,
    size   = "1000 700",
})

hl.window_rule({
    name = "float-bluetui",
    match = {
        class = "^waybar-bluetui$",
    },
    float  = true,
    center = true,
    size   = "1000 700",
})

hl.window_rule({
    name = "float-pavucontrol",
    match = {
        class = "^(pavucontrol|org\\.pulseaudio\\.pavucontrol)$",
    },
    float  = true,
    center = true,
    size   = "1000 700",
})

-- optional: turn the maximize rule off again
-- suppressMaximizeRule:set_enabled(false)

-- optional: no gaps or borders when a workspace has only one window
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- optional: example layer rule, for bars, overlays and similar
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)
-- screenshot selection layer: disable animations
hl.layer_rule({
    name = "selection-layer-no-anim",
    match = {
        namespace = "selection",
    },
    no_anim = true,
})