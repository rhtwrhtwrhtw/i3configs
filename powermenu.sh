#!/bin/bash

choice=$(printf "Power Off\nReboot\nLock\nLogout" | rofi -dmenu -i -p "Power Menu: ")

case "$choice" in
  "Power Off") systemctl poweroff ;;
  "Reboot") systemctl reboot ;;
  "Lock") slock ;;
  "Logout") i3-msg exit ;;
esac

