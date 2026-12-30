# Make zsh behave like bash where the two differ
setopt interactive_comments   # allow # comments at the prompt
unsetopt nomatch              # pass globs that match nothing through as typed

# Drop duplicate entries, keeping the first of each (bash: 99-cleanup.bash)
typeset -U path fpath
