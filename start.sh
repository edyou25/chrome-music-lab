#!/bin/bash

MONITOR=$(pactl list short sources |
    awk '$2 ~ /\.monitor$/ {print $2; exit}')

echo "Using audio monitor:"
echo "$MONITOR"

pactl set-default-source "$MONITOR"

python3 -m http.server 8000 
