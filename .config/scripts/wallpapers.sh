#!/usr/bin/env bash
# set -euxo pipefail

# selected="$(
#   find $HOME/Pictures/wallpapers/ -type f 2>/dev/null | \
#   fzf --info-command 'echo -e "Wallpapers ($FZF_POS/$FZF_TOTAL_COUNT)"' --cycle --preview-window=right:50% --preview \
#   'kitty icat --stdin=no --transfer-mode=memory --clear --align center --scale-up --place=${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@$((COLUMNS - FZF_PREVIEW_COLUMNS))x0 {}'
# )"

selected=$( pgrep -x fuzzel >/dev/null 2>&1 || find $HOME/Pictures/wallpapers/ -type f ! -name wallpaper.current -printf '%P\n' 2>/dev/null | \
  fuzzel -d --config ~/.config/fuzzel/menu.ini )

[[ -z "$selected" ]] && exit 1
ln -sf "$selected" $HOME/Pictures/wallpapers/wallpaper.current
awww img $HOME/Pictures/wallpapers/wallpaper.current --transition-type center --transition-fps 60
