#!/usr/bin/env bash

APP=$(osascript -e 'tell app "System Events" to get name of first process whose frontmost is true')
TITLE=$(osascript -e 'tell app "System Events"
  set p to first process whose frontmost is true
  try
    tell p to get title of front window
  on error
    return ""
  end try
end tell')

# Workaround for Firefox window titles
if [[ "$APP" == "Firefox" && "$TITLE" == *" - "* ]]; then
  # Keep the app name instead of the stale tab title
  TITLE="Firefox"
fi

sketchybar --set "$NAME" label="$TITLE"
