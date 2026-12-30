# Sets up nodenv in our environment, if it is installed
pathprepend "$HOME/.nodenv/bin"
if command -v nodenv > /dev/null; then
  eval "$(nodenv init - "$(current_shell)")"
fi
