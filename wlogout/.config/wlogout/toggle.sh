#!/usr/bin/env bash

if pgrep -u "$UID" -x wlogout >/dev/null; then
    pkill -u "$UID" -x wlogout
else
    exec wlogout -b 5 -c 8 -B 260 -T 260 \
        --css "$HOME/.config/wlogout/style.css"
fi
