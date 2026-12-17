#!/bin/sh

warned=0

while true; do
    battery=$(LC_ALL=C upower -i /org/freedesktop/UPower/devices/DisplayDevice)
    state=$(printf '%s\n' "$battery" | awk '$1 == "state:" {print $2}')
    percent=$(printf '%s\n' "$battery" | awk '$1 == "percentage:" {print $2}')

    if [ "$state" != discharging ]; then
        warned=0
    elif [ "$warned" -eq 0 ] &&
        printf '%s\n' "$percent" |
        awk '/^[0-9]+(\.[0-9]+)?%$/ && ($0 + 0) <= 15 { low = 1 } END { exit !low }'
    then
        notify-send -u critical "Battery at $percent" "Plug in your charger." &&
            warned=1
    fi

    sleep 5
done
