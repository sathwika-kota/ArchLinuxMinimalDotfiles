#!/usr/bin/env bash

temp=$(sensors | awk '/Package id 0/ {gsub(/\+|°C/, "", $4); print $4}')

if [ -z "$temp" ]; then
  echo '{"text":"  N/A","tooltip":"CPU temperature unavailable","class":"unknown"}'
  exit 0
fi

if [ "$temp" -lt 55 ]; then
  class="cool"
elif [ "$temp" -lt 75 ]; then
  class="warm"
else
  class="hot"
fi

echo "{\"text\":\"  ${temp}°C\",\"tooltip\":\"CPU Package temperature\",\"class\":\"$class\"}"
