#!/usr/bin/env bash

THEME='
    inputbar {
        enabled: false;
    }
    window {
        width: 300px;
        location: center;
        anchor: center;
    }
    listview {
        lines: 2;
    }
'

menu() {
    printf '%s\n' "$@" |
        rofi -dmenu \
            -i \
            -no-custom \
            -p "$PROMPT" \
            -theme-str "$THEME"
}

PROMPT="power"
ACTION=$(menu 'shutdown' 'reboot')

[[ -z "$ACTION" ]] && exit 0

PROMPT="$ACTION?"
CONFIRM=$(menu 'no' 'yes')

[[ "$CONFIRM" != "yes" ]] && exit 0

case "$ACTION" in
    shutdown)
        systemctl poweroff
        ;;
    reboot)
        systemctl reboot
        ;;
esac