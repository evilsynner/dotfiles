#!/bin/bash
# Turn the screen off / on (Hyprland).
#   screen.sh off    screen.sh on
# Used by the idle timer (swayidle) and lock.sh.
case "$1" in
    on)  action=enable ;;
    off) action=disable ;;
    *)   echo "usage: screen.sh on|off" >&2; exit 1 ;;
esac
hyprctl dispatch "hl.dsp.dpms({ action = \"$action\" })" >/dev/null
