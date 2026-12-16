#!/usr/bin/env bash
# Clone dotfiles, stow the shared packages, then the packages of DOTFILES_PROFILE.
# The dotfiles repo is private, so cloning needs an SSH key that GitHub accepts.
# The profile comes from DOTFILES_PROFILE, ~/.zprofile, or a prompt, and is saved to ~/.zprofile.
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

ZPROFILE="$HOME/.zprofile"

saved_profile() {
  [ -f "$ZPROFILE" ] || return 0
  sed -nE 's/^export DOTFILES_PROFILE="?([a-z]+)"?$/\1/p' "$ZPROFILE" | tail -n 1
}

save_profile() {
  local profile="$1"
  if grep -qE '^export DOTFILES_PROFILE=' "$ZPROFILE" 2>/dev/null; then
    sed -i '' -E "s/^export DOTFILES_PROFILE=.*/export DOTFILES_PROFILE=$profile/" "$ZPROFILE"
  else
    if [ -s "$ZPROFILE" ] && [ -n "$(tail -c 1 "$ZPROFILE")" ]; then echo >> "$ZPROFILE"; fi
    echo "export DOTFILES_PROFILE=$profile" >> "$ZPROFILE"
  fi
}


load_brew
if [ -d "$DOTFILES_DIR/.git" ]; then
  echo "Dotfiles are already cloned in $DOTFILES_DIR."
elif ! git clone "$DOTFILES_REPO" "$DOTFILES_DIR"; then
  warn "Cloning $DOTFILES_REPO failed. On a new Mac, this means GitHub has no SSH key for it yet."
  cat >&2 <<'EOF'
Set up an SSH key, then continue the bootstrap:
  1. Create a key: ssh-keygen -t ed25519
  2. Copy its public key: pbcopy < ~/.ssh/id_ed25519.pub
  3. Paste it at https://github.com/settings/ssh/new
  4. Check that GitHub accepts it: ssh -T git@github.com
  5. Continue: ./bootstrap.sh dotfiles hooks
EOF
  exit 1
fi
command -v stow >/dev/null || { warn "stow not installed, skipping"; exit 0; }
echo "Linking ${DOTFILES_PACKAGES[*]}"
for pkg in "${DOTFILES_PACKAGES[@]}"; do
  stow --no-folding -d "$DOTFILES_DIR" -t "$HOME" "$pkg" || warn "stow $pkg reported conflicts (existing real files?)"
done

profile="${DOTFILES_PROFILE:-$(saved_profile)}"
while [ "$profile" != personal ] && [ "$profile" != work ]; do
  if [ ! -t 0 ]; then
    warn "dotfiles profile unknown; export DOTFILES_PROFILE=personal or DOTFILES_PROFILE=work and re-run"
    exit 1
  fi
  read -r -p "Dotfiles profile (personal/work): " profile
done
[ "$profile" = "$(saved_profile)" ] || save_profile "$profile"

echo "Linking agents and omniwm for the $profile profile"
DOTFILES_PROFILE="$profile" zsh "$DOTFILES_DIR/scripts/stow-profile" "$HOME" \
  || warn "stow-profile reported conflicts (existing real files?)"
