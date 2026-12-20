#!/bin/bash
# The one command for these dotfiles, on a new Mac and every day after:
# installs the Xcode Command Line Tools and Homebrew if missing, installs and
# upgrades the selected Brewfile, then links home/ into $HOME with GNU Stow.
# Runs with macOS's /bin/bash 3.2, because the first run comes before Homebrew.

set -Eeuo pipefail
trap 'printf "error: %s failed on: %s\n" "${0##*/}" "$BASH_COMMAND" >&2' ERR

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
readonly REPO_ROOT
readonly BREWFILE_LINK="$HOME/.Brewfile"

function die() { printf 'error: %s\n' "$*" >&2; exit 1; }
function note() { printf '%s\n' "$*" >&2; }
function has() { command -v "$1" >/dev/null 2>&1; }
function usage() { printf 'usage: dotfiles-sync [--cleanup]\n'; }

function ensure_xcode_tools() {
  xcode-select -p >/dev/null 2>&1 && return 0
  note "Installing the Xcode Command Line Tools. Finish the installer window."
  xcode-select --install || true
  local _
  for _ in {1..150}; do
    xcode-select -p >/dev/null 2>&1 && return 0
    sleep 2
  done
  die "Xcode Command Line Tools are still missing. Finish the installer and rerun."
}

function find_brew() {
  local candidate
  for candidate in "$(command -v brew || true)" /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [[ -n "$candidate" && -x "$candidate" ]]; then
      printf '%s\n' "$candidate"
      return 0
    fi
  done
  return 1
}

# Puts brew on this script's PATH only; .zshrc does it for later shells.
function ensure_homebrew() {
  local brew_cmd
  if ! brew_cmd="$(find_brew)"; then
    note "Installing Homebrew…"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    brew_cmd="$(find_brew)" || die "Homebrew installed, but brew was not found."
  fi
  eval "$("$brew_cmd" shellenv)"
  export HOMEBREW_NO_ENV_HINTS=1
}

function link_brewfile() {
  local -r source="$REPO_ROOT/Brewfile"
  [[ -L "$BREWFILE_LINK" && "$BREWFILE_LINK" -ef "$source" ]] && return 0
  if [[ -e "$BREWFILE_LINK" || -L "$BREWFILE_LINK" ]]; then
    die "$BREWFILE_LINK already exists. Move it aside and rerun."
  fi
  ln -s "$source" "$BREWFILE_LINK"
}

function sync_packages() {
  brew update
  HOMEBREW_NO_AUTO_UPDATE=1 brew bundle install --no-upgrade --file="$BREWFILE_LINK"
  brew upgrade
}

function link_home() {
  has stow || die "stow is missing after brew bundle."
  local -a stow_args=(--dotfiles --no-folding --dir "$REPO_ROOT" --target "$HOME")
  mkdir -p "$HOME/.ssh"
  chmod 700 "$HOME/.ssh"
  note "Checking for dotfile conflicts (dry run)…"
  stow --simulate --restow "${stow_args[@]}" home \
    || die "An existing file conflicts with home/. Compare it, move it aside and rerun."
  note "Linking dotfiles into ${HOME}…"
  stow --restow "${stow_args[@]}" home
}

function link_skills() {
  local -r source="${1:?skills directory required}"
  local target manifest dir link
  for target in "$HOME/.claude/skills" "$HOME/.codex/skills"; do
    [[ "$target" -ef "$source" ]] && continue
    [[ ! -L "$target" ]] || die "$target links to another directory. Check it before syncing."
    mkdir -p "$target"
    for manifest in "$source"/*/SKILL.md; do
      [[ -f "$manifest" ]] || continue
      dir="${manifest%/SKILL.md}"
      link="$target/${dir##*/}"
      [[ -L "$link" && "$link" -ef "$dir" ]] && continue
      if [[ -e "$link" || -L "$link" ]]; then
        die "$link already exists. Compare it with $dir before syncing."
      fi
      ln -s "$dir" "$link"
      [[ "$link" -ef "$dir" ]] || die "$link should link to $dir"
    done
    # Prune only links created for this checkout, never other installers' skills.
    for link in "$target"/*; do
      [[ -L "$link" ]] || continue
      dir="$source/${link##*/}"
      if [[ ! -f "$dir/SKILL.md" && "$(readlink "$link")" == "$dir" ]]; then
        unlink "$link"
      fi
    done
  done
}

function verify_links() {
  local -r prefix='/dot-' replacement='/.'
  local source relative target
  while IFS= read -r -d '' source; do
    relative="${source#"$REPO_ROOT"/home}"
    target="$HOME${relative//$prefix/$replacement}"
    [[ -L "$target" && "$target" -ef "$source" ]] || die "$target should link to $source"
  done < <(find "$REPO_ROOT/home" \( -type f -o -type l \) -print0)
}

function main() {
  if (( $# > 1 )) || [[ $# == 1 && "$1" != --cleanup ]]; then
    usage >&2
    exit 2
  fi
  [[ "$(uname -s)" == Darwin ]] || die "macOS required."

  ensure_xcode_tools
  ensure_homebrew
  link_brewfile
  sync_packages
  link_home
  verify_links
  link_skills "$REPO_ROOT/skills"
  if [[ "${1:-}" == --cleanup ]]; then
    HOMEBREW_NO_AUTO_UPDATE=1 brew bundle cleanup --no-npm --file="$BREWFILE_LINK"
  fi
  note "Dotfiles synchronized. Open a new terminal to load shell changes."
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  main "$@"
fi
