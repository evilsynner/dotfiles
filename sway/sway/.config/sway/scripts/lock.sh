#!/bin/bash

# Lock now; while locked, turn the screen off after 5 seconds idle
swayidle -w timeout 5 'swaymsg "output * power off"' resume 'swaymsg "output * power on"' &
swaylock
pkill --newest swayidle
