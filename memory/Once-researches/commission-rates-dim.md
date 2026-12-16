---
name: commission-rates-dim
description: "Store commission rates for Once Weekly Report — tables, finance source (ER_wo_VAT), Oct 2026 finance rates, Nov placeholder"
metadata:
  node_type: memory
  type: project
  originSessionId: 45639ee1-caf4-41ec-9ba8-e5fbccc92579
  modified: 2026-11-11T12:46:31.322Z
---

Weekly Report reads `Superset.OLAP.Once_Weekly_Report_Dim_CommissionRates` (Platform Apple/Google/Web, monthly ValidFrom..ValidTo); `Sandbox.dbo.dim_CommissionRates` is also the user's own table (not finance's); it feeds Sandbox weekly/marketing procs (e.g. p_once_Marketing_Performance_Monthly_Build). Keep both in sync. Procs LEFT JOIN with `COALESCE(CommissionRate,0)` — a missing month silently gives zero commission and inflated Revenue Net (purchase-date joins hit on day 1, week-start joins from the first week starting in the month).

Writable endpoints differ per database: Superset → 10.2.11.244 (`STA-STAT-002\DRAGON`), Sandbox → 10.2.11.241 (`STA-SC1STAT-001\SQLSTAT0`); each is a read-only replica on the other server (error 3906). `run_mssql_queries.connect` defaults to .241.

2026-11-01: user approved November 2026 = October (Apple 0.320, Google 0.252, Web 0.102), inserted into both tables with Comment "temporary: copy of 2026-10, pending finance rates" (`tasks/21_commission_rates_202611_placeholder`, `--table superset|sandbox`, rollback*.sql in its outputs). Finance should provide real rates by Mon 2026-11-09; then replace the placeholder with them.

Finance source: pivot by month × Store with columns SUM of VAT, Revenue after VAT, LOSS, ER_wo_VAT. The rate = **ER_wo_VAT** (LOSS / Revenue after VAT, commission without VAT — VAT is applied separately via TaxRate, so never use a with-VAT rate). Mapping apple → Apple, google → Google, cards → Web; apm ignored. Since Aug 2026 rates are stored rounded to 0.1% as shown in the pivot (Jul had 4 decimals).

2026-11-06: user approved finance October 2026 = Apple 0.322, Google 0.252, Web 0.116 (October had been a copy of September 0.320/0.252/0.102); November placeholder set to the same values. Updated in both tables (`tasks/22_commission_rates_202610_finance/update_commission_rates.py --table superset|sandbox [--apply]`, rollback*.sql in outputs). Superset on .241 is an async replica: re-read a few seconds after writing on .244.

Changing rates does NOT reach old weeks by itself: calendar Revenue_Net is stored at write time in `Once_Weekly_Report_Purchases` (prod, two AttributionModes per purchase — Registration Source rows carry purchase-platform commission) and `..._Purchases_RegSourceGroup_RC`; daily jobs rewrite only the last week (prod) / last two full weeks (RC); cohorts are full-history. Charts/WoW copy Net from those tables. 2026-11-10: one-off backfill 28.09–08.11 with the user's go (`tasks/23_commission_backfill_202610`: same procs/order as job steps prod 7–9, RC 2–4, 6–9, ~19 min, before the 13:00 RC DAG), verified exact. Fix in progress (`tasks/24_rates_change_autorefresh/PLAN.md`): per-month rates fingerprint (Superset.OLAP.Once_Weekly_Report_RatesState / _RatesRefresh_Log / _Window / _Commit). 2026-11-10: RC state initialized, RC job step 4 runs the window in dry_run (log only, falls back to the standard window on error); 2026-11-11: first scheduled run clean (log 17: no dirty/skipped months, window = standard 2026-10-26, job all steps OK), but step 4 is STILL dry_run — the scheduled auto-switch to apply was blocked by permissions; switch manually with `switch_rc_step4_mode.py apply` (rollback `... dry_run`). Prod job is owned by a.salikhov — its step can't be changed by the user alone.

**Why:** finance publishes rates with a lag; the report must not run a month with zero commission.
**How to apply:** at the start of each month check the max ValidTo; when finance rates land, overwrite placeholder rows and rebuild affected weeks only with the user's go. See [[weekly-report-reg-sourcegroup]].

2026-12-07: user approved finance November 2026 = Apple 0.308, Google 0.247, Web 0.120; December placeholder = same (Comment "temporary: copy of 2026-11, pending finance rates"). Both tables (`tasks/25_commission_rates_202611_finance/update_commission_rates.py --table superset|sandbox [--apply]`, rollback*.sql in outputs). December rows had been missing until then (month-start check skipped); prod/RC weekly jobs run ~11:35 UTC and write week 30.11–06.12 only on 07.12, so weekly was not hit; monthly (07.12 06:00) was. RC step 4 is in apply mode since mid-Nov and re-runs dirty months itself; prod Nov weeks need a manual backfill (task 23 pattern). MSSQL needs DYLD_LIBRARY_PATH=/opt/homebrew/opt/openssl@3/lib (see [[mssql-odbc-openssl]]).

2026-12-07 outcome: first real RC autorefresh (RatesRefresh_Log 43: dirty 2026-11,2026-12, WindowFrom 2026-10-26, committed) — Cross rows exact. Legacy rows of 1403 (default view) are copied from PROD `Once_Weekly_Report_Purchases`, so RC autorefresh does not cover them: after any rate change run prod `Purchases_Fill @DateFrom, @DateTo, @Reload=1` for changed weeks (with the user's go; done 07.12 for 26.10–29.11, 145 s), then the scheduled jobs carry it into Legacy. Legacy tables contain Country='Total' rows (sum without filter = 2×). Scripts: `tasks/26_commission_autorefresh_202611`.
