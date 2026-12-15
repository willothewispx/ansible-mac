# Shared config and helpers. Sourced by bootstrap.sh and every steps/*.sh.
# No secrets here: this repo is public.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BREW_PREFIX="/opt/homebrew"

DOTFILES_REPO="${DOTFILES_REPO:-https://github.com/willothewispx/dotfiles.git}"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
DOTFILES_PACKAGES=(zsh nvim starship lazygit rex omp git)

# Preinstalled apps in /Applications to delete.
REMOVE_APPS=("iMovie" "Keynote" "Pages" "Numbers" "GarageBand")

LAUNCH_AGENT="com.local.KeyRemapping"

log()  { printf '\n==> %s\n' "$*"; }
warn() { printf 'WARN: %s\n' "$*" >&2; }

load_brew() {
  if [ -x "$BREW_PREFIX/bin/brew" ]; then
    eval "$("$BREW_PREFIX/bin/brew" shellenv)"
  fi
}
