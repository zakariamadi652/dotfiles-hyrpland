#!/bin/bash
# First print current status
status=$(playerctl status 2>/dev/null)
if [ "$status" = "Playing" ]; then
  echo '{"text": "󰏤"}'
else
  echo '{"text": "󰐊"}'
fi
# Then follow
playerctl status --follow 2>/dev/null | while read status; do
  if [ "$status" = "Playing" ]; then
    echo '{"text": "󰏤"}'
  else
    echo '{"text": "󰐊"}'
  fi
done
