#!/bin/sh
# Terminals need Ctrl+Shift+C/V, everything else Ctrl+C/V.
terminals='Alacritty|kitty|foot|footclient|com\.mitchellh\.ghostty|org\.wezfurlong\.wezterm|org\.gnome\.(Console|Terminal|Ptyxis)'

if niri msg --json focused-window | grep -qE "\"app_id\": *\"($terminals)\""; then
  wtype -M ctrl -M shift -k "$1" -m shift -m ctrl
else
  wtype -M ctrl -k "$1" -m ctrl
fi
