#!/bin/bash

# Dependencies: brightnessctl, libnotify-bin (for notify-send)

# Get brightness as integer percent
percent=$(brightnessctl get)
max=$(brightnessctl max)
level=$(( percent * 100 / max ))

# Choose icon based on brightness level
icon="display-brightness-high"
if [ "$level" -lt 30 ]; then
    icon="display-brightness-low"
elif [ "$level" -lt 70 ]; then
    icon="display-brightness-medium"
fi

# Notification message
message="Brightness: $level%"

# Send notification
notify-send -h int:value:"$level" \
            -h string:synchronous:brightness \
            -i "$icon" \
            "$message"

