#!/usr/bin/env bash

set -euo pipefail

SCREENSHOT_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$SCREENSHOT_DIR"

FILENAME="$SCREENSHOT_DIR/screenshot-$(date +'%Y%m%d-%H%M%S').png"

# Capture selected region and send directly to Satty
hyprshot -m region -z --raw | satty \
    --filename - \
    --output-filename "$FILENAME" \
    --copy-command 'wl-copy'
