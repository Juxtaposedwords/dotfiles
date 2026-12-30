# Put Homebrew first on the PATH: Apple Silicon, then Intel, then Linux
for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
  if [ -x "$brew_bin" ]; then
    eval "$("$brew_bin" shellenv "$(current_shell)")"
    break
  fi
done
unset brew_bin

# Prefer the GNU userland under its normal names, where it is installed
if is_osx && [ -n "$HOMEBREW_PREFIX" ]; then
  for formula in coreutils findutils gnu-sed gnu-tar gnu-which gnu-indent grep; do
    pathprepend "$HOMEBREW_PREFIX/opt/$formula/libexec/gnubin"
  done
  unset formula
fi
