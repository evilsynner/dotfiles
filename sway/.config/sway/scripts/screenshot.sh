#!/bin/bash
# ============================================================
# Screenshot: saves a PNG, copies it to the clipboard and shows
# a notification with a preview.
#   screenshot.sh        whole screen
#   screenshot.sh area   drag to select an area (Esc cancels)
# Files go to ~/Pictures/Screenshots.
# ============================================================
dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/scrn-$(date +%Y-%m-%d-%H-%M-%S).png"

if [ "$1" = "area" ]; then
    geometry=$(slurp) || exit 0          # Esc pressed: do nothing
    grim -g "$geometry" "$file" || exit 1
else
    grim "$file" || exit 1
fi

wl-copy --type image/png < "$file"
command -v notify-send >/dev/null &&
    notify-send -a "Screenshot" -i "$file" "Screenshot copied" "Saved to ${file/#$HOME/\~}" || true
