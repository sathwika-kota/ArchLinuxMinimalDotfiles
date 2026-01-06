#!/usr/bin/env bash

uptime_pretty=$(uptime -p | sed 's/up //')

echo "{\"text\":\"󰔟  $uptime_pretty\",\"tooltip\":\"System uptime\"}"
