#!/usr/bin/env bash
# macOS defaults and, on MacBooks, the key remapping LaunchAgent.
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"


log "macOS defaults"
defaults write -g ApplePressAndHoldEnabled -bool false

# The LaunchAgent turns the Spotlight key (F4) into keyboard backlight down and the
# Dictation key (F5) into backlight up. Only MacBooks have a backlight macOS controls.
log "Key remapping LaunchAgent"
model="$(system_profiler SPHardwareDataType | sed -n 's/^ *Model Name: //p')"
if [ -z "$model" ]; then
  warn "system_profiler reported no Mac model"
  exit 1
fi
if [[ "$model" == MacBook* ]]; then
  src="$ROOT/macos/$LAUNCH_AGENT.plist"
  dest="$HOME/Library/LaunchAgents/$LAUNCH_AGENT.plist"
  mkdir -p "$HOME/Library/LaunchAgents"
  if ! cmp -s "$src" "$dest"; then
    cp "$src" "$dest"
    chmod 600 "$dest"
    launchctl bootout "gui/$(id -u)" "$dest" 2>/dev/null || true
    launchctl bootstrap "gui/$(id -u)" "$dest" || warn "launchctl bootstrap failed (will load at next login)"
  fi
else
  echo "Skipped: this $model has no built-in keyboard backlight."
fi
