
#!/usr/bin/env bash

profile=$(powerprofilesctl get 2>/dev/null || echo unknown)

case "$profile" in
    power-saver) mode="Power Saver" ;;
    balanced)    mode="Balanced" ;;
    performance) mode="Performance" ;;
    *)           mode="Unknown" ;;
esac

battery="/sys/class/power_supply/BAT1"
capacity=$(cat "$battery/capacity" 2>/dev/null || echo "?")
status=$(cat "$battery/status" 2>/dev/null || echo "Unknown")

printf '{"text":"<span color='\''#686868'\''>bat</span> %s%%","tooltip":"Power Mode: %s\\nBattery: %s%% (%s)"}\n' \
    "$capacity" "$mode" "$capacity" "$status"
