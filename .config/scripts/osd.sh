#!/usr/bin/env bash
# set -euxo pipefail

case $1 in
  volume-up)   wpctl set-volume @DEFAULT_AUDIO_SINK@   2%+ -l 1.0 ;;
  volume-down) wpctl set-volume @DEFAULT_AUDIO_SINK@   2%- ;;
  volume-mute) wpctl set-mute   @DEFAULT_AUDIO_SINK@   toggle ;;
  volume-mic)  wpctl set-mute   @DEFAULT_AUDIO_SOURCE@ toggle ;;
esac

vol=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d%%%s", $2 * 100 + 0.5, ($3 ? " muted" : "")}')
mic=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && echo " mic off")
bat=""
for b in /sys/class/power_supply/BAT*; do
  [[ -e "$b" ]] && bat=" bat $(cat "$b/capacity")%$( [[ "$(cat "$b/status")" = Charging ]] && echo +)"
done

[[ -n "$NIRI_SOCKET" ]] && layout=$(niri msg -j keyboard-layouts | jq -r '.names[.current_idx]')
[[ -n "$MANGO_INSTANCE_SIGNATURE" ]] && layout=$(mmsg get keyboardlayout | jq -r '.layout')
case $layout in
  English*)   layout=en ;;
  Russian*)   layout=ru ;;
  Ukrainian*) layout=uk ;;
esac

notify-send -t 2500 -h string:x-dunst-stack-tag:osd "$(date '+%H:%M | %F %a') | $layout | $vol$mic$bat"
