#!/usr/bin/env bash
# set -euxo pipefail

osd_notify() {
  notify-send -t "$1" -h string:x-dunst-stack-tag:osd "$2"
}

osd_get_layout() {
  local l=""
  [[ -n $NIRI_SOCKET ]] && l=$(niri msg -j keyboard-layouts | jq -r '.names[.current_idx]')
  [[ -n $MANGO_INSTANCE_SIGNATURE ]] && l=$(mmsg get keyboardlayout | jq -r '.layout')

  case $l in
    English*)   l=en ;;
    Russian*)   l=ru ;;
    Ukrainian*) l=uk ;;
  esac

  printf '%s' "$l"
}

case $1 in
  volume-up)      wpctl set-volume @DEFAULT_AUDIO_SINK@   2%+ -l 1.0 ;;
  volume-down)    wpctl set-volume @DEFAULT_AUDIO_SINK@   2%- ;;
  volume-mute)    wpctl set-mute   @DEFAULT_AUDIO_SINK@   toggle ;;
  volume-mic)     wpctl set-mute   @DEFAULT_AUDIO_SOURCE@ toggle ;;
  toggle-layout)  osd_notify 500 "$(osd_get_layout)"; exit ;;
  *) ;;
esac

vol=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d%%%s", $2 * 100 + 0.5, ($3 ? " muted" : "")}')
mic=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && echo " mic off")

osd_notify 1500 "$(date '+%H:%M | %F %a') | $(osd_get_layout) | $vol$mic"
