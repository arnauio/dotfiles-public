#!/bin/bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd -P)"
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
stow_args=(--dotfiles --no-folding --dir "$root" --target "$HOME")
stow --simulate --restow "${stow_args[@]}" home
if [[ -e "$HOME/.Brewfile" || -L "$HOME/.Brewfile" ]]; then
  [[ "$HOME/.Brewfile" -ef "$root/Brewfile" ]] || { echo "Move the existing ~/.Brewfile aside before continuing." >&2; exit 1; }
else
  ln -s "$root/Brewfile" "$HOME/.Brewfile"
fi
stow --restow "${stow_args[@]}" home
