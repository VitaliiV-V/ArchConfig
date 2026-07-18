#!/bin/bash

hyprctl activewindow -j \
| jq -r '.class // "Arch"' \
| sed 's/^./\U&/; s/Org\.telegram\.desktop/Telegram/'
