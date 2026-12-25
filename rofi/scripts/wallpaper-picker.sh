#!/usr/bin/env bash

WALLPAPER_DIR="${WALLPAPER_DIR:-$HOME/Pictures/Wallpapers}"
APP="Wallpaper Picker"
VISIBLE=3

notify() { notify-send -a "$APP" "$@"; }

# Dependencies
for cmd in rofi awww find; do
    command -v "$cmd" >/dev/null || { notify "Missing dependency" "$cmd is not installed."; exit 1; }
done

# Directory and wallpapers
if [[ ! -d "$WALLPAPER_DIR" ]]; then
    notify "Wallpaper directory not found" "$WALLPAPER_DIR"
    exit 1
fi

mapfile -d '' -t FILES < <(
    find "$WALLPAPER_DIR" -maxdepth 1 -type f \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \
        -o -iname '*.webp' -o -iname '*.avif' -o -iname '*.gif' \) \
        -print0 | sort -z
)

if (( ${#FILES[@]} == 0 )); then
    notify "No wallpapers found" "$WALLPAPER_DIR"
    exit 1
fi

# Make sure the awww daemon is running
if ! awww query &>/dev/null; then
    setsid -f awww-daemon &>/dev/null
    for _ in {1..20}; do
        awww query &>/dev/null && break
        sleep 0.1
    done
fi

# Show at most $VISIBLE rows, fewer if there are fewer wallpapers
LINES_TO_SHOW=$(( ${#FILES[@]} < VISIBLE ? ${#FILES[@]} : VISIBLE ))

# Menu: filenames only
INDEX=$(
    for f in "${FILES[@]}"; do
        name="${f##*/}"
        printf '%s\n' "${name//$'\n'/ }"
    done | rofi -dmenu \
        -i \
        -no-custom \
        -format i \
        -p "wallpaper" \
        -theme-str "
            inputbar {
                enabled: false;
            }
            window {
                width: 420px;
                location: center;
                anchor: center;
            }
            mainbox {
                children: [ listview ];
            }
            listview {
                lines: $LINES_TO_SHOW;
                fixed-height: true;
                scrollbar: false;
            }
        "
)

[[ -n "$INDEX" && "$INDEX" -ge 0 ]] || exit 0

WALLPAPER="${FILES[INDEX]}"

if awww img "$WALLPAPER" \
    --transition-type fade \
    --transition-duration 1; then
    notify -i "$WALLPAPER" "Wallpaper changed" "${WALLPAPER##*/}"
else
    notify "Failed to change wallpaper" "${WALLPAPER##*/}"
    exit 1
fi