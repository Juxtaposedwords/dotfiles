# enable programmable completion features. Homebrew's bash-completion@2 needs
# bash 4.2+, and does nothing under the bash 3.2 that ships with macOS.
if ! shopt -oq posix; then
  for file in "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh" \
              /usr/share/bash-completion/bash_completion \
              /etc/bash_completion; do
    if [ -f "$file" ]; then
      . "$file"
      break
    fi
  done
fi
