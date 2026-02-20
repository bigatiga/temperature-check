#!/usr/bin/env bash

if command -v sensors >/dev/null 2>&1; then
    sensors | grep -E 'Core [0-9]+:|Tctl|Tdie|Package id [0-9]+:|edge:|junction:' | \
    while read -r line; do
        name=$(echo "$line" | cut -d':' -f1 | xargs)
        temp=$(echo "$line" | grep -o '[0-9][0-9.]*' | head -1)
        if [ -n "$temp" ]; then
            echo "$name    ${temp}°C"
        fi
    done
elif [ -f /sys/class/thermal/thermal_zone0/temp ]; then
    temp=$(cat /sys/class/thermal/thermal_zone*/temp 2>/dev/null | head -n1)
    if [ -n "$temp" ]; then
        echo "CPU temp: $(echo "scale=1; $temp / 1000" | bc)°C"
    fi
else
    echo "cannot find temperature"
    exit 1
fi
