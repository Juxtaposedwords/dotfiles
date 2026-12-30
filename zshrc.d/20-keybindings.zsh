# Match bash's (readline's) default key bindings.

# Be explicit: zsh switches to vi keys by itself if $EDITOR or $VISUAL is vi/vim
bindkey -e

# Words are letters and digits only, so Alt-B, Alt-F, Alt-D and Alt-Backspace
# stop at / . - and so on
WORDCHARS=''

# Ctrl-U: delete back to the start of the line (zsh deletes the whole line)
bindkey '^U' backward-kill-line

# Ctrl-W: delete back to the previous space (zsh stops at punctuation)
_unix-word-rubout() {
  local WORDCHARS='*?_-.[]~=/&;!#$%^(){}<>|\:,@+"'"'"'`'
  zle backward-kill-word
}
zle -N backward-kill-space-word _unix-word-rubout
bindkey '^W' backward-kill-space-word

# Ctrl-X Ctrl-E: edit the command line in $EDITOR
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# Home, End and Delete, in both forms that terminals send
bindkey '^[[H' beginning-of-line
bindkey '^[OH' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[OF' end-of-line
bindkey '^[[3~' delete-char
