#!/bin/bash

# OSD notification script for volume and brightness
# Shows visual bar like in GNOME

show_volume() {
    volume=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}')
    muted=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -o "MUTED")
    
    if [ "$muted" = "MUTED" ]; then
        dunstify -h string:x-dunst-stack-tag:volume -i audio-volume-muted "Volume: Muted" -h int:value:0 -t 2000
    else
        dunstify -h string:x-dunst-stack-tag:volume -i audio-volume-high "Volume: ${volume}%" -h int:value:${volume} -t 2000
    fi
}

show_brightness() {
    brightness=$(brightnessctl get)
    max_brightness=$(brightnessctl max)
    percent=$((brightness * 100 / max_brightness))
    
    dunstify -h string:x-dunst-stack-tag:brightness -i display-brightness "Brightness: ${percent}%" -h int:value:${percent} -t 2000
}

case "$1" in
    volume)
        show_volume
        ;;
    brightness)
        show_brightness
        ;;
esac

