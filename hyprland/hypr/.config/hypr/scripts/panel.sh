#!/bin/bash
# ============================================================
# Actions for the control center's buttons (SwayNC).
# Each button runs "panel.sh <action>" so no quoting can break.
#   wifi bluetooth sound display screenshot lock
#   suspend logout reboot poweroff        (the last 3 ask first)
#   media-prev media-toggle media-next
# Power actions use elogind (loginctl) when present, otherwise
# sudo without a password (needs a sudoers rule).
# ============================================================
scripts="$HOME/.config/hypr/scripts"
self="$scripts/panel.sh"

close_panel() { swaync-client -cp >/dev/null 2>&1; }
# Start an app detached
launch() { setsid -f "$@" >/dev/null 2>&1; }
notify() { command -v notify-send >/dev/null && notify-send -a "Control center" "$1" "$2"; }

# Ask in a small wofi menu before doing something drastic
confirm() {
    answer=$(printf 'Yes, %s\nCancel\n' "$2" |
        wofi --dmenu --insensitive --width 360 --height 160 --prompt "$1")
    [ "$answer" = "Yes, $2" ] && "$self" "do-$2"
}

# loginctl first (elogind), then sudo -n (fails instead of hanging)
power() {
    loginctl "$1" 2>/dev/null && return
    sudo -n "/sbin/$2" 2>/dev/null && return
    notify "Could not $1" "Install elogind, or allow /sbin/$2 in sudoers without a password."
}

case "$1" in
    wifi)         close_panel; "$scripts/wifi-menu.sh" ;;
    bluetooth)    close_panel; launch blueman-manager ;;
    sound)        close_panel; launch pavucontrol ;;
    display)      close_panel; launch wdisplays ;;
    screenshot)   close_panel; sleep 0.3; "$scripts/screenshot.sh" area ;;
    lock)         close_panel; "$scripts/lock.sh" ;;
    suspend)      close_panel; power suspend zzz ;;

    logout)       close_panel; confirm "Log out of Sway?" logout ;;
    reboot)       close_panel; confirm "Reboot the laptop?" reboot ;;
    poweroff)     close_panel; confirm "Power off the laptop?" poweroff ;;
    do-logout)    command -v hyprshutdown >/dev/null && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()' ;;
    do-reboot)    power reboot reboot ;;
    do-poweroff)  power poweroff poweroff ;;

    media-prev)   playerctl previous ;;
    media-toggle) playerctl play-pause ;;
    media-next)   playerctl next ;;

    *) echo "usage: panel.sh <action>" >&2; exit 1 ;;
esac
