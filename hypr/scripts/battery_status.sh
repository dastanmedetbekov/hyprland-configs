#!/bin/bash
battery=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n1)
status=$(cat /sys/class/power_supply/BAT*/status 2>/dev/null | head -n1)

if [ -n "$battery" ]; then
    if [ "$status" = "Charging" ]; then
        echo "🔌 $battery%"
    elif [ "$status" = "Full" ]; then
        echo "✅ $battery%"
    elif [ "$battery" -lt 20 ]; then
        echo "🪫 $battery%"
    else
        echo "🔋 $battery%"
    fi
else
    echo "🖥️ AC Power"
fi

