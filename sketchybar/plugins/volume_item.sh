#!/usr/bin/env bash
DIR="$(cd "$(dirname "$0")" && pwd)"

case "$SENDER" in
  "mouse.clicked")
    if [ "$BUTTON" = "right" ]; then
      "$DIR/volctl.sh" toggle
    else
      # Try alt first; if your mac maps to 'opt' or something else, we’ll see it in the log.
      if [ "$MODIFIER" = "alt" ]; then
        "$DIR/volctl.sh" down 5
      else
        "$DIR/volctl.sh" up 5
      fi
    fi
    ;;

  "mouse.scrolled")
    # Positive delta = up; negative = down
    if awk "BEGIN{exit !($SCROLL_DELTA > 0)}"; then
      "$DIR/volctl.sh" up 2
    else
      "$DIR/volctl.sh" down 2
    fi
    ;;

  "volume_change"|"routine"|"forced"*)
    "$DIR/volume.sh"
    ;;
  *)
    "$DIR/volume.sh"
    ;;
esac
