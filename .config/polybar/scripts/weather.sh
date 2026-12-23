#!/bin/bash

# %c = weather icon, %t = temp, %m = moon phase
weather_data=$(curl -s "wttr.in?format=%c+%t+%m")

if [ -n "$weather_data" ]; then
  # Extracting the three parts
  w_icon=$(echo "$weather_data" | awk '{print $1}')
  temp=$(echo "$weather_data" | awk '{print $2}')
  m_icon=$(echo "$weather_data" | awk '{print $3}')

  # Reactive Temp Logic
  temp_num=$(echo "$temp" | grep -oP '[-+]?\d+')
  if [ "$temp_num" -le 10 ]; then
    t_color="#2C78BF" # Srcery Blue
  elif [ "$temp_num" -ge 28 ]; then
    t_color="#EF2F27" # Srcery Red
  else
    t_color="#FCE8C3" # Srcery Bright White
  fi

  # Output with Srcery colors
  # Weather (Yellow) | Temp (Reactive) | Moon (Cyan)
  echo "%{F#FBB829}$w_icon%{F-} %{F$t_color}$temp%{F-}  %{F#0AAEB3}$m_icon%{F-}"
else
  echo "%{F#EF2F27}Weather Unavailable%{F-}"
fi
