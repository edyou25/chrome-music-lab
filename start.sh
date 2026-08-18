#!/bin/bash
SINK=$(pactl get-default-sink)
MONITOR="${SINK}.monitor"

echo "Output:  $SINK"
echo "Capture: $MONITOR"

pactl set-default-source "$MONITOR"
cd "$(dirname "$0")"

MONITOR=$(pactl list short sources |
  awk '$2 ~ /\.monitor$/ {print $2; exit}')

if [ -z "$MONITOR" ]; then
  echo "No output monitor found"
  exit 1
fi

echo "Using: $MONITOR"

pactl set-default-source "$MONITOR"

python3 -m http.server 8000 &
SERVER_PID=$!

sleep 1

firefox \
  --autoplay-policy=no-user-gesture-required \
  http://127.0.0.1:8000

kill "$SERVER_PID"