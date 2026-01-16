#!/bin/bash

layout=$(hyprctl devices -j | jq -r '.keyboards[] | select(.name == "at-translated-set-2-keyboard") | .active_keymap' | head -n1)

case "$layout" in
    "English (US)")
        echo '{"text": "EN", "class": "en"}'
        ;;
    "English (Colemak-DH)")
        echo '{"text": "CM", "class": "colemak"}'
        ;;
    "Russian")
        echo '{"text": "RU", "class": "ru"}'
        ;;
    "Russian (Diktor)")
        echo '{"text": "DK", "class": "diktor"}'
        ;;
    "Kazakh")
        echo '{"text": "KZ", "class": "kz"}'
        ;;
    *)
        echo "{\"text\": \"$layout\", \"class\": \"unknown\"}"
        ;;
esac
