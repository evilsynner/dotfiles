#!/bin/bash
# Status bar text, refreshed every 2 seconds by config.d/80-bar.conf.
# After editing: Win+Shift+c (if nothing changes: killall swaybar first).

# Load average over 1 minute (robust, unlike parsing `uptime`)
cpu=$(cut -d ' ' -f 1 /proc/loadavg)
mem=$(free -m | awk 'NR==2 { printf "%.0f", $3 * 100 / $2 }')
disk=$(df -h / | awk 'NR==2 { print $5 }')
date=$(date "+%a %F %H:%M")

parts=("CPU $cpu" "Mem $mem%" "SSD $disk")

# Every battery the laptop has (BAT0, BAT1…), so it works with one or two
for bat in /sys/class/power_supply/BAT*; do
    [ -r "$bat/capacity" ] || continue
    parts+=("$(basename "$bat") $(cat "$bat/capacity")%")
done

if command -v brightnessctl >/dev/null; then
    parts+=("LCD $(( $(brightnessctl g) * 100 / $(brightnessctl m) ))%")
fi
if command -v pamixer >/dev/null; then
    parts+=("Vol $(pamixer --get-volume)%")
fi

# Join with " / "
out=""
for p in "${parts[@]}"; do out+="${out:+ / }$p"; done
echo "$out    $date "
