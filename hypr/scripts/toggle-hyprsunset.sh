
#!/usr/bin/env bash

STATE="${XDG_RUNTIME_DIR:-/tmp}/hyprsunset-toggle-${UID}"
TEMP=4500

if [[ -f "$STATE" ]]; then
    # Turn night mode OFF
    if hyprctl hyprsunset identity >/dev/null 2>&1; then
        rm -f "$STATE"
        notify-send -a "Hyprsunset" -u low \
            "Night mode OFF" "Blue-light filter disabled"
    else
        notify-send -a "Hyprsunset" -u normal \
            "Hyprsunset error" "Could not disable the filter"
        exit 1
    fi
else
    # Turn night mode ON
    if hyprctl hyprsunset temperature "$TEMP" >/dev/null 2>&1; then
        touch "$STATE"
        notify-send -a "Hyprsunset" -u low \
            "Night mode ON" "Color temperature: ${TEMP} K"
    else
        notify-send -a "Hyprsunset" -u normal \
            "Hyprsunset error" "Could not enable the filter"
        exit 1
    fi
fi
