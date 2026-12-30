# Helpers used by the other fragments. Everything in shell.d is sourced by both
# bash (3.2+) and zsh, so keep it to syntax that works in both.

is_osx() {
  [[ "$OSTYPE" == darwin* ]]
}

is_ubuntu() {
  [[ "$(cat /etc/issue 2> /dev/null)" == *Ubuntu* ]]
}

# Name of the running shell, for tools that generate shell-specific code
current_shell() {
  if [ -n "$ZSH_VERSION" ]; then echo zsh; else echo bash; fi
}

pathappend() {
  local dir
  for dir in "$@"; do
    if [ -d "$dir" ] && [[ ":$PATH:" != *":$dir:"* ]]; then
      PATH="$PATH:$dir"
    fi
  done
}

pathprepend() {
  local dir
  for dir in "$@"; do
    if [ -d "$dir" ] && [[ ":$PATH:" != *":$dir:"* ]]; then
      PATH="$dir:$PATH"
    fi
  done
}

umask 022

pathappend "$HOME/bin"
