#!/bin/bash
# Check internet connection
if timeout 2 ping -c 1 8.8.8.8 > /dev/null 2>&1; then
    ssid=$(nmcli -t -f active,ssid dev wifi 2>/dev/null | grep '^yes' | cut -d: -f2)
    if [ -n "$ssid" ]; then
        echo "📶 $ssid"
    else
        echo "🌐 Connected"
    fi
else
    echo "❌ No Network"
fi

