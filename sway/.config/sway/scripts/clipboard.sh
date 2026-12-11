#!/bin/bash
# ============================================================
# Clipboard history (Win+Shift+v): lists everything copied
# (newest first) in wofi; the chosen entry is copied again,
# ready to paste with Ctrl+v. Images show as "[[ binary data ]]".
# History is recorded by `wl-paste --watch cliphist store`
# (started in config.d/90-autostart.conf).
# ============================================================
CLEAR="󰆴  Clear history"

choice=$( { cliphist list; echo "$CLEAR"; } |
    wofi --dmenu --insensitive --width 700 --height 460 --prompt "Clipboard")
[ -z "$choice" ] && exit 0

if [ "$choice" = "$CLEAR" ]; then
    cliphist wipe
    command -v notify-send >/dev/null && notify-send -a "Clipboard" "History cleared"
    exit 0
fi

printf '%s' "$choice" | cliphist decode | wl-copy
