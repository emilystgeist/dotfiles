#!/bin/bash

# Only check these players in priority order
players="firefox spotifyd mpv mpd"
max_length=80

for player in $players; do
  status=$(playerctl --player=$player status 2>/dev/null)
  if [ "$status" = "Playing" ] || [ "$status" = "Paused" ]; then
    artist=$(playerctl --player=$player metadata artist 2>/dev/null)
    title=$(playerctl --player=$player metadata title 2>/dev/null)

    output="$artist - $title"
    icon=""
    [ "$status" = "Paused" ] && icon=""

    # Truncate if too long
    if [ ${#output} -gt $max_length ]; then
      output="${output:0:$((max_length - 1))}…"
    fi

    if [[ "$player" == "firefox" ]]; then
      icon1="🝪"
    fi

    if [[ "$player" == "spotifyd" ]]; then
      icon1="🜲"
    fi

    if [[ "$player" == "mpv" ]]; then
      icon1="🜊"
    fi

    if [[ "$player" == "mpd" ]]; then
      icon1="🜘"
    fi

    echo "$icon  | $icon1 $output $icon1"
    exit 0
  fi
done

# Default icon if nothing is playing or no supported player
echo "🜃"
