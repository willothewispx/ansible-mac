#!/usr/bin/env bash
# Delete the preinstalled apps listed in REMOVE_APPS (asks for your sudo password).
# macOS blocks this, even with sudo, until the terminal has the App Management permission,
# so the step asks you to turn it on first and waits.
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

APP_MANAGEMENT_SETTINGS="x-apple.systempreferences:com.apple.preference.security?Privacy_AppBundles"


bundles=()
for app in "${REMOVE_APPS[@]}"; do
  if [ -d "/Applications/$app.app" ]; then bundles+=("/Applications/$app.app"); fi
done
if [ ${#bundles[@]} -eq 0 ]; then
  echo "None of ${REMOVE_APPS[*]} is installed."
  exit 0
fi

if [ ! -t 0 ]; then
  warn "Deleting apps needs you at the terminal. Run ./bootstrap.sh remove-preinstalled-apps in a terminal window."
  exit 1
fi
cat <<'EOF'
Before the apps can be deleted, your terminal needs the App Management permission.
macOS blocks deleting apps without it, even with sudo.
  1. In System Settings, open Privacy & Security > App Management.
  2. Turn on the terminal app you are running this in, such as Terminal.
     If it is not listed, add it with the + button.
  3. If macOS asks you to quit the terminal, choose Quit & Reopen, then run ./bootstrap.sh again.
EOF
open "$APP_MANAGEMENT_SETTINGS"
read -r -p "Press Return when the permission is on: "

for bundle in "${bundles[@]}"; do
  echo "Deleting $bundle"
  if ! sudo rm -rf "$bundle"; then
    warn "macOS blocked deleting $bundle. Check App Management for your terminal, then run ./bootstrap.sh again."
    exit 1
  fi
done
