# Новый компьютер: чек-лист

Цель — чтобы на новом Mac новые сессии Claude Code работали так же, как на ноутбуке: те же правила, диспетчеры, приёмка, доступы к данным. Шаги — по порядку. То, что помечено **руками**, делает только человек: пароли, лицензии, входы в аккаунты, перенос секретов.

## 0. До начала

- **Имя пользователя macOS — то же, что на ноутбуке (`lmao`), проекты — в `~/PycharmProjects`.** Тогда все пути в правилах, коде и памяти совпадут без правок. Если имя другое, правила и память всё равно заработают (в них `~/…`), но в коде Once_researches есть зашитые `/Users/lmao/...`: придётся задавать переменные окружения (п. 9).
- Решить, какие диспетчеры переезжают на новый компьютер (п. 13). Один диспетчер — один компьютер в каждый момент.

## 1. macOS — руками

- Обновления, FileVault, вход в Apple ID.
- `xcode-select --install` — инструменты командной строки (git, компилятор).
- Корпоративный VPN (Endpoint Security VPN): без него не будет MSSQL. Установщик и профиль — у IT.

## 2. Homebrew и программы

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Дальше — после клонирования репозитория (п. 4):

```bash
brew bundle --file=~/PycharmProjects/agentic-rules/Brewfile
```

Драйвер MSSQL требует принять лицензию Microsoft — **руками**, прочитав её:

```bash
brew install msodbcsql17
```

В `~/.zshrc`:

```bash
export PATH="/opt/homebrew/bin:$PATH"
export ODBCSYSINI=/opt/homebrew/etc
export ODBCINI=/opt/homebrew/etc/odbc.ini
```

Ловушка: драйвер 17 не работает с openssl@4 («OpenSSL library could not be loaded»). Для процессов с MSSQL — `DYLD_LIBRARY_PATH=/opt/homebrew/opt/openssl@3/lib`.

## 3. SSH-ключ GitHub — руками

С ноутбука перенести (AirDrop или флешка, не через облако и не через git) `~/.ssh/id_github_rzakirov_dec` и `.pub`. Затем:

Ключ должен открываться без ввода пароля (или пароль сохранён в связке ключей: `ssh-add --apple-use-keychain ~/.ssh/id_github_rzakirov_dec`) — иначе фоновая синхронизация не сможет отправлять правки.

```bash
chmod 600 ~/.ssh/id_github_rzakirov_dec
cat >> ~/.ssh/config <<'EOF'
Host github-decima
  HostName github.com
  IdentityFile ~/.ssh/id_github_rzakirov_dec
  IdentitiesOnly yes
EOF
ssh -T git@github-decima   # должно поприветствовать rzakirov-dec
```

## 4. Правила: agentic-rules

```bash
mkdir -p ~/PycharmProjects
git clone git@github-decima:rzakirov-dec/agentic-rules.git ~/PycharmProjects/agentic-rules
~/PycharmProjects/agentic-rules/bin/bootstrap.sh macmini            # без фоновой отправки
# или
~/PycharmProjects/agentic-rules/bin/bootstrap.sh macmini --autosync # с отправкой правок раз в 10 минут
```

Скрипт ставит симлинки `~/.claude/{CLAUDE.md,skills,agents,dispatcher}` и папки памяти, добавляет хук старта сессии и проверку секретов (нужен `gitleaks` из Brewfile).

Фоновая отправка (`--autosync`) сама коммитит и пушит правки правил, памяти и журналов раз в 10 минут. Без неё — `bin/sync.sh` руками.

## 5. Claude — руками

- Установить Claude (desktop app), войти **тем же аккаунтом**. Коннекторы аккаунта (Slack, Google Drive/Docs/Sheets/Slides, Claude Docs, артефакты, Meetings) появятся сами — проверить в настройках коннекторов. Общая доска диспетчеров — облачный артефакт, она видна сразу.
- Плагины: проверить, что подключены те же, что на ноутбуке (маркетплейс `claude-plugins-official`).
- Во встроенном браузере приложения войти заново: Jira и Confluence (`getonce.atlassian.net`), Superset, Airflow — всё, куда сессии ходят через браузер.

## 6. Репозитории с GitHub

```bash
cd ~/PycharmProjects
git clone git@github-decima:sdg-de/Decima.git once
git clone git@github-decima:sdg-de/once_knowledge.git
```

`once` нужен аналитике ради ключа BigQuery (п. 8) и A/B-лаборатории, а ещё это репозиторий Децимы. Разработка Децимы на этом компьютере — п. 6a. Lucy переносит свои правила и рабочие копии сама; пока этого не сделано, её диспетчер остаётся на ноутбуке.

## 6a. Разработка Децимы

Нужна, только если сюда переезжает диспетчер Децимы (п. 13). До переезда Децимой занимается ноутбук: этот компьютер её код не правит.

Правила работы с кодом — `AB_Lab/DECIMA_AB_Dashboard/CLAUDE.md` на `origin/main`. Коротко: каждая задача в своём worktree `~/PycharmProjects/once-worktrees/<задача>` на ветке `claude/<задача>` от свежего `origin/main`; push в `main` — это выкат на прод примерно за 10 минут, только с «да» пользователя.

1. **Второй remote `internal`** — внутренний GitLab, работает только под VPN (п. 1). Адрес взять на ноутбуке и добавить так же:

   ```bash
   git -C ~/PycharmProjects/once remote get-url internal   # на ноутбуке
   git -C ~/PycharmProjects/once remote add internal <адрес>
   ```

2. **Бэкенд, Python 3.11** (на проде 3.10 — возможностями 3.11+ не пользоваться). Одно окружение в основной папке, worktree пользуются им:

   ```bash
   cd ~/PycharmProjects/once/AB_Lab/DECIMA_AB_Dashboard/nextjs_migration/backend_api
   uv venv --python 3.11 .venv
   uv pip install --python .venv/bin/python -r requirements.txt -r ../../ab_test_utils/requirements.txt
   .venv/bin/python -m pytest -q   # проверка: полный прогон
   ```

   Ловушка: локальный API и pytest сами находят ключ BigQuery по зашитым путям (п. 8) и могут писать в прод. Тесты, которые трогают BigQuery, должны его заглушать — см. память `decima-local-api-bq-credentials`.

3. **Фронт, Node.js** (на ноутбуке 24, на проде 18 — возможностями новее 18 не пользоваться): `brew install node`, затем в `nextjs_migration/frontend` каждого нового worktree `npm ci`; проверки — `npm run lint`, `npm run test`, `npm run build`.

4. **Хук `pre-push`** в репозиторий не входит: скопировать с ноутбука `~/PycharmProjects/once/.git/hooks/pre-push` в то же место, `chmod +x`. Он гоняет тесты `ab_test_utils`; в worktree им нужен настоящий каталог метрик `ab_test_utils/metrics.db` (с таблицей `metrics`) — положить копию, а не пропускать хук.

5. **Локальные ветки и worktree не переносятся** через GitHub: незапушенная работа есть только на ноутбуке, а push любой ветки — только с «да» пользователя. Перед переездом на ноутбуке посмотреть `git -C ~/PycharmProjects/once worktree list` и ветки без upstream (`git branch -vv`). Нужные перенести файлом:

   ```bash
   git -C ~/PycharmProjects/once bundle create ~/decima-branches.bundle <ветка> [<ветка> …]   # на ноутбуке, файл — AirDrop-ом
   git -C ~/PycharmProjects/once fetch ~/decima-branches.bundle '<ветка>:<ветка>'          # здесь
   git -C ~/PycharmProjects/once worktree add ~/PycharmProjects/once-worktrees/<задача> <ветка>
   ```

   Незакоммиченные правки основной папки ноутбука (там чужая работа Codex) не переносить. Базы и данные прода не копировать.

6. **Доступ к серверу** Децимы (SSH под VPN): ключ и запись в `~/.ssh/config` — руками, как в п. 3. Адреса и настройки прода в этом репозитории не хранятся: они в журнале и памяти диспетчера на ноутбуке и в runbook-ах репозитория Децимы.

## 7. База знаний и Once_researches — у них нет remote

`Once_Analytics_Knowledge` (≈40 МБ) и `Once_researches` (≈14 ГБ, из них 6,6 ГБ — `adhoc/`, 3,8 ГБ — `user_behavior_clustering/`) есть только на ноутбуке. Плюс папки без git: `AB_Confluence` (≈1 ГБ, нужна диспетчеру A/B) и `AB_Notion`.

Перенос по локальной сети: на Mac mini включить «Удалённый вход» (Настройки → Основные → Общий доступ), затем с ноутбука:

```bash
rsync -a ~/PycharmProjects/Once_Analytics_Knowledge ~/PycharmProjects/AB_Confluence ~/PycharmProjects/AB_Notion lmao@<mac-mini>.local:PycharmProjects/
rsync -a ~/PycharmProjects/Once_researches lmao@<mac-mini>.local:PycharmProjects/
```

**После копирования две копии расходятся.** Пока у них нет общего remote — правило: базу знаний и Once_researches правит **один** компьютер (тот, где живёт диспетчер Once). Второй — только читает и при переезде диспетчера сначала получает свежую копию.

