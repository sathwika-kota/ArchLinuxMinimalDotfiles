#!/usr/bin/env bash

status=$(playerctl status 2>/dev/null)

if [ "$status" = "Playing" ]; then
  title=$(playerctl metadata title)
  echo "{\"text\":\"󰎆  $title\",\"tooltip\":\"Playing\",\"class\":\"playing\"}"
elif [ "$status" = "Paused" ]; then
  title=$(playerctl metadata title)
  echo "{\"text\":\"󰏤  $title\",\"tooltip\":\"Paused\",\"class\":\"paused\"}"
else
  echo '{"text":"󰝛  No media","class":"idle"}'
fi
