---
name: weekly-rates-autorefresh-rc-first-apply-check
description: Проверить первый штатный прогон RC-job с автопересчётом ставок в режиме apply (только чтение)
---

Контекст. Проект /Users/lmao/PycharmProjects/Once_researches, задача adhoc/once_source_web_research/tasks/24_rates_change_autorefresh (прочитай PLAN.md). Once Weekly Report: SQL Agent job Superset_OLAP_Once_Weekly_Report_RegSourceGroup_RC_Fill (MSSQL 10.2.11.244, стартует в 11:30 UTC, обычно заканчивается около 12:10–12:15 UTC). 16.11.2026 шаг 4 этого job'а переключён из dry_run в режим apply: процедура Superset.OLAP.Once_Weekly_Report_RatesRefresh_Window считает помесячные отпечатки ставок комиссий и налогов, при изменениях расширяет окно пересчёта покупок, после пересчёта Superset.OLAP.Once_Weekly_Report_RatesRefresh_Commit фиксирует отпечатки. 17.11 — первый штатный прогон в apply.

Подключение к MSSQL — как в скриптах задачи (os.environ["ONCE_DB_SERVER"]="10.2.11.244"; sys.path к adhoc/once_source_web_research/tasks/20_release; from common import mssql, rows). ТОЛЬКО ЧТЕНИЕ: ничего не менять в базе и в job'е, не запускать switch_rc_step4_mode.py ни в каком режиме, кроме check. Пароли и секреты не выводить.

Проверь:
1. msdb.dbo.sysjobhistory за 2026-11-17 для job'а выше: итог (step 0) и шаги 1–9 — run_status = 1; длительность шага 4 (обычно 2,5–4 мин). Если job ещё идёт или упал — опиши и закончи.
2. `python3 switch_rc_step4_mode.py check` в папке задачи: current mode = apply.
3. Запись Superset.OLAP.Once_Weekly_Report_RatesRefresh_Log за 17.11 с Layer = 'RC' и Executor = 'Superset_OLAP_Once_Weekly_Report_RegSourceGroup_RC_Fill'. Ожидание: Mode = 'apply', Status = 'committed', CommittedAt заполнен, DirtyMonths и SkippedMonths пустые, WindowFrom = RecentFrom = ProposedFrom = 2026-11-02, Extended = 0. Если DirtyMonths не пустые — это значит, что ставки менялись: проверь, что окно расширено до понедельника недели с 1-м числом этого месяца, и опиши, какие строки ставок изменились (LoadDate в Superset.OLAP.Once_Weekly_Report_Dim_CommissionRates / Dim_TaxRates).
4. В Superset.OLAP.Once_Weekly_Report_RatesState для Layer = 'RC' — 35 месяцев (2024-01…2026-11), AppliedLogId у всех = 14 (init), если ставки не менялись.
5. В Superset.OLAP.Once_Weekly_Report_Purchases_RegSourceGroup_RC недели с StartDate ≥ WindowFrom имеют LoadDate от 17.11.

Допиши в PLAN.md в пункт 3 порядка внедрения строку с датой 17.11 и результатом. Отчёт пользователю — на русском, коротко: статус job'а, запись журнала (режим, статус, окно), всё ли как ожидалось; если нет — что не так и что предлагаешь (откат: `python3 switch_rc_step4_mode.py dry_run` запускает пользователь или интерактивная сессия). Ничего не коммить.