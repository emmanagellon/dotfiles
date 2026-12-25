#!/usr/bin/env bash

set -euo pipefail

current=$(powerprofilesctl get 2>/dev/null) || exit 1

case "$current" in
    power-saver)
        next="balanced"
        mode="Balanced"
        ;;
    balanced)
        next="performance"
        mode="Performance"
        ;;
    performance)
        next="power-saver"
        mode="Power Saver"
        ;;
    *)
        next="balanced"
        mode="Balanced"
        ;;
esac

if powerprofilesctl set "$next" 2>/dev/null; then
    notify-send \
        --app-name="Power Manager" \
        --urgency=normal \
        --expire-time=2500 \
        --hint=string:x-canonical-private-synchronous:power-mode \
        "Power Profile Changed" \
        "Switched to $mode"
else
    notify-send \
        --app-name="Power Manager" \
        --urgency=critical \
        "Power Profile Error" \
        "Failed to switch to $mode"
    exit 1
fi