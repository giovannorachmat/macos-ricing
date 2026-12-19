#!/usr/bin/env bash

source "$CONFIG_DIR/colors.sh"

FOCUSED="$(aerospace list-workspaces --focused)"

[ -z "$FOCUSED" ] && exit 0

if [ "$1" = "$FOCUSED" ]; then
  icon_color=$BLACK
  background_color=$BLUE
else
  icon_color=0xffaaaaaa
  background_color=0xff222222
fi

sketchybar --set "$NAME" \
  icon.color="$icon_color" \
  background.color="$background_color" \
  background.border_color=$BLUE
