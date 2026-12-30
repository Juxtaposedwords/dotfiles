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

# copy <path in repo> <destination>
copy() {
  [ ! -L "$2" ] && cmp -s "$REPO/$1" "$2" && return
  backup "$2"
  echo "copy    $2"
  run cp "$REPO/$1" "$2"
}

run mkdir -p "$HOME/.shellrc"
link shell.d  "$HOME/.shellrc/shell.d"
link bashrc.d "$HOME/.shellrc/bashrc.d"
link zshrc.d  "$HOME/.shellrc/zshrc.d"
link bin      "$HOME/.shellrc/bin"
link homeConfigFiles/vimrc "$HOME/.vimrc"

# Copies, not links: installers like to append to these, and that shouldn't
# end up in the repo.
copy homeConfigFiles/bashrc       "$HOME/.bashrc"
copy homeConfigFiles/bash_profile "$HOME/.bash_profile"
copy homeConfigFiles/zshrc        "$HOME/.zshrc"
