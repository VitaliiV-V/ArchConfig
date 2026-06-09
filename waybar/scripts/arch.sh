#!/bin/bash

cpu=$(top -bn1 | awk '/Cpu\(s\)/ {print int($2+$4)}')
ram=$(free -h | awk '/Mem:/ {print $3 "/" $2}')

if [ -d /sys/class/power_supply ]; then
    bat=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n1)
else
    bat="N/A"
fi

printf '{"text":"","tooltip":"CPU: %s%%\nRAM: %s\nBattery: %s%%"}\n' \
    "$cpu" "$ram" "$bat"
