#!/bin/bash
set -euo pipefail

if (( $# > 1 )) || [[ $# == 1 && "$1" != --cleanup ]]; then
  echo 'usage: dotfiles-sync [--cleanup]' >&2
  exit 2
fi

cd "$(dirname "$0")/.."
brew update
HOMEBREW_NO_AUTO_UPDATE=1 brew bundle install --no-upgrade --file="$PWD/Brewfile"
brew upgrade
./scripts/bootstrap.sh
prefix='/dot-'
replacement='/.'
while IFS= read -r -d '' source; do
  relative="${source#home}"
  target="$HOME${relative//$prefix/$replacement}"
  if [[ ! -L "$target" || ! "$target" -ef "$source" ]]; then
    echo "$target should link to $source" >&2
    exit 1
  fi
done < <(find home \( -type f -o -type l \) -print0)
if [[ "${1:-}" == --cleanup ]]; then
  HOMEBREW_NO_AUTO_UPDATE=1 brew bundle cleanup --no-npm --file="$PWD/Brewfile"
fi
echo 'Dotfiles synchronized.'
