#!/bin/bash
# ============================================================
# Wi-Fi picker: lists nearby networks in wofi (same look and
# keys as the launcher) and connects with NetworkManager.
# Opened by the Wi-Fi button in the control center and Win+w.
#   C-j / C-k move, Enter or C-l connect, Esc close.
# Saved networks connect directly; new secured ones ask for
# the password once (NetworkManager remembers it).
# ============================================================

menu() { wofi --dmenu --insensitive --width 460 --height 380 --prompt "$1" "${@:2}"; }
notify() { command -v notify-send >/dev/null && notify-send -a "Wi-Fi" "$1" "$2"; }

ON="󰖩  Turn Wi-Fi on"
OFF="󰖪  Turn Wi-Fi off"
ADVANCED="󰒓  Advanced settings"
RESCAN="󰑐  Scan again"

if [ "$(nmcli -t radio wifi)" != "enabled" ]; then
    choice=$(printf '%s\n%s\n' "$ON" "$ADVANCED" | menu "Wi-Fi is off")
    case "$choice" in
        "$ON")       nmcli radio wifi on && notify "Wi-Fi on" "Scanning for networks…" ;;
        "$ADVANCED") setsid -f nm-connection-editor >/dev/null 2>&1 ;;
    esac
    exit 0
fi

# Nearby networks, strongest first, one line per name.
# -t prints "IN-USE:SIGNAL:SECURITY:SSID"; colons inside a name come as "\:".
declare -A ssid_of sec_of seen
lines=()
while IFS=: read -r inuse signal security ssid; do
    ssid=${ssid//\\:/:}
    [ -z "$ssid" ] && continue
    [ -n "${seen[$ssid]}" ] && continue
    seen[$ssid]=1

    lock=""; [ -n "$security" ] && [ "$security" != "--" ] && lock="󰌾"
    mark="   "; [ "$inuse" = "*" ] && mark="󰄬  "
    line=$(printf '%s%-28s %3s%%  %s' "$mark" "$ssid" "$signal" "$lock")
    lines+=("$line")
    ssid_of[$line]=$ssid
    sec_of[$ssid]=$security
done < <(nmcli -t -f IN-USE,SIGNAL,SECURITY,SSID device wifi list --rescan auto | sort -t: -k2,2nr)

choice=$( { printf '%s\n' "${lines[@]}"; printf '%s\n%s\n%s\n' "$RESCAN" "$OFF" "$ADVANCED"; } | menu "Wi-Fi")
[ -z "$choice" ] && exit 0

case "$choice" in
    "$RESCAN")   nmcli device wifi rescan 2>/dev/null; sleep 2; exec "$0" ;;
    "$OFF")      nmcli radio wifi off && notify "Wi-Fi off" ""; exit 0 ;;
    "$ADVANCED") setsid -f nm-connection-editor >/dev/null 2>&1; exit 0 ;;
esac

ssid=${ssid_of[$choice]}
[ -z "$ssid" ] && exit 0

# Already saved → just bring it up
if nmcli -t -f NAME connection show | grep -Fxq -- "$ssid"; then
    if out=$(nmcli connection up id "$ssid" 2>&1); then
        notify "Connected" "$ssid"
    else
        notify "Could not connect to $ssid" "$out"
    fi
    exit 0
fi

# New network: ask for the password if it is secured
security=${sec_of[$ssid]}
if [ -n "$security" ] && [ "$security" != "--" ]; then
    password=$(menu "Password for $ssid" --password --lines 1 < /dev/null)
    [ -z "$password" ] && exit 0
    out=$(nmcli device wifi connect "$ssid" password "$password" 2>&1)
else
    out=$(nmcli device wifi connect "$ssid" 2>&1)
fi

if [ $? -eq 0 ]; then
    notify "Connected" "$ssid"
else
    # Don't keep a half-made profile with a wrong password
    nmcli connection delete id "$ssid" >/dev/null 2>&1
    notify "Could not connect to $ssid" "$out"
fi
