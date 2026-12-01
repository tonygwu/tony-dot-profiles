#!/usr/bin/env bash
# Install the settings in this repo for the current user.
#
# - Links ~/.tmux.conf to tmux.conf here. An existing file that is not already
#   this link is first moved to ~/.tmux.conf.backup-<timestamp>.
# - Adds gitconfig here to the global git config with include.path. Nothing
#   else in the git config changes.
#
# Running the script again changes no files.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

need() {
  if [ ! -f "$repo/$1" ]; then
    echo "error: $repo/$1 is missing" >&2
    exit 1
  fi
}

link() {
  local src="$repo/$1" dest="$HOME/$2"
  need "$1"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok       $dest already links to $src"
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    local backup="$dest.backup-$(date +%Y%m%dT%H%M%S)"
    mv "$dest" "$backup"
    echo "moved    $dest to $backup"
  fi
  ln -s "$src" "$dest"
  echo "linked   $dest -> $src"
}

include_git() {
  local src="$repo/$1"
  need "$1"
  if git config --global --get-all include.path 2>/dev/null | grep -Fqx "$src"; then
    echo "ok       git already includes $src"
    return
  fi
  git config --global --add include.path "$src"
  echo "added    $src to the global git config"
}

link tmux.conf .tmux.conf
include_git gitconfig

# Reload tmux if a server is running, so the settings apply without a restart.
if ! command -v tmux >/dev/null 2>&1; then
  echo "note     tmux is not on your PATH. If it is not installed, run: brew install tmux"
elif tmux list-sessions >/dev/null 2>&1; then
  tmux source-file "$HOME/.tmux.conf"
  echo "reloaded the running tmux server"
fi
