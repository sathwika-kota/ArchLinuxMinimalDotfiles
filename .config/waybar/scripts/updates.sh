#!/usr/bin/env bash

count=$(checkupdates 2>/dev/null | wc -l)

if [ "$count" -eq 0 ]; then
  echo '{"text":"󰏗  0","tooltip":"System up to date","class":"clean"}'
else
  echo "{\"text\":\"󰏗  ${count}\",\"tooltip\":\"${count} updates available\",\"class\":\"pending\"}"
fi
