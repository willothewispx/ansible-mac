#!/usr/bin/env bash
# Delete the preinstalled apps listed in REMOVE_APPS (asks for your sudo password).
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"


log "Remove preinstalled apps"
for app in "${REMOVE_APPS[@]}"; do
  bundle="/Applications/$app.app"
  [ -d "$bundle" ] || continue
  if ! sudo rm -rf "$bundle"; then
    warn "macOS blocked deleting $app. Allow your terminal in System Settings > Privacy & Security > App Management, then re-run ./bootstrap.sh remove-preinstalled-apps"
    exit 1
  fi
done
