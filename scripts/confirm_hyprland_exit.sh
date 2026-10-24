#!/usr/bin/env bash

choices="Yes
No"

# Run fuzzel in dmenu mode with custom styling for a popup dialog
selection=${
  fuzzel --dmenu \
    --hide-prompt \
    --mesg "Exit Hyprland?" \
    --anchor center \
    --width 15 \
    --lines 2 \
    --tabs 4 <<<"$choices"
}

# If the user did selected "Yes", exit hyprland
if [[ "$selection" == "Yes" ]]; then
  hyprctl dispatch 'hl.dsp.exec_cmd("uwsm stop")'
fi
