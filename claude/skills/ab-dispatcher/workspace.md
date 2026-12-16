# Рабочее место диспетчера A/B: папка, доступы, второй компьютер

Справка к [SKILL.md](SKILL.md). Пишется для нового компьютера: что должно лежать на диске и к чему должен быть доступ, чтобы диспетчер A/B и сессии экспериментов работали так же, как на ноутбуке. В этом файле секретов нет: только где они лежат. В самой папке `AB_Confluence` они есть — см. «Старый токен Confluence».

## Папка `~/PycharmProjects/AB_Confluence`

Не git. Около 1 ГБ, почти всё — `experiments/`. Переносится копированием ([SETUP.md](../../../SETUP.md), п. 7 и 15). Править её в каждый момент может только один компьютер — тот, где живёт диспетчер A/B.

| Путь | Что | Кто правит |
|---|---|---|
| `experiments/<N>/` | Папка эксперимента: `README.md` (журнал эксперимента), `<N>.yaml` (дизайн), `design_for_confluence.md/.html`, `prepare_decima.py`, `decima_payload.json`, `api_validation.json`, SQL, `checks/`, анализ `analysis_for_confluence.md`, `slack_summary.md` | только сессия этого эксперимента |
| `experiments/TEMPLATE.yaml`, `YAML_GUIDE.md`, `CHEATSHEET.md` | Шаблон и справка по YAML дизайна | отдельной задачей |
| `creating_doc/` | `DESIGN_FORMAT.md` (формат страницы дизайна, образец 684), `markdown_helpers.py`. `create_experiment_page.py` — старый публикатор (интерактивное меню создаёт страницы в Confluence): не запускать, из него только импортируются константы и `set_page_full_width` | отдельной задачей |
| `add_results/` | `add_analysis_to_confluence.py <N> --dry-run` — рендер отчёта для страницы PA (этап «Публикация» в [SKILL.md](SKILL.md)). Сама публикация — через встроенный браузер, не скриптом | отдельной задачей |
| `analysis_agent/` | Правила анализа: `ANALYSIS_RULES.md`, `DECISION_FRAMEWORK.md`, `QA_CHECKLIST.md`, шаблоны Confluence и Slack | отдельной задачей |
| `Experiment_analysing_rules.md` | Старая общая инструкция анализа; приоритет правил — в памяти проекта (`analysis-rules-priority.md`) | — |
| `analysis_agent/BQ_RESULTS_CONTRACT.md` | Контракт результатов BQ, на него ссылается [SKILL.md](SKILL.md) | отдельной задачей |
| `YAML_QUICKSTART.md` | Короткая справка по YAML дизайна | — |
| `metric_catalog/`, `metrics_dictionary.csv` | Каталог метрик и колонок DECIMA, словарь метрик | отдельной задачей |
| `analytics_requirements_rules/` | Черновик правил раздела «Аналитика» в ТЗ и чек-лист приёмки (15.12.2026, не утверждён) | по решению пользователя |
| `mde_planning/`, `adhoc_pipeline/`, `tmp/` | Вспомогательное | — |

Скрипты в `experiments/<N>/` содержат абсолютные пути `/Users/lmao/PycharmProjects/...`. На компьютере с тем же именем пользователя они работают без правок. Исключения, в том числе:

- не переносится: `experiments/680/prepare_decima.py` читает файл из `~/Downloads`, `experiments/600/web_reeval/an_srm_locate.py` — из временной папки сессии;
- нужен `Once_researches` (SETUP, п. 7): `664/deepen_early_risk.py`, `644/historical_comparison/analyze.py`;
- нужен MSSQL под VPN и `.env` (SETUP, п. 8): `664/check_moto_early_risk.py`, скрипты 621, 645, 627, 571, 540.

Интерпретатор: в подсказках запуска (docstring 664, 692, 694, 702, 704; тексты `reference/scheduled-tasks/702-*`) и в `621/build_mssql_balance_inputs.py` зашит `/opt/anaconda3/bin/python3`. На новом компьютере anaconda нет: запускать через `python3` из `~/.venvs/once` (SETUP, п. 9).

### Старый токен Confluence

