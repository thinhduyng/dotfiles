#!/bin/bash
# Output line 1: display text
# Output line 2: color (read by py3status external_script)
case $(powerprofilesctl get) in
    performance) echo "P: PERF"; echo "#f7768e" ;;  # tokyonight red    — hot
    balanced)    echo "P: BAL";  echo "#e0af68" ;;  # tokyonight yellow — warm
    power-saver) echo "P: ECO";  echo "#9ece6a" ;;  # tokyonight green  — eco
    *)           echo "P: $(powerprofilesctl get)" ;;
esac
