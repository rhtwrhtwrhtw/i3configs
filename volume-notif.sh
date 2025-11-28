#!/bin/bash

# Dependencies: pamixer and libnotify-bin (for notify-send)

volume=$(pamixer --get-volume)
muted=$(pamixer --get-mute)

if [ "$muted" = "true" ]; then
    icon="audio-volume-muted"
    level=0
    message="Muted"
else
    icon="audio-volume-high"
    level="$volume"

    if [ "$volume" -lt 30 ]; then
        icon="audio-volume-low"
    elif [ "$volume" -lt 70 ]; then
        icon="audio-volume-medium"
    fi

    message="Volume: $volume%"
fi

# Send notification
notify-send -h int:value:"$level" -h string:synchronous:volume -i "$icon" "$message"

