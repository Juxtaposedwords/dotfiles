# Same settings as bashrc.d/05-history.bash
HISTFILE="${HISTFILE:-$HOME/.zsh_history}"
HISTSIZE=32768
SAVEHIST=$HISTSIZE
setopt append_history hist_ignore_dups
# Kept out of the history file; they can still be recalled in the same session
HISTORY_IGNORE="(ls|cd|cd -|pwd|exit|date|* --help)"

# zsh's plain `history` only shows the last 16 entries
alias hgrep="history 1|grep"
