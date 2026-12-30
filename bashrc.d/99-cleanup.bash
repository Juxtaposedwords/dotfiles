# Drop duplicate PATH entries, keeping the first of each
PATH=$(printf '%s' "$PATH" | awk -v RS=':' '!seen[$0]++ { printf "%s%s", (NR > 1 ? ":" : ""), $0 }')
