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
scripts="$HOME/.config/sway/scripts"
self="$scripts/panel.sh"

close_panel() { swaync-client -cp >/dev/null 2>&1; }
notify() { command -v notify-send >/dev/null && notify-send -a "Control center" "$1" "$2"; }

# Ask with a swaynag bar before doing something drastic
confirm() {
    swaynag -t warning -m "$1" -B "Yes, $2" "$self do-$2" -s "Cancel" &
}

# loginctl first (elogind), then sudo -n (fails instead of hanging)
power() {
    loginctl "$1" 2>/dev/null && return
    sudo -n "/sbin/$2" 2>/dev/null && return
    notify "Could not $1" "Install elogind, or allow /sbin/$2 in sudoers without a password."
}

case "$1" in
    wifi)         close_panel; setsid -f nm-connection-editor >/dev/null 2>&1 ;;
    bluetooth)    close_panel; swaymsg exec blueman-manager ;;
    sound)        close_panel; swaymsg exec pavucontrol ;;
    display)      close_panel; swaymsg exec wdisplays ;;
    screenshot)   close_panel; sleep 0.3; "$scripts/screenshot.sh" area ;;
    lock)         close_panel; "$scripts/lock.sh" ;;
    suspend)      close_panel; power suspend zzz ;;

    logout)       close_panel; confirm "Log out of Sway?" logout ;;
    reboot)       close_panel; confirm "Reboot the laptop?" reboot ;;
    poweroff)     close_panel; confirm "Power off the laptop?" poweroff ;;
    do-logout)    swaymsg exit ;;
    do-reboot)    power reboot reboot ;;
    do-poweroff)  power poweroff poweroff ;;

    media-prev)   playerctl previous ;;
    media-toggle) playerctl play-pause ;;
    media-next)   playerctl next ;;

    *) echo "usage: panel.sh <action>" >&2; exit 1 ;;
esac
