#!/usr/bin/env bash
# Install Homebrew (interactive: the installer asks for your sudo password).
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"


if [ -x "$BREW_PREFIX/bin/brew" ]; then
  echo "Homebrew is already installed."
else
  echo "Installing Homebrew. The installer asks for your password."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
load_brew
command -v brew >/dev/null || { warn "brew not found after install"; exit 1; }
