#!/usr/bin/env bash
APP_NAME=$(osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true' 2>/dev/null)
sketchybar --set "$NAME" label="$APP_NAME"
