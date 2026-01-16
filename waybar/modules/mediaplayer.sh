#!/bin/bash

player_status=$(playerctl status 2>/dev/null)

if [ "$player_status" = "" ]; then
    echo '{"text": "", "tooltip": "No media playing", "class": "Stopped"}'
    exit 0
fi

title=$(playerctl metadata title 2>/dev/null)
artist=$(playerctl metadata artist 2>/dev/null)

max_length=40
if [ ${#title} -gt $max_length ]; then
    title="${title:0:$max_length}..."
fi
if [ ${#artist} -gt 20 ]; then
    artist="${artist:0:20}..."
fi

if [ "$artist" != "" ]; then
    text="$artist - $title"
else
    text="$title"
fi

tooltip="Status: $player_status\nArtist: ${artist:-Unknown}\nTitle: ${title:-Unknown}"

echo "{\"text\": \"$text\", \"tooltip\": \"$tooltip\", \"class\": \"$player_status\"}"
