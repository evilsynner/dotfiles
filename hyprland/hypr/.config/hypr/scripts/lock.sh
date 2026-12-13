#!/bin/bash
# Lock now; while locked, turn the screen off after 5 seconds idle.
scripts="$HOME/.config/hypr/scripts"

swayidle -w timeout 5 "$scripts/screen.sh off" resume "$scripts/screen.sh on" &
idle=$!
swaylock
kill "$idle" 2>/dev/null
"$scripts/screen.sh" on
