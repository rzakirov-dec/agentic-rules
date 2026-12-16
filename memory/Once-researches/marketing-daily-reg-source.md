---
name: marketing-daily-reg-source
description: "Add Reg_SourceGroup (Web/App) filter to Once daily marketing charts (dashboard 24 tab User Acquisition, dataset 7390) — started 2026-11-05"
metadata:
  node_type: memory
  type: project
  originSessionId: 15f37f36-de15-4eec-9a17-af21d443b13d
  modified: 2026-11-05T15:30:40.724Z
---

2026-11-05: after the weekly Reg_SourceGroup rollout, user wants the same filter on the daily marketing charts: dashboard 24 "Once Overview", tab User Acquisition (TAB-S75wNr9HH), 15 line charts 30441–30488 (owner = user), all on dataset 7390 `Once.Marketing_Performance_Daily` (SupersetSandbox, direct MSSQL: `SELECT *, Channel_group FROM Sandbox.dbo.once_Marketing_Performance_Daily`). Table built by `Sandbox.dbo.p_once_Marketing_Performance_Daily_Build` (full refresh from 2023, Sandbox writable on 10.2.11.241; run by a SQL Agent job under login r.zakirov — 06.11 at 05:00, 09:30, 11:00 UTC; msdb closed, schedule known only from dm_exec_procedure_stats / dm_exec_requests). Source text: `adhoc/marketing_daily_kpi/source/`.

User required exactly the weekly logic (two filters: registration platform × purchase platform), so it is Legacy + Cross rows with a Jinja T-SQL adapter (`adapter/daily_adapter.sql.j2`): FS-share cost allocation for CPA/ROAS, acquisition inputs independent of purchase Source, CPL = full budget / completed regs, net guard; time buckets must use Superset's MSSQL grain expressions (week starts Sunday via DATEPART(WEEKDAY)). Mapping as in weekly: regs by Registrations_NP.SourceGroup, costs by Advertising.SourceGroup (Apple/Google → App, Desktop/NULL → Web).

Rolled out 2026-11-05 (workaround: 7390 and charts owned only by account 627): v2 table filled by `p_once_Marketing_Performance_Daily_Build_v2`, called at the end of the production proc; Superset dataset 9447, charts 41314–41328 swapped onto dashboard 24 UA tab + Reg_SourceGroup filter (options 9163). Net = weekly formula, Meta fee added. Test objects deleted 05.11. UA tab filters isolated (17 foreign filters/dividers exclude charts 41314–41328). Acceptance VD0–VD12 complete 05–06.11 (`VALIDATION_REPORT.md`), all passed; VD3 on one run: 102 of 1.39M rows differ, all from v2 reading sources 20–25 min later. v2 adds 24–27 min per run. The 05.11 'incomplete yesterday / weekly job' finding was WRONG: Superset.OLAP.Purchases loads near-real-time (~15 min lag). Don't run heavy validation while the job runs — it slowed the 11:00 run to 104 min. Details: `adhoc/marketing_daily_kpi/README.md`.

**Why:** consistency with the weekly report filter.
**How to apply:** RC copy of proc/table first, prove sum over Reg_SourceGroup = production row for row, then ALTER prod proc + add column + native filter on dashboard 24 with backups. Related: [[weekly-report-reg-sourcegroup]], [[marketing-monthly-kpi]].
