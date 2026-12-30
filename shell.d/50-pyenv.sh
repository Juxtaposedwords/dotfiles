# Sets up pyenv in our environment, if it is installed
export PYENV_ROOT="$HOME/.pyenv"
pathprepend "$PYENV_ROOT/bin"
if command -v pyenv > /dev/null; then
  eval "$(pyenv init - "$(current_shell)")"
fi
