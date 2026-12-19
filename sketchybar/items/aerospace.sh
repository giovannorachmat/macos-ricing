#!/usr/bin/env bash

FOCUSED="$(aerospace list-workspaces --focused)"

[ -z "$FOCUSED" ] && FOCUSED="-"

sketchybar --add event aerospace_workspace_change

for sid in $(aerospace list-workspaces --all); do
  if [ "$sid" = "$FOCUSED" ]; then
    icon_color=$BLACK
    background_color=$BLUE
  else
    icon_color=0xffaaaaaa
    background_color=0xff222222
  fi

  space=(
    icon="$sid"
    icon.color="$icon_color"
    icon.padding_left=12
    background.color="$background_color"
    background.border_color=$BLUE
    background.border_width=1
    background.corner_radius=5
    background.height=20
    background.drawing=on
    click_script="aerospace workspace $sid"
    script="$PLUGIN_DIR/aerospace.sh $sid"
  )

  sketchybar --add item space.$sid left \
    --subscribe space.$sid aerospace_workspace_change \
    --set space.$sid "${space[@]}"
done
