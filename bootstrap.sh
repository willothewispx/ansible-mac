#!/usr/bin/env bash
# Idempotent macOS bootstrap. Safe to re-run.
#   ./bootstrap.sh                 run every step
#   ./bootstrap.sh brewfile macos  run only these steps
# Each step is a standalone script in steps/ (e.g. ./steps/macos.sh).
# Shared config and helpers live in lib.sh.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ALL_STEPS=(homebrew brewfile remove-preinstalled-apps git macos dotfiles hooks)
steps=("$@")
[ ${#steps[@]} -eq 0 ] && steps=("${ALL_STEPS[@]}")

for s in "${steps[@]}"; do
  if [ ! -f "$ROOT/steps/$s.sh" ]; then
    echo "Unknown step: $s (valid: ${ALL_STEPS[*]})" >&2
    exit 2
  fi
done

for i in "${!steps[@]}"; do
  printf '\n==> [%d/%d] %s\n' "$((i + 1))" "${#steps[@]}" "${steps[$i]}"
  bash "$ROOT/steps/${steps[$i]}.sh"
done
printf '\n==> Done\n'
