-- section: startup
hl.on("hyprland.start", function ()
    hl.exec_cmd("waybar")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("hyprsunset")
    hl.exec_cmd('rm -f "${XDG_RUNTIME_DIR:-/tmp}/hyprsunset-toggle-$UID"')

    -- make gtk apps prefer dark mode
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'")

    -- caps lock and num lock notifications
    hl.exec_cmd("~/.config/hypr/scripts/lock-notify.sh")

    -- optional: other programs to start
    -- the terminal line needs the terminal variable from quick_edit first
    -- hl.exec_cmd("dunst")
    -- hl.exec_cmd(terminal)
    -- hl.exec_cmd("nm-applet")
    -- hl.exec_cmd("waybar & hyprpaper & firefox")
end)