---
name: weekly-report-reg-sourcegroup
description: "Once Weekly Report Reg_SourceGroup filter (adhoc/once_source_web_research) — release path, constraints, status, open decisions"
metadata:
  node_type: memory
  type: project
  originSessionId: 45639ee1-caf4-41ec-9ba8-e5fbccc92579
  modified: 2026-10-27T15:07:02.485Z
---

Task handed to me fully on 2026-10-26 (previous agent was slow, too many iterations/revalidations). Goal: add Reg_SourceGroup (Web/App) filter to Superset dashboard 1403 so registration × purchase platform crosses are visible; with the filter empty every chart must look and compute exactly as in production.

Release path: SQL Agent job `Superset_OLAP_Once_Weekly_Report_Fill` (MSSQL 10.2.11.244 Superset.OLAP) → Airflow DAGs `mssql.superset.olap.<table>` (12:00 UTC, replace, owner a.salikhov) copy tables 1:1 lowercase to `sdg-rc-bi.superset` → DE-maintained `_ss` views restore column case in `sdg-rc-bi-ss` → Superset datasets 8393/8394 (same IDs). User has no BQ write; RC objects (`*_RC`) and RC DAGs (`*_RegSourceGroup_RC`) I may edit/trigger; production DAGs/objects read-only.

User decisions (26.10): КТ0–КТ10 accepted; CPL weekly ×2 fixed; empty filter shows overall CR1/CR2/CPL (Cross Web+App), not N/A; Cross population fraud=0/test=0/Client, no scam filter; backfill 2–3 years; daily: only cohorts over full history, rest 1–2 weeks (prod job ≈30–45 min).

Facts found 27.10: MSSQL server clock is UTC → job starts 11:00 UTC, takes 35–46 min, DAG 12:00 UTC leaves ~15–20 min. `Raw.Presence.Presences_Stat_uDates` keeps only ~6 months (from 2026-04-30); daily archive `dwh.Presence.Presences_BySourceDay` (same as prod DAU via Presences_ByDate) has Once from 2024-12-29, equals raw row-for-row, lags 1–2 days → Cross activity = archive + raw tail, NULL before coverage.

Rollout decision 27.10 (replaces RUNBOOK "rename to _bak" scheme): **parallel v2**. Production tables/procs/DAG/datasets 8393/8394 stay untouched; new MSSQL objects with `_v2` names, own daily job after the main one, DE adds new DAG + `_ss` views at 13:00 UTC, new Superset datasets, then charts of board 1403 are swapped to v2 datasets in place via API script. Rollback = restore saved chart params/dashboard json_metadata via API (+ export zip). Rehearse backup→swap→restore on a fresh copy of 1403 first (JSON round-trip = 0 diffs, screenshots).

Rolled out 2026-10-27 ~15:05 UTC (interim, Legacy + Cross): board 1403 → datasets 9161/9162/9163 whose SQL reads RC BigQuery tables; 39422/39423 (owner Alexandra Beaumont, user can't edit) replaced on 1403 by copies 40076/40077; daily SQL Agent job `Superset_OLAP_Once_Weekly_Report_RegSourceGroup_RC_Fill` 11:30 UTC; RC-DAG moved to 13:00 UTC (seen 2026-11-02). RC objects are now a production source — don't treat them as editable test objects. Next: v2 names, then "Cross-only" (LTV without scam, purchase country from Registrations_NP, ROAS, platform tables). Registration country source of truth = Registrations_NP.Country.

**Why:** the user wants minimal chart rework after the dataset swap and a single final validation report, not many back-and-forth iterations.
**How to apply:** batch validation, report status as done / left / risky; don't redo accepted business audits without reason. Big outputs/exports don't belong in git. See [[superset-browser-automation]].
