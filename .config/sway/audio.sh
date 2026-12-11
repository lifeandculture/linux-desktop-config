#!/bin/bash
# audio.sh - show the default speaker volume in Waybar
out=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)      # e.g. "Volume: 0.45 [MUTED]"
vol=$(awk '{printf "%d", $2*100 + 0.5}' <<<"$out")  # 0.45 -> 45
if [[ $out == *MUTED* ]] || (( vol == 0 )); then
    echo "♪ muted"
else
    echo "♪ ${vol}%"
fi
