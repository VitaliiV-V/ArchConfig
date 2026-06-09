#!/bin/bash

hyprctl activewindow -j \
| jq -r '.class // ""' \
| sed 's/^./\U&/; s/Org\.telegram\.desktop/Telegram/'
