-- hyprland config
-- docs: https://wiki.hypr.land/Configuring/Start/

-- section: load order
-- files load from top to bottom, the animations file must come after appearance
require("config.quick_edit")
require("config.startup")
require("config.env")
require("config.input")
require("config.appearance")
require("config.animations")
require("config.window_rules")
require("config.keybinds")
require("config.misc")