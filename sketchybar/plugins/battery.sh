#!/usr/bin/env bash
RAW=$(pmset -g batt | grep -Eo "[0-9]+%" | tr -d '%')
PCT=${RAW:-0}
ICON=""
if   [ $PCT -ge 90 ]; then ICON=""
elif [ $PCT -ge 70 ]; then ICON=""
elif [ $PCT -ge 50 ]; then ICON=""
elif [ $PCT -ge 30 ]; then ICON=""
else ICON=""; fi
sketchybar --set "$NAME" icon="$ICON" label="${PCT}%"
