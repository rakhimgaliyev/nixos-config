#!/usr/bin/env bash
set -euo pipefail

# If blueman-manager is already open, bring it to the current workspace and focus it.
if command -v hyprctl >/dev/null 2>&1; then
  if hyprctl clients | grep -Eiq 'class: (\.?blueman-manager(-wrapped)?|org\.blueman\.Manager)|title: Bluetooth Devices'; then
    hyprctl eval '
      local w = hl.get_window([[class:^(\.?blueman-manager(-wrapped)?|org\.blueman\.Manager)$]])
             or hl.get_window([[title:^(Bluetooth Devices)$]])
      if w then
        hl.dispatch(hl.dsp.window.move({ window = w, workspace = hl.get_active_workspace(), follow = false }))
        hl.dispatch(hl.dsp.focus({ window = w }))
      end' >/dev/null 2>&1 || true
    exit 0
  fi
fi

exec blueman-manager
