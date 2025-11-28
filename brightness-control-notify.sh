#!/bin/bash
# Usage: set-brightness +10 or -10 or 50
# Adjust brightness and show notification

INTERFACE="intel_backlight"
PATH="/sys/class/backlight/$INTERFACE"
MAX=$(<"$PATH/max_brightness")
CUR=$(<"$PATH/brightness")

change=$1

if [[ "$change" == +* || "$change" == -* ]]; then
    percent=${change#*+}
    percent=${percent#*-}
    sign=${change:0:1}
    offset=$((MAX * percent / 100))
    if [[ "$sign" == "+" ]]; then
        new=$((CUR + offset))
    else
        new=$((CUR - offset))
    fi
else
    # Absolute
    new=$((MAX * change / 100))
fi

# Clamp
[[ "$new" -gt "$MAX" ]] && new="$MAX"
[[ "$new" -lt 0 ]] && new=0

# Apply
echo "$new" | sudo tee "$PATH/brightness" > /dev/null

# Notify
# Calculate new brightness as %
percent=$((new * 100 / MAX))
icon="display-brightness"

if [ "$percent" -lt 30 ]; then
    icon="display-brightness-low"
elif [ "$percent" -lt 70 ]; then
    icon="display-brightness-medium"
else
    icon="display-brightness-high"
fi

notify-send -h int:value:"$percent" -h string:synchronous:brightness -i "$icon" "🌞 Brightness: $percent%"

