# Same prompt as bashrc.d/05-prompt.bash.
# parse_git_branch comes from shell.d/30-git-prompt.sh
setopt prompt_subst
autoload -Uz add-zsh-hook

# Any % in a branch name is doubled so that zsh prints it literally
_update_git_prompt() { _git_prompt="${$(parse_git_branch)//\%/%%}" }
add-zsh-hook precmd _update_git_prompt

PROMPT=$'%F{green}merlin%f@%F{blue}Ghostwheel%f:%F{red}%~%f%F{magenta}${_git_prompt}%f \n  '

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
  _set_title() { print -Pn '\e]0;%n@%m: %~\a' }
  add-zsh-hook precmd _set_title
  ;;
esac
