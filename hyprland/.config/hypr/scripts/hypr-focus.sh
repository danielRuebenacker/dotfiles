#!/usr/bin/env bash

# if no argument provided, use brave
CLASS="${1:-brave-browser}"

ADDR=$(hyprctl clients -j | jq -r ".[] | select(.class == \"$CLASS\") | .address" | head -n 1)

if [ -n "$ADDR" ] && [ "$ADDR" != "null" ]; then
    hyprctl dispatch focuswindow "address:$ADDR"
else
    brave &
fi
