#!/usr/bin/env bash
set -euo pipefail

# If pavucontrol is already open, bring it to the current workspace and focus it.
if command -v hyprctl >/dev/null 2>&1; then
  if hyprctl clients | grep -Eiq 'class: (org\.pulseaudio\.pavucontrol|pavucontrol)|title: Volume Control'; then
    hyprctl eval '
      local w = hl.get_window([[class:^(org\.pulseaudio\.pavucontrol|pavucontrol)$]])
             or hl.get_window([[title:^(Volume Control)$]])
      if w then
        hl.dispatch(hl.dsp.window.move({ window = w, workspace = hl.get_active_workspace(), follow = false }))
        hl.dispatch(hl.dsp.focus({ window = w }))
      end' >/dev/null 2>&1 || true
    exit 0
  fi
fi

exec pavucontrol
