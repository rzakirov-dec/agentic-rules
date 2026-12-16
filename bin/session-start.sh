#!/bin/bash
# Хук SessionStart: подтянуть свежие правила (только fast-forward, не дольше ~8 с) и сказать
# сессии, на каком они коммите и нет ли проблем. Старт сессии не роняет никогда.
. "$(dirname "$0")/lib.sh" 2>/dev/null || exit 0
[ -d "$R/.git" ] || exit 0
export GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=5"
msg=""
if unmerged; then
  msg="; ВНИМАНИЕ: в репозитории правил незаконченное слияние — нужен человек (git -C $R status)"
elif ! take_lock; then
  msg="; синхронизация идёт в другом процессе, pull пропущен"
else
  trap 'rmdir "$LOCK" 2>/dev/null' EXIT
  if [ -n "$(git -C "$R" status --porcelain --untracked-files=no)" ]; then
    # есть неотправленные локальные правки: только fetch, слияние сделает sync.sh
    ( git -C "$R" fetch -q >/dev/null 2>&1 ) & pid=$!
    note="; есть неотправленные локальные правки — входящие изменения подтянет sync.sh"
  else
    ( git -C "$R" pull --ff-only -q >/dev/null 2>&1 ) & pid=$!
    note=""
  fi
  for _ in $(seq 1 16); do kill -0 $pid 2>/dev/null || break; sleep 0.5; done
  if kill -0 $pid 2>/dev/null; then kill $pid 2>/dev/null; msg="; обновление не успело за 8 с — правила могут быть не самыми свежими"
  elif ! wait $pid; then msg="; обновить правила не удалось (нет сети или расхождение веток — разберёт sync.sh)"; fi
  msg="$msg$note"
  behind="$(git -C "$R" rev-list --count 'HEAD..@{u}' 2>/dev/null)"; [ "${behind:-0}" -gt 0 ] && msg="$msg; на GitHub есть $behind новых коммитов, ещё не применённых здесь"
fi
[ -f "$R/.git/SYNC_WARN" ] && msg="$msg; предупреждение: $(cat "$R/.git/SYNC_WARN")"
[ -f "$R/.git/SYNC_CONFLICT" ] && msg="$msg; ВНИМАНИЕ: синхронизация остановлена — $(cat "$R/.git/SYNC_CONFLICT")"
bl="$(broken_links)"; [ -n "$bl" ] && msg="$msg; ВНИМАНИЕ: эти пути перестали быть ссылками на репозиторий и не синхронизируются:$bl (запусти bin/bootstrap.sh)"
echo "agentic-rules: компьютер $HOST, правила на коммите $(git -C "$R" log -1 --format='%h от %cd' --date=format:'%d.%m %H:%M' 2>/dev/null)$msg."
exit 0
