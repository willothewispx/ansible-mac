#!/usr/bin/env bash
# Install everything in the Brewfile.
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"


load_brew
echo "Installing the apps and tools in the Brewfile. Homebrew prints its progress below."
echo "Large downloads such as MacTeX take a while, and some installers ask for your password."
# --verbose streams the batched `brew install` instead of capturing it, and
# HOMEBREW_VERBOSE makes that install itself verbose, such as installer progress for pkg casks.
HOMEBREW_VERBOSE=1 brew bundle install --verbose --file="$ROOT/Brewfile"
