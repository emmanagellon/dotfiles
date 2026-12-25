
#!/usr/bin/env bash

set -u

CAPS="/sys/class/leds/input4::capslock/brightness"
NUM="/sys/class/leds/input4::numlock/brightness"

get_state() {
    cat "$1"
}

notify_lock() {
    local key="$1"
    local label="$2"
    local state="$3"

    if [[ "$state" == "1" ]]; then
        notify-send \
            -a "Lock Keys" \
            -u low \
            -h "string:x-canonical-private-synchronous:lock-$key" \
            "$label" "ON"
    else
        notify-send \
            -a "Lock Keys" \
            -u low \
            -h "string:x-canonical-private-synchronous:lock-$key" \
            "$label" "OFF"
    fi
}

caps_prev=$(get_state "$CAPS")
num_prev=$(get_state "$NUM")

while true; do
    sleep 0.15

    caps_now=$(get_state "$CAPS")
    num_now=$(get_state "$NUM")

    if [[ "$caps_now" != "$caps_prev" ]]; then
        notify_lock capslock "Caps Lock" "$caps_now"
        caps_prev="$caps_now"
    fi

    if [[ "$num_now" != "$num_prev" ]]; then
        notify_lock numlock "Num Lock" "$num_now"
        num_prev="$num_now"
    fi
done
