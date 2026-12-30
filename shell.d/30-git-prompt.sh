# Git details for the prompt, e.g. " [master !?]"
#   ! modified   x deleted   ? untracked   + new file   * ahead   > renamed
parse_git_branch() {
  local branch bits
  branch="$(git symbolic-ref --quiet --short HEAD 2> /dev/null ||
    git rev-parse --short HEAD 2> /dev/null)"
  [ -n "$branch" ] || return 0
  bits="$(parse_git_dirty)"
  echo " [${branch}${bits:+ $bits}]"
}

parse_git_dirty() {
  git status --porcelain --branch 2> /dev/null | awk '
    /^## /  { if ($0 ~ /\[ahead /) ahead = "*"; next }
    /^\?\?/ { untracked = "?"; next }
    {
      code = substr($0, 1, 2)
      if (code ~ /M/) modified = "!"
      if (code ~ /D/) deleted = "x"
      if (code ~ /A/) added = "+"
      if (code ~ /R/) renamed = ">"
    }
    END { printf "%s", modified deleted untracked added ahead renamed }'
}
