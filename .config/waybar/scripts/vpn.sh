#!/usr/bin/env bash

vpn_name=$(nmcli -t -f NAME,TYPE connection show --active | awk -F: '$2=="vpn" {print $1}')

if [ -n "$vpn_name" ]; then
  echo "{\"text\":\"󰦝  VPN\",\"tooltip\":\"Connected: $vpn_name\",\"class\":\"connected\"}"
else
  echo "{\"text\":\"󰦞  VPN\",\"tooltip\":\"Not connected\",\"class\":\"disconnected\"}"
fi
