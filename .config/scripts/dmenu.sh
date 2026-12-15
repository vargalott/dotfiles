#!/usr/bin/env bash

[ $# -eq 1 ] || usage
pgrep -x fuzzel >/dev/null 2>&1 && exit 0

case $1 in
  app) exec fuzzel --config ~/.config/fuzzel/menu.ini ;;
  power)
    selected=$(printf 'Shutdown\nReboot\nLock\nLogout\n' |
      fuzzel -d --config ~/.config/fuzzel/powermenu.ini)
    case $selected in
      Shutdown) systemctl poweroff ;;
      Reboot)   systemctl reboot ;;
      Lock)     hyprlock ;;
      Logout)   niri msg action quit -s || mmsg dispatch quit ;;
    esac
    ;;
  *) echo "usage: $0 {app|power}" >&2 && exit 2 ;;
esac
