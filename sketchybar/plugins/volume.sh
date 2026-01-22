#!/usr/bin/env bash
VOL=$(osascript -e 'output volume of (get volume settings)' 2>/dev/null)
MUTE=$(osascript -e 'output muted of (get volume settings)' 2>/dev/null)

# Nerd Font speaker icons
ICON=""   # fa-volume-up
[ "$MUTE" = "true" ] && ICON=""  # fa-volume-mute

sketchybar --set "$NAME" icon="$ICON" label="${VOL}%"
