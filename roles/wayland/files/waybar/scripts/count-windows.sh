#!/usr/bin/bash

count_windows() {
    swaymsg -t get_tree | jq -r '
        [
          .. | objects 
          | select(.type == "workspace" and any(..; .focused? == true))

          | (.. | objects | select(.pid? != null))
        ] | length | if . > 1 then . else "" end
    '
}

count_windows

swaymsg -t subscribe -m '["window", "workspace"]' | while read -r _; do
    count_windows
done
