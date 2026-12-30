# append to the history file, don't overwrite it
shopt -s histappend

HISTSIZE=32768
HISTFILESIZE=$HISTSIZE
HISTCONTROL=ignoredups
# Make some commands not show up in history
HISTIGNORE="ls:cd:cd -:pwd:exit:date:* --help"

alias hgrep="history|grep"
