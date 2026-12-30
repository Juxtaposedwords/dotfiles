# zsh ships completions for git and for ssh hosts, so the bash versions of
# those have no counterpart here.
[ -n "$HOMEBREW_PREFIX" ] && fpath=("$HOMEBREW_PREFIX/share/zsh/site-functions" $fpath)

autoload -Uz compinit
compinit

# Like bash: the first Tab completes as far as it can, the second lists matches
setopt bash_auto_list
unsetopt auto_menu

_docker_enter() {
  local -a containers
  containers=(${(f)"$(docker ps --format '{{.Names}}' 2> /dev/null)"})
  compadd -a containers
}
compdef _docker_enter docker-enter
