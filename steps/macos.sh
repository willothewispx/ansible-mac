#!/usr/bin/env bash
# macOS settings, one function per module.
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

# Comment out a module to skip it.
MODULES=(
  keyboard
  backlight_keys
)

MODEL="$(system_profiler SPHardwareDataType | sed -n 's/^ *Model Name: //p')"
if [ -z "$MODEL" ]; then
  warn "system_profiler reported no Mac model"
  exit 1
fi

is_macbook() { [[ "$MODEL" == MacBook* ]]; }

install_launch_agent() {
  local label="$1"
  local src="$ROOT/macos/$label.plist"
  local dest="$HOME/Library/LaunchAgents/$label.plist"
  if cmp -s "$src" "$dest"; then return 0; fi
  echo "Installing the $label LaunchAgent"
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  chmod 600 "$dest"
  launchctl bootout "gui/$(id -u)" "$dest" 2>/dev/null || true
  launchctl bootstrap "gui/$(id -u)" "$dest" || warn "launchctl bootstrap failed for $label (will load at next login)"
}


keyboard() {
  echo "Keyboard: holding a key repeats it, as Vim motions need, instead of showing accents."
  defaults write -g ApplePressAndHoldEnabled -bool false
}

backlight_keys() {
  if ! is_macbook; then
    echo "Backlight keys: skipped, this $MODEL has no built-in keyboard backlight."
    return 0
  fi
  echo "Backlight keys: F4 (Spotlight) dims and F5 (Dictation) brightens the keyboard backlight."
  install_launch_agent com.local.KeyRemapping
}


for module in "${MODULES[@]}"; do
  "$module"
done
