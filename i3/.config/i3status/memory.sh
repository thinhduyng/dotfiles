#!/bin/bash
# Output line 1: display text
# Output line 2: color (read by py3status external_script)
total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
available=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
used=$((total - available))
percent=$((used * 100 / total))

echo "R: ${percent}%"

if   [ $percent -ge 85 ]; then echo "#f7768e"  # tokyonight red    — high
elif [ $percent -ge 65 ]; then echo "#e0af68"  # tokyonight yellow — moderate
else                            echo "#9ece6a"  # tokyonight green  — low
fi
