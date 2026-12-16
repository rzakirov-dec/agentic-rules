---
name: weekly-rates-autorefresh-rc-apply
description: Проверить первый штатный прогон автопересчёта ставок в RC-job и при чистом журнале включить режим apply
---

Контекст. Проект /Users/lmao/PycharmProjects/Once_researches, задача adhoc/once_source_web_research/tasks/24_rates_change_autorefresh (прочитай PLAN.md). Once Weekly Report: SQL Agent job Superset_OLAP_Once_Weekly_Report_RegSourceGroup_RC_Fill (MSSQL 10.2.11.244, стартует в 11:30 UTC, обычно заканчивается около 12:15 UTC). 10.11.2026 в его шаг 4 встроен расчёт окна пересчёта по отпечаткам ставок комиссий и налогов в режиме dry_run (процедура Superset.OLAP.Once_Weekly_Report_RatesRefresh_Window, журнал Superset.OLAP.Once_Weekly_Report_RatesRefresh_Log). Пользователь согласовал: после первого штатного прогона проверить журнал и, если всё чисто, переключить шаг 4 в режим apply.

Подключение к MSSQL — как в скриптах задачи (os.environ["ONCE_DB_SERVER"]="10.2.11.244"; sys.path к adhoc/once_source_web_research/tasks/20_release; from common import mssql, rows). Только чтение, кроме одного действия в п. 3. Пароли и секреты не выводить.

Сделай:
1. Проверь историю job'а за 2026-11-11 в msdb.dbo.sysjobhistory (job выше): шаг 0 (итог) и шаги 1–9 — run_status = 1 (успех). Если job ещё не закончился или что-то упало — ничего не переключай, сообщи что видишь.
2. Запусти `python3 switch_rc_step4_mode.py check` в папке задачи. Ожидается: current mode = dry_run; в журнале есть запись от 2026-11-11 с Executor = 'Superset_OLAP_Once_Weekly_Report_RegSourceGroup_RC_Fill', Mode = 'dry_run', Status = 'dry_run', DirtyMonths и SkippedMonths пустые, WindowFrom = RecentFrom = 2026-10-26, ProposedFrom = 2026-10-26. Дополнительно проверь, что таблица Superset.OLAP.Once_Weekly_Report_Purchases_RegSourceGroup_RC содержит недели 2026-10-26 и 2026-11-02 с LoadDate от 2026-11-11 (шаг 4 пересчитал штатное окно).
3. Только если п. 1 и п. 2 полностью соответствуют ожиданиям — запусти `python3 switch_rc_step4_mode.py apply` и затем `python3 switch_rc_step4_mode.py check` (должно быть current mode: apply). Если ProposedFrom раньше RecentFrom или DirtyMonths не пустые (значит, ставки менялись) — НЕ переключай, а опиши, какие месяцы изменились.
4. Допиши в PLAN.md в пункт 3 порядка внедрения строку с датой: результат проверки и переключён ли режим. Обнови файл памяти /Users/lmao/.claude/projects/-Users-lmao-PycharmProjects-Once-researches/memory/commission-rates-dim.md (фраза про dry_run → текущий режим).

Отчёт пользователю — на русском, коротко: статус job'а, запись журнала, переключён ли режим apply (или почему нет), откат — `python3 switch_rc_step4_mode.py dry_run`. Ничего не коммить.