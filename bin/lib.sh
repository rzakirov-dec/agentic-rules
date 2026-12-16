# Общее для session-start.sh и sync.sh
R="$(cat "$HOME/.config/agentic-rules/repo" 2>/dev/null)"
HOST="$(cat "$HOME/.config/agentic-rules/host" 2>/dev/null || hostname -s)"
LOCK="$R/.git/agentic-sync.lock"
take_lock() {  # замок-папка; брошенный (старше 5 минут) снимается
  if [ -d "$LOCK" ] && [ -n "$(find "$LOCK" -maxdepth 0 -mmin +5 2>/dev/null)" ]; then rmdir "$LOCK" 2>/dev/null; fi
  mkdir "$LOCK" 2>/dev/null
}
unmerged() { [ -d "$R/.git/rebase-merge" ] || [ -d "$R/.git/rebase-apply" ] || [ -f "$R/.git/MERGE_HEAD" ] || [ -n "$(git -C "$R" diff --name-only --diff-filter=U 2>/dev/null)" ]; }
broken_links() {  # ссылки, которые bootstrap поставил, но их заменили обычными файлами
  local C="$HOME/.claude" out=""
  local s
  for s in "$R"/claude/skills/*/; do
    s="${s%/}"; local d="$C/skills/$(basename "$s")"
    [ -e "$d" ] && [ ! -L "$d" ] && out="$out ${d/#$HOME/~}"
  done
  for p in "$C/CLAUDE.md" "$C/agents" "$C/dispatcher"; do
    [ -e "$p" ] && [ ! -L "$p" ] && out="$out ${p/#$HOME/~}"
  done
  while IFS=$'\t' read -r name rel; do
    [ -z "$name" ] || [[ "$name" == \#* ]] && continue
    local m="$C/projects/$(printf '%s' "$HOME/$rel" | sed 's/[^A-Za-z0-9]/-/g')/memory"
    [ -e "$m" ] && [ ! -L "$m" ] && out="$out ${m/#$HOME/~}"
  done < "$R/memory/MAP.tsv"
  printf '%s' "$out"
}
