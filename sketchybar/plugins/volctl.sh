#!/usr/bin/env bash
# Safe volume controller for all languages (no localized AppleScript keywords)

STEP=${2:-5}
CURRENT=$(osascript -e "output volume of (get volume settings)" 2>/dev/null)
MUTED=$(osascript -e "output muted of (get volume settings)" 2>/dev/null)

case "$1" in
  up)
    NEW=$((CURRENT + STEP))
    [ "$NEW" -gt 100 ] && NEW=100
    osascript -e "set volume output volume $NEW"
    ;;
  down)
    NEW=$((CURRENT - STEP))
    [ "$NEW" -lt 0 ] && NEW=0
    osascript -e "set volume output volume $NEW"
    ;;
  mute|toggle)
    if [ "$MUTED" = "true" ]; then
      osascript -e "set volume output muted false"
    else
      osascript -e "set volume output muted true"
    fi
    ;;
esac

sketchybar --trigger volume_change || true
