---
name: marketing-monthly-kpi
description: "Once Marketing KPI Report (monthly): Sandbox proc on Dragon → table → Superset 7767 / dashboard 1630; edits planned 27.10"
metadata:
  node_type: memory
  type: project
  originSessionId: 15f37f36-de15-4eec-9a17-af21d443b13d
  modified: 2026-10-27T13:49:42.190Z
---

Started 2026-10-27 (forked from the weekly Reg_SourceGroup work): user wants edits to the monthly marketing KPI report, done in Dragon Sandbox.
Chain: `Sandbox.dbo.p_once_Marketing_Performance_Monthly_Build` (Sandbox is writable only on 10.2.11.241 = dragon.rc; on .244 it is a READ_ONLY AG replica, while Superset.OLAP is primary on .244) → `Sandbox.dbo.once_Marketing_Performance_Monthly` → Superset dataset 7767 (SupersetSandbox DB, direct MSSQL, no BQ/DE) → chart 33307 on dashboard 1630. Runs Mondays 06:00 UTC (costs loader 06:00:00, build 06:00:08, ~14 min).
27.10: monthly costs loader switched to the new Google Sheet (only @GoogleFileId); sheets must be shared with gdrive@gdrive-175108.iam.gserviceaccount.com. Reg_SourceGroup + Prev fix started 06.11 after weekly rollout: acceptance contract `adhoc/marketing_monthly_kpi/VALIDATION.md` (VM0–VM12; D2 Client, D5 add Meta fee, D8 v2 architecture confirmed 06.11; D5a Meta fee base pending marketing answer on Mon 2026-11-09 — monthly costs sheet has no country, weekly sheet does), baseline snapshot in `baseline/`. Trap: dataset 7767 lacks Prev_Revenue in metadata but metric 'Revenue Diff, %' uses it via SQL. Chart 33396 (Sergei Levin, no dashboard) also reads 7767.
06.11: RC built and accepted (VM0–VM10 pass, VALIDATION_REPORT.md); Prev computed in the dataset adapter by shifting previous-month rows; Cross CR2 uses Buyers_* per purchase-platform set. Test objects: Sandbox *_RC / *_PRODCOPY, Superset dataset 9464, chart 41402, dashboard 2093. Chart 33307 and dashboard 1630 are owned by account 1030 (in-place datasource switch possible); dataset 7767 by 627. Rollout waits for D5a and user permission.
Analysis notes: `adhoc/marketing_monthly_kpi/README.md`.

**Why:** same metric family as the weekly report; same reg-vs-purchase source mixing problem.
**How to apply:** study read-only first; ask before editing Sandbox objects that feed dashboard 1630. Related: [[weekly-report-reg-sourcegroup]].

11.11.2026: Meta fee decided OUT for monthly (D5). Rolled out: v2 proc chained at end of prod proc, dataset 9579, chart 33307 switched in place, Reg_SourceGroup filter on 1630. VM11 passed 16.11 (~29 min). Manual recalc = refresh_costs.py load/build; stage dictionary has its own loader (reload it first if marketers edit Dim). Test objects deleted 16.11 — task closed. KB page: Once_Analytics_Knowledge/projects/marketing_monthly_kpi.md.
