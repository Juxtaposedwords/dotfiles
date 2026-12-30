#!/bin/bash
# Point this user's bash, zsh and vim config at this repo. Safe to re-run.
# Anything it replaces is moved to ~/.shellrc/backup/<timestamp>/ first.
#
# Usage: link.sh [-n]     -n  only show what would change
set -eu

REPO="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.shellrc/backup/$(date +%Y%m%d-%H%M%S)"
DRY_RUN=
[ "${1:-}" = "-n" ] && DRY_RUN=1

run() {
  if [ -n "$DRY_RUN" ]; then echo "  would run: $*"; else "$@"; fi
}

backup() {
  if [ -e "$1" ] || [ -L "$1" ]; then
    echo "backup  $1 -> $BACKUP/"
    run mkdir -p "$BACKUP"
    run mv "$1" "$BACKUP/"
  fi
}

# link <path in repo> <destination>
link() {
  [ "$(readlink "$2" || true)" = "$REPO/$1" ] && return
  backup "$2"
  echo "link    $2 -> $REPO/$1"
  run ln -s "$REPO/$1" "$2"
}

run mkdir -p "$HOME/.shellrc"
link shell.d  "$HOME/.shellrc/shell.d"
link bashrc.d "$HOME/.shellrc/bashrc.d"
link zshrc.d  "$HOME/.shellrc/zshrc.d"
link bin      "$HOME/.shellrc/bin"
link homeConfigFiles/vimrc "$HOME/.vimrc"
link homeConfigFiles/bashrc       "$HOME/.bashrc"
link homeConfigFiles/bash_profile "$HOME/.bash_profile"
link homeConfigFiles/zshrc        "$HOME/.zshrc"
