#!/bin/sh

unit=i3-keep-awake.service

if systemctl --user is-active --quiet "$unit"; then
    systemctl --user stop "$unit" &&
        xset s default +dpms &&
        notify-send "Presentation mode" "OFF"
else
    systemd-run --user --collect --unit="$unit" \
        systemd-inhibit --what=idle:sleep --mode=block \
        --why="i3 presentation mode" sleep infinity &&
        xset s off -dpms &&
        notify-send "Presentation mode" "ON"
fi
