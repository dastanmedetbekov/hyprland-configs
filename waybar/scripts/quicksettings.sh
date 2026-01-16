#!/bin/bash

# Quick settings menu with rofi/wofi
MENU="WiFi\nBluetooth\nAudio Settings\nNetwork Settings\nPower Menu"

CHOICE=$(echo -e "$MENU" | wofi --dmenu --prompt "Quick Settings" --width 300 --height 250)

case "$CHOICE" in
    "WiFi")
        nmtui
        ;;
    "Bluetooth")
        blueman-manager
        ;;
    "Audio Settings")
        pavucontrol
        ;;
    "Network Settings")
        nm-connection-editor
        ;;
    "Power Menu")
        ~/.config/hypr/scripts/powermenu.sh
        ;;
esac

