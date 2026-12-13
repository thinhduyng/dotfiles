#!/bin/bash

TOUCHPAD=$(xinput list --name-only | grep -i touchpad | head -1)

is_external_mouse_connected() {
  xinput list | grep "slave pointer" | grep -v "XTEST" | grep -v "ELAN07A8" >/dev/null 2>&1
}

toggle_touchpad() {
  if is_external_mouse_connected; then
    xinput disable "$TOUCHPAD"
  else
    xinput enable "$TOUCHPAD"
  fi
}

# Handle already-connected mouse at startup
toggle_touchpad

# Watch for future plug/unplug events
udevadm monitor --udev --subsystem-match=input | while read -r line; do
  if echo "$line" | grep -qiE "mouse[0-9]|input/mouse"; then
    sleep 0.5
    toggle_touchpad
  fi
done
