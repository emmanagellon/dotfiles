-- section: miscellaneous
hl.config({
    misc = {
        -- disables the default anime wallpapers and the hyprland logo
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },
})

-- scaling fix for xwayland apps
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- optional: permissions, need a hyprland restart to apply
-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")