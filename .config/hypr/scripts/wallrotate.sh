#!/bin/bash
DIR="$HOME/Pictures/wallpapers/gifs"
INTERVAL=60

mapfile -t WALLS < <(find "$DIR" -type f | sort)
COUNT=${#WALLS[@]}

i=1
while true; do
    awww img -o DP-1 "${WALLS[$((i % COUNT))]}" --transition-type fade --transition-duration 0.5
    awww img -o DP-2 "${WALLS[$(((i + 1) % COUNT))]}" --transition-type fade --transition-duration 0.5
    sleep "$INTERVAL"
    ((i++))
done