## 8. Секреты — руками

Перенести AirDrop-ом или через менеджер паролей, **не** через git, облако или чат:

| Секрет | Куда положить | Кто читает |
|---|---|---|
| ключ BigQuery `service-account.json` | `~/PycharmProjects/once/AB_Lab/DECIMA_AB_Dashboard/service-account.json` **и** копия в `~/PycharmProjects/pythonProject/service-account.json` | скрипты Once_researches (часть `adhoc/` читает второй путь), Decima |
| `.env` с `DB_LOGIN` / `DB_PASSWORD` MSSQL | `~/PycharmProjects/pythonProject/AB_Once/.env` (сначала `mkdir -p ~/PycharmProjects/pythonProject/AB_Once`) | `adhoc/mssql_connector.py` |
| токен Decima | связка ключей: `security add-generic-password -a "$USER" -s decima-api-token -w` | MCP decima через `bin/decima-mcp-headers.sh` |
| токен Superset MCP | `~/.claude.json` (п. 10); старый отвечает 401 — получить новый | MCP superset |

## 9. Python

```bash
uv venv --python 3.12 ~/.venvs/once
uv pip install --python ~/.venvs/once/bin/python -r ~/PycharmProjects/agentic-rules/requirements.txt
echo 'export PATH="$HOME/.venvs/once/bin:$PATH"' >> ~/.zshrc   # сессии зовут python3 — это должен быть этот venv
```

Одно чистое окружение вместо anaconda: на ноутбуке anaconda падает на numpy 2. 

Если путь к домашней папке другой, задать в `~/.zshrc` `ONCE_DOTENV_PATH` (путь к `.env`) и положить ключ BigQuery туда, где его ищет код, или поправить пути в коде.

## 10. MCP-серверы

Добавить в `~/.claude.json` блок `mcpServers` по шаблону [mcp.example.json](mcp.example.json): `decima` с `headersHelper`, `superset` с новым токеном. Можно так (подставить токен Superset):

```bash
python3 - <<'PY'
import json, os
p = os.path.expanduser("~/.claude.json")
j = json.load(open(p)) if os.path.exists(p) else {}
j.setdefault("mcpServers", {}).update({
  "decima": {"type": "http", "url": "https://decima.sdvcloud.net/mcp",
             "headersHelper": os.path.expanduser("~/PycharmProjects/agentic-rules/bin/decima-mcp-headers.sh")},
  "superset": {"type": "http", "url": "https://superset-mcp.sdgroup.ai/mcp",
               "headers": {"Authorization": "Bearer ВСТАВЬ_ТОКЕН"}},
})
json.dump(j, open(p, "w"), indent=2)
PY
```

Перезапустить Claude.

## 11. Запланированные задачи

**Не переносить.** Они живут только на ноутбуке, иначе запустятся дважды (автообновление ставок Weekly, проверки экспериментов, скан Slack). Тексты — в `reference/scheduled-tasks/` для справки. Переезжает «домашний» компьютер — сначала выключить задачи на старом, потом создать на новом.

## 12. Проверка

- [ ] Новая сессия начинается со строки `agentic-rules: компьютер macmini, правила на коммите …`.
- [ ] `/overview` показывает доску.
- [ ] Сессия в `~/PycharmProjects/Once_researches` видит память проекта (спросить: «что ты помнишь про Weekly Report?»).
- [ ] `which python3` в новой сессии — `~/.venvs/once/bin/python3`.
- [ ] BigQuery: запрос `SELECT 1` через ключ.
- [ ] MSSQL: подключение через `adhoc/mssql_connector.py` под VPN.
- [ ] MCP decima отвечает (`get_my_capabilities`), Superset — после нового токена.
- [ ] Jira открывается во встроенном браузере.
- [ ] Тестовая правка в `memory/` уехала в GitHub (`bin/sync.sh` вручную) и пришла на ноутбук при старте сессии.

## 13. Переезд диспетчера

1. На старом компьютере: диспетчер дописывает журнал, карточки на доске актуальны; `bin/sync.sh`.
2. На новом: новая сессия в нужной папке, `/dispatcher`, `/ab-dispatcher` или `/decima-dispatcher`; она читает доску, журнал и базу знаний. Журнал Децимы `decima_board.md` в git не входит — перенести файлом вместе с файлами памяти «(только ноутбук)» из `memory/once/`, если они нужны.
3. Id новой сессии — в ``~/.claude/dispatcher/registry.json` на macmini`, из реестра старого компьютера — убрать.
4. Старую сессию архивировать, на доске отметить «диспетчер X с <даты> — на macmini».
