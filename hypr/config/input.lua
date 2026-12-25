-- section: input
hl.config({
    input = {
        -- keyboard layout edit:
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        -- pointer speed edit: from -1.0 to 1.0, 0 means no change
        sensitivity = 0,

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- three finger swipe switches workspace
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace"
})

-- optional: example settings for one device, the name must match a real device
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})