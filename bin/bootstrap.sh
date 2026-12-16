#!/bin/bash
# Устанавливает правила agentic-rules на этот компьютер: симлинки в ~/.claude (по возможности на
# папки — инструменты Claude отказываются править файлы-ссылки), папки памяти,
# хук SessionStart, git-хук проверки секретов. Повторный запуск безопасен.
#
#   bin/bootstrap.sh <имя-компьютера> [--autosync]
#     <имя-компьютера>  laptop | macmini | …  — для своего реестра диспетчеров dispatcher/registry.json
#     --autosync        включить фоновую отправку правок в GitHub раз в 10 минут (launchd)
#
# Существующие настоящие файлы не удаляются: если локальная версия новее репозиторной, она
# сначала копируется в репозиторий, а оригинал уходит в ~/.claude/backups/agentic-rules-<время>/.
set -euo pipefail

HOST_NAME="${1:-}"; AUTOSYNC=0
[ "${2:-}" = "--autosync" ] && AUTOSYNC=1
if [ -z "$HOST_NAME" ] || [[ "$HOST_NAME" == --* ]]; then
  echo "Использование: bin/bootstrap.sh <имя-компьютера> [--autosync]" >&2; exit 1
fi

R="$(cd "$(dirname "$0")/.." && pwd)"
C="$HOME/.claude"
TS="$(date +%Y%m%d-%H%M%S)"
BK="$C/backups/agentic-rules-$TS"
mkdir -p "$C" "$C/skills" "$HOME/.config/agentic-rules"
echo "$HOST_NAME" > "$HOME/.config/agentic-rules/host"
echo "$R" > "$HOME/.config/agentic-rules/repo"

backup() {  # backup <путь>: убрать настоящий файл/папку в бэкап
  local p="$1"; local rel="${p#$HOME/}"
  mkdir -p "$BK/$(dirname "$rel")"; mv "$p" "$BK/$rel"; echo "  бэкап: ~/$rel"
}

link() {  # link <цель в репо> <путь ссылки> [rules|state]
  # rules — правила: истина в репозитории, локальная версия только уходит в бэкап.
  # state — журналы и память: локальная более свежая версия сначала забирается в репозиторий.
  local target="$1" dst="$2" mode="${3:-rules}"
  if [ -L "$dst" ]; then
    [ "$(readlink "$dst")" = "$target" ] && return 0
    rm "$dst"
  elif [ -e "$dst" ]; then
    if [ "$mode" = state ] && [ -f "$dst" ] && [ -f "$target" ] && ! cmp -s "$dst" "$target" && [ "$dst" -nt "$target" ]; then
      cp -p "$dst" "$target"; echo "  локальная версия новее, взята в репозиторий: ${target#$R/}"
    elif [ "$mode" = state ] && [ -d "$dst" ] && [ -d "$target" ]; then
      rsync -aui "$dst/" "$target/" | sed -n 's/^>f[^ ]* /  из локальной папки в репозиторий: /p'
    elif ! diff -rq "$dst" "$target" >/dev/null 2>&1; then
      echo "  отличается от репозитория: ${dst/#$HOME/~} — взята репозиторная, локальная в бэкапе (сравнить: diff -r <бэкап> ${target#$R/})"
    fi
    backup "$dst"
  fi
  mkdir -p "$(dirname "$dst")"; ln -s "$target" "$dst"; echo "  ссылка: ${dst/#$HOME/~} → ${target#$R/}"
}

echo "== Правила, навыки, приёмщики"
link "$R/claude/CLAUDE.md" "$C/CLAUDE.md"
for s in "$R"/claude/skills/*/; do s="${s%/}"; link "$s" "$C/skills/$(basename "$s")"; done
link "$R/claude/agents" "$C/agents" state   # папка целиком; чужие приёмщики (Децима) остаются в ней, но в git не входят. Папка целиком: инструменты Claude не правят файлы-ссылки, а в папке-ссылке правят
# acceptance-reviewer раньше лежал только в проекте Once_researches; теперь он глобальный
P_AGENT="$HOME/PycharmProjects/Once_researches/.claude/agents/acceptance-reviewer.md"
if [ -f "$P_AGENT" ] && [ ! -L "$P_AGENT" ]; then
  if [ "$P_AGENT" -nt "$R/claude/agents/acceptance-reviewer.md" ] && ! cmp -s "$P_AGENT" "$R/claude/agents/acceptance-reviewer.md"; then
    cp -p "$P_AGENT" "$R/claude/agents/acceptance-reviewer.md"; echo "  проектная версия приёмщика новее, взята в репозиторий"
  fi
  backup "$P_AGENT"
fi

echo "== Диспетчеры: общие правила, журналы, вид доски (папка целиком), реестр этого компьютера"
link "$R/dispatcher" "$C/dispatcher" state
if [ ! -f "$R/dispatcher/registry.json" ]; then
  cat > "$R/dispatcher/registry.json" <<EOF
{
  "board": "https://claude.ai/artifact/SpLox59XLoGYT3qQfvRSBA",
  "host": "$HOST_NAME",
  "dispatchers": []
}
EOF
  echo "  создан пустой реестр диспетчеров этого компьютера (dispatcher/registry.json, в git не входит) — заполни после старта диспетчеров"
fi

echo "== Память по проектам (memory/MAP.tsv)"
while IFS=$'\t' read -r name rel; do
  [ -z "$name" ] || [[ "$name" == \#* ]] && continue
  slug="$(printf '%s' "$HOME/$rel" | sed 's/[^A-Za-z0-9]/-/g')"
  mkdir -p "$R/memory/$name"
  link "$R/memory/$name" "$C/projects/$slug/memory" state
done < "$R/memory/MAP.tsv"

echo "== ~/.claude/settings.json: хук SessionStart и общие настройки (claude/settings.base.json)"
python3 - "$C/settings.json" "$R/bin/session-start.sh" "$R/claude/settings.base.json" <<'PY'
import json, os, sys
path, cmd, base = sys.argv[1], sys.argv[2], sys.argv[3]
s = json.load(open(path)) if os.path.exists(path) else {}
for k, v in json.load(open(base)).items():
    if isinstance(v, dict):
        s.setdefault(k, {}).update({kk: vv for kk, vv in v.items() if kk not in s[k]})
    else:
        s.setdefault(k, v)
hooks = s.setdefault("hooks", {}).setdefault("SessionStart", [])
if not any(h.get("command") == cmd for grp in hooks for h in grp.get("hooks", [])):
    hooks.append({"hooks": [{"type": "command", "command": cmd, "timeout": 15}]})
    print("  хук добавлен")
else:
    print("  хук уже есть")
json.dump(s, open(path, "w"), ensure_ascii=False, indent=2)
PY

echo "== Git: проверка секретов перед коммитом"
command -v gitleaks >/dev/null || echo "  ВНИМАНИЕ: нет gitleaks — без него коммиты не пройдут: brew install gitleaks"
git -C "$R" config core.hooksPath .githooks
chmod +x "$R"/bin/*.sh "$R"/.githooks/pre-commit

PLIST="$HOME/Library/LaunchAgents/com.agentic-rules.sync.plist"
if [ "$AUTOSYNC" = 1 ]; then
  echo "== Фоновая синхронизация раз в 10 минут (launchd)"
  mkdir -p "$HOME/Library/LaunchAgents" "$HOME/Library/Logs"
  sed -e "s#__SYNC__#$R/bin/sync.sh#" -e "s#__HOME__#$HOME#g" "$R/launchd/com.agentic-rules.sync.plist" > "$PLIST"
  launchctl bootout "gui/$(id -u)" "$PLIST" 2>/dev/null || true
  launchctl bootstrap "gui/$(id -u)" "$PLIST"
  echo "  включена; лог: ~/Library/Logs/agentic-rules-sync.log"
else
  echo "== Фоновая синхронизация не включена (запусти с --autosync, когда решишь)"
fi

echo
echo "Готово. Компьютер: $HOST_NAME. Бэкап: ${BK/#$HOME/~} (если что-то переносилось)."
