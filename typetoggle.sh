#!/bin/bash

MODE=$1  # pass "gaming" or "typing"

if [ "$MODE" = "gaming" ]; then
    # touchpad always works
    xinput set-prop "Synaptics TM3276-022" "libinput Disable While Typing Enabled" 0
    notify-send "Touchpad" "touchpad + typing enabled"
elif [ "$MODE" = "typing" ]; then
    # normal typing mode
    xinput set-prop "Synaptics TM3276-022" "libinput Disable While Typing Enabled" 1
    notify-send "Touchpad" "disable touchpad while typing"
fi

