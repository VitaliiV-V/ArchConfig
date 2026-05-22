#!/bin/bash

choice=$(echo -e "Power Off\nReboot\nSuspend" | rofi -dmenu -theme ~/.config/rofi/themes/penis.rasi -p "Power")

case "$choice" in
  "Power Off") systemctl poweroff ;;
  "Reboot") systemctl reboot ;;
  "Suspend") systemctl suspend ;;
esac
