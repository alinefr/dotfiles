#!/usr/bin/env bash
# SketchyBar passes $SELECTED and $NAME.
if [ "$SELECTED" = "true" ]; then
  sketchybar --set "$NAME" background.drawing=on
else
  sketchybar --set "$NAME" background.drawing=off
fi
