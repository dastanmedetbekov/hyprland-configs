#!/bin/bash

# OSD bar that appears above waybar center

OSD_FILE="/tmp/waybar-osd"

show_osd() {
    local type="$1"
    local value percent icon
    
    case "$type" in
        volume)
            value=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}')
            muted=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -o "MUTED")
            
            if [ "$muted" = "MUTED" ]; then
                icon="󰝟"
                percent=0
            else
                icon="󰕾"
                percent=$value
            fi
            ;;
        brightness)
            value=$(brightnessctl get)
            max=$(brightnessctl max)
            percent=$((value * 100 / max))
            icon="󰃠"
            ;;
    esac
    
    # Create OSD overlay
    echo "$icon $percent%" > "$OSD_FILE"
    
    # Show with eww or custom overlay
    pkill -RTMIN+10 waybar
    
    # Auto-hide after 2 seconds
    (sleep 2 && rm -f "$OSD_FILE" && pkill -RTMIN+10 waybar) &
}

show_osd "$1"