В `creating_doc/create_experiment_page.py`, `add_results/add_experiment_results.py` и `add_results/add_image_to_confluence.py` зашит старый API-токен Confluence. По памяти проекта он не работает (403). Его не использовать, никуда не копировать и не цитировать; из скриптов запускать только `add_results/add_analysis_to_confluence.py <N> --dry-run`; `create_experiment_page.py`, `add_experiment_results.py` и `add_image_to_confluence.py` не запускать. Токен лучше отозвать в Atlassian и убрать из кода — это решение пользователя.

## Внешние зависимости папки

| Что | Где | Зачем |
|---|---|---|
| Репозиторий `once` | `~/PycharmProjects/once` (SETUP, п. 6) | `AB_Lab/DECIMA_AB_Dashboard/ab_test_utils`, описание Programmatic Experiment API (`nextjs_migration/docs/PROGRAMMATIC_EXPERIMENT_API_README.md`) |
| Ключ BigQuery | `~/PycharmProjects/once/AB_Lab/DECIMA_AB_Dashboard/service-account.json` (SETUP, п. 8) | все SQL-проверки и расчёты в `experiments/` |
| База знаний | `~/PycharmProjects/Once_Analytics_Knowledge` (SETUP, п. 7) | процесс A/B, ловушки DECIMA и BQ, реестр экспериментов, карточки |
| Python | `~/.venvs/once` (SETUP, п. 9) | `pandas`, `google-cloud-bigquery`, `db-dtypes`, `scipy`, `statsmodels`, `PyYAML`, `beautifulsoup4`, `matplotlib`, `atlassian-python-api` (рендер и `--dry-run` публикации); `jsonschema` — только старый 645 |
| `Once_researches` | `~/PycharmProjects/Once_researches` (SETUP, п. 7) | отдельные скрипты 664 |

## Доступы

| Куда | Как | Проверка |
|---|---|---|
| DECIMA, MCP | MCP `decima` с `headersHelper` (SETUP, п. 10); токен в связке ключей, сервис `decima-api-token` | `get_my_capabilities`: проекты Once и права на создание, правку, пересчёт и жизненный цикл своих экспериментов |
| DECIMA, Programmatic API | `validate_api.py` в папке эксперимента читает тот же токен из связки ключей (`security find-generic-password -s decima-api-token`); токен не выводить и не писать в файлы | `security find-generic-password -s decima-api-token >/dev/null && echo ok`. Validate уже созданного эксперимента не годится для проверки: он находит дубль имени и выходит с ошибкой |
| Confluence (SPEC, PA) и Jira | Только через встроенный браузер приложения Claude: вход в `getonce.atlassian.net` руками, затем REST-запросы со страницы (same-origin). API-токен не работает | открыть страницу PA и прочитать её через `/wiki/api/v2/pages/<id>` |
| Slack | Коннектор аккаунта Claude, появляется сам | прочитать любой тред `#np_deployment_live` |
| BigQuery | Ключ выше; только SELECT, узкие окна: широкий скан фронт-событий стоит 15–100 ГБ | `SELECT 1` |
| MSSQL | Только чтение, под VPN (SETUP, п. 1 и 8) | — |

## Что не переносится

- **Заметки приёмки** (`~/Library/Application Support/Claude/side-session-notes/<папка сессии>/`) — локальны и привязаны к сессии-диспетчеру. На новом компьютере у нового диспетчера своя папка. Нужные отчёты приёмщиков сначала копируются в `experiments/<N>/checks/`.
- **Запланированные задачи A/B** (`702-decima-autoupdate-on*`, `ab-667-desktop-harm-check`) — разовые и уже отработали, переносить нечего; тексты в `reference/scheduled-tasks/` только для справки, заново не создавать (SETUP, п. 15).
- **Рабочие сессии экспериментов** остаются на старом компьютере: сессия-диспетчер видит только сессии своего компьютера. Перед переездом у каждой идущей сессии журнал `README.md` эксперимента должен быть актуален. На новом компьютере по каждому эксперименту стартует новая сессия: она читает `README.md` и продолжает с последнего шага.
- **Вход во встроенный браузер** (Atlassian) — руками на каждом компьютере.
