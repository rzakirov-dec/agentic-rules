#!/bin/bash
# Синхронизация (launchd раз в 10 минут или вручную): коммит своих правок по белому списку
# путей → pull --rebase → push. Сеть недоступна — просто повтор в следующий раз. Настоящий
# конфликт — остановка и метка .git/SYNC_CONFLICT, которую видит каждая новая сессия.
set -uo pipefail
. "$(dirname "$0")/lib.sh" || exit 0
[ -d "$R/.git" ] || exit 0
export GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=10"
take_lock || exit 0
trap 'rmdir "$LOCK" 2>/dev/null' EXIT
cd "$R" || exit 0
log() { echo "$(date '+%F %T') [$HOST] $*"; }
stop() { echo "$1" > .git/SYNC_CONFLICT; log "остановлено: $1"; exit 0; }

[ -f .git/SYNC_CONFLICT ] && { log "пропуск: $(cat .git/SYNC_CONFLICT)"; exit 0; }
unmerged && stop "незаконченное слияние или rebase — разреши вручную, потом удали .git/SYNC_CONFLICT"
bl="$(broken_links)"; [ -n "$bl" ] && log "предупреждение: перестали быть ссылками:$bl"

PATHS=(claude dispatcher memory reference docs bin launchd .githooks README.md SETUP.md .gitignore .gitattributes Brewfile requirements.txt mcp.example.json)
existing=(); for p in "${PATHS[@]}"; do [ -e "$p" ] && existing+=("$p"); done
git add -A -- "${existing[@]}"
if ! git diff --cached --quiet; then
  if git commit -q -m "sync: $HOST $(date '+%d.%m %H:%M')" >/dev/null 2>&1; then
    rm -f .git/SYNC_WARN; log "коммит: $(git log -1 --format=%h)"
  else
    # не метка-остановка: правка остаётся незакоммиченной, хук старта показывает предупреждение
    git reset -q
    echo "проверка секретов не пропустила локальную правку — посмотри: git -C $R diff; исправь или закоммить руками" > .git/SYNC_WARN
    log "коммит отклонён pre-commit — правка оставлена незакоммиченной"
  fi
fi

if ! git rev-parse -q --verify '@{u}' >/dev/null 2>&1; then
  git push -q -u origin HEAD 2>/dev/null && log "первый push ок" || log "первый push не прошёл (сеть?) — повторю"
  exit 0
fi
if ! git fetch -q 2>/dev/null; then log "нет сети — повторю в следующий раз"; exit 0; fi
if [ -n "$(git rev-list 'HEAD..@{u}' 2>/dev/null)" ]; then
  if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
    log "в дереве свежие незакоммиченные правки — слияние в следующий раз"; exit 0
  fi
  if ! git rebase -q '@{u}' >/dev/null 2>&1; then
    if ! unmerged; then log "rebase не прошёл без конфликта — повторю"; exit 0; fi
    git rebase --abort 2>/dev/null
    stop "конфликт с изменениями другого компьютера $(date '+%d.%m %H:%M'): выполни git -C $R pull --rebase, разреши, удали .git/SYNC_CONFLICT"
  fi
  log "подтянуто с GitHub"
fi
if [ -n "$(git rev-list '@{u}..HEAD' 2>/dev/null)" ]; then
  git push -q 2>/dev/null && log "push ок" || log "push не прошёл (сеть?) — повторю"
fi
