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

`once` нужен аналитике ради ключа BigQuery (п. 8) и A/B-лаборатории, а ещё это репозиторий Децимы. Разработка Децимы на этом компьютере — п. 6a. Lucy — п. 14.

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
2. На новом: новая сессия в нужной папке, `/dispatcher`, `/ab-dispatcher`, `/decima-dispatcher` или `/lucy-dispatcher`; она читает доску, журнал и базу знаний. Журнал Децимы `decima_board.md` в git не входит — перенести файлом вместе с файлами памяти «(только ноутбук)» из `memory/once/`, если они нужны.
3. Id новой сессии — в ``~/.claude/dispatcher/registry.json` на macmini`, из реестра старого компьютера — убрать.
4. Старую сессию архивировать, на доске отметить «диспетчер X с <даты> — на macmini».

## 14. Lucy (эпик PA-505)

Регламент диспетчера — навык `/lucy-dispatcher`. bootstrap ставит ссылку на каждый навык отдельно: на компьютере, где bootstrap уже запускался, после появления навыка запустить его ещё раз.

Диспетчер Lucy пишет в базу знаний (`projects/joana_once.md`) и опирается на `Once_researches/adhoc/lucy_once/BOARD.md`. Поэтому он живёт на том же компьютере, что диспетчер Once (п. 7), и переезжает вместе с ним или после него, когда на старом нет начатых выкладок. Перед переездом — свежая копия обеих папок по п. 7.

**Перед переездом, на старом компьютере:**
- Ветки `once_lucy`, которых нет в `origin/main`, — слить в `main` или запушить отдельной веткой (по «да» пользователя). Локальные ветки и worktree `~/PycharmProjects/once_lucy_worktrees/*` не переносятся. Ветки-копии (`*-pre-rebase-*`) и ветки, чьё содержимое уже в `main`, — удалить после проверки.
- Планы выкладок и журналы из папки заметок диспетчера — итог в базе знаний (`projects/joana_once.md`); сама папка не переносится.

**На новом компьютере:**

```bash
cd ~/PycharmProjects
git clone git@github-decima:sdg-de/once_lucy.git
cd once_lucy/mcp
uv venv --python 3.11 .venv
uv pip install --python .venv/bin/python -r requirements.lock -r requirements-data.lock -e ".[test,data]"
```

Python 3.11 и lock-файлы — как в CI и в образе сервера.

- `once_knowledge` — п. 6; база знаний и Once_researches — п. 7.
- Docker Desktop: `brew install --cask docker-desktop` — сборка образа MCP-сервера; `gcloud-cli` уже в Brewfile. Вход **руками**: `gcloud auth login` и `gcloud auth application-default login`.
- Если DNS роутера не находит `*.pkg.dev` — образ отправлять через публичный DNS или из Cloud Shell (подробности — в базе знаний).
- Корневые тесты плагинов с настоящим Hermes требуют исходников Hermes Agent той версии, что на Lucy (на 16.12.2026 — v0.22.2; версия — на странице проекта в базе), путь — в `HERMES_SRC`. Без них эти тесты пропускаются.
- **Руками:** SSH-ключ туннеля к панели Lucy — со старого компьютера, как ключ GitHub (п. 3), не через git и облако; пароль панели — у пользователя. Ключи и токены Lucy живут в её панели и в Secret Manager — на компьютер их не переносить.
- Диспетчер: новая сессия в `~/PycharmProjects/Once_researches`, `/lucy-dispatcher`; её id — в реестр этого компьютера, старая архивируется (п. 13).

**Проверка:**

```bash
cd ~/PycharmProjects/once_lucy
(cd mcp && .venv/bin/python -m pytest -q)
mcp/.venv/bin/python -m pytest -q tests
ONCE_KB_REPO=~/PycharmProjects/once_knowledge mcp/.venv/bin/python -m pytest -q tests
```

Туннель открывает панель; `/lucy-dispatcher` в новой сессии читает доску и страницу проекта.

## 15. Диспетчер A/B и эксперименты

Подробно — [claude/skills/ab-dispatcher/workspace.md](claude/skills/ab-dispatcher/workspace.md): что лежит в `AB_Confluence`, к чему нужен доступ, что не переносится.

1. `AB_Confluence` копируется вместе с базой знаний (п. 7). Как и база знаний, её правит только один компьютер — тот, где живёт диспетчер A/B. Перед переездом диспетчера — свежая копия со старого компьютера (`rsync -a` без `--delete`: удалённое на источнике на приёмнике останется):

   ```bash
   rsync -a ~/PycharmProjects/AB_Confluence lmao@<mac-mini>.local:PycharmProjects/
   ```

2. Итог эксперимента пишется в базу знаний: карточка, реестр, коммит. Пока у базы нет общего remote, её правит только компьютер диспетчера Once (п. 7). Поэтому диспетчер A/B переезжает **вместе** с диспетчером Once. Если он переехал один, итоги в базу пишет диспетчер Once по готовому тексту из `experiments/<N>/`.
3. Для экспериментов нужны:
   - репозиторий `once` (п. 6);
   - ключ BigQuery и токен Decima в связке ключей (п. 8);
   - MCP `decima` (п. 10);
   - пакет `atlassian-python-api` из `requirements.txt` (п. 9): без него не работают рендер и `--dry-run` публикации (`add_results/`, `creating_doc/`, `build_page_body.py` в папках экспериментов).

   Скрипты в `experiments/<N>/` берут токен Decima из той же связки ключей.
4. Confluence и Jira — только через встроенный браузер: войти в `getonce.atlassian.net` руками (п. 5). API-токен не работает. Старый токен, зашитый в `creating_doc/` и `add_results/`, не использовать и никуда не копировать; из скриптов публикации запускать только `add_results/add_analysis_to_confluence.py <N> --dry-run`.
5. Запланированные задачи A/B (`702-decima-autoupdate-on*`, `ab-667-desktop-harm-check`) были разовыми и уже отработали: в планировщике их нет, переносить нечего. Их тексты лежат в `reference/scheduled-tasks/` только для справки, **заново не создавать**. Новые задачи A/B создаются на компьютере диспетчера A/B и только по новой просьбе пользователя (п. 11).
6. Проверка:
   - [ ] `/ab-dispatcher` в новой сессии из `~/PycharmProjects/AB_Confluence` читает журнал `~/.claude/dispatcher/ab_board.md` и свои карточки на доске, называет идущие эксперименты;
   - [ ] сессия в `~/PycharmProjects/AB_Confluence` видит память проекта (спросить: «как называем платформы в отчётах?» — Apple / Google);
   - [ ] токен Decima на месте: `security find-generic-password -s decima-api-token >/dev/null && echo ok`; MCP `decima` отвечает на `get_my_capabilities`;
   - [ ] `~/.venvs/once/bin/python -c "import atlassian, google.cloud.bigquery, db_dtypes, scipy, statsmodels, yaml, bs4"` без ошибок;
   - [ ] страница PA открывается во встроенном браузере и читается через `/wiki/api/v2/pages/<id>`.
7. Переезд диспетчера A/B (дополнение к п. 13). Рабочие сессии экспериментов остаются на старом компьютере. Перед переездом:
   - журнал `README.md` каждого идущего эксперимента актуален;
   - нужные отчёты приёмки лежат в `experiments/<N>/checks/`: заметки сессий в `~/Library/Application Support/Claude/side-session-notes/` не переносятся.

   На новом компьютере по каждому эксперименту стартует новая сессия и продолжает по `README.md`.
