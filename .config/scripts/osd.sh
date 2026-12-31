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

  echo "$l"
}

osd_get_volume() {
  echo "$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d%%%s", $2 * 100 + 0.5, ($3 ? " muted" : "")}')"
}

osd_get_mic() {
  echo "$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && echo " mic off")"
}

osd_get_brightness() {
  brightnessctl -m -c backlight | awk -F, 'NR==1 {gsub(/%/, "", $4); print $4"%"}'
}

case $1 in
  volume-up)
    wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%+ -l 1.0
    osd_notify 500 "$(osd_get_volume)"
    exit ;;
  volume-down)
    wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-
    osd_notify 500 "$(osd_get_volume)"
    exit ;;
  volume-mute)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    osd_notify 500 "$(osd_get_volume)"
    exit ;;
  volume-mic)
    wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
    osd_notify 500 "$(osd_get_mic)"
    exit ;;
  brightness-up)
    brightnessctl --class=backlight set +10%
    osd_notify 500 "$(osd_get_brightness)"
    exit ;;
  brightness-down)
    brightnessctl --class=backlight set 10%-
    osd_notify 500 "$(osd_get_brightness)"
    exit ;;
  toggle-layout)
    [[ -n $NIRI_SOCKET ]] && niri msg action switch-layout next
    [[ -n $MANGO_INSTANCE_SIGNATURE ]] && mmsg dispatch switch_keyboard_layout
    osd_notify 500 "$(osd_get_layout)"
    exit ;;
  *)
    osd_notify 1500 "$(date '+%H:%M | %F %a') | $(osd_get_layout) | $(osd_get_volume)$(osd_get_mic)" ;;
esac
