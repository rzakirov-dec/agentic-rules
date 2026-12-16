---
name: mssql-annals-lineage
description: How Once backend/front events flow through MSSQL (10.2.11.241) into metric tables; read-only access rules
metadata:
  node_type: memory
  type: reference
  originSessionId: 08e4b2c4-d633-4c52-b553-f4cfecc54699
  modified: 2026-10-28T12:25:48.268Z
---

MSSQL 10.2.11.241 (VPN, creds in pythonProject/AB_Once/.env). User asked to go **read-only only** (2026-10-28): use `adhoc/event_catalog_gaps/mssql_ro.py` (SELECT/WITH guard, READ UNCOMMITTED, rollback); the login has no INSERT anyway. Readable DBs: Raw, Dwh, Mart, sandbox, Superset, ML, Dialogs; Etl/StatDB/ExportDB/LogDB/DBA are denied.

- Once events = realm `uDates`: `Raw.Annals.Events_Stat_uDates` (+ `EventsValues*`, `Events_command_annals_cutted_add_Stat_uDates` for front). Mixed with Eva — filter via `Superset.OLAP.Registrations_NP.[Project]='Once'`. Hot table keeps only ~4 days; long history is BQ only.
- Labels via `Annals.DimLabel`. Per-label views `Raw.Annals.Annals_Events_<label>_Stat_uDates` → `Raw.Norm.Stat_uDates_Annals_Annals_Events_*` normalizer → intermediate table → `Raw.Accounting.Purchases/Operations` → `Superset.OLAP.*`. `*_Thread*` procs are just routers.
- Front funnels for Once: `Common.DimFunnelEventType` / `DimFunnelEvent` (RPID 28 / IsOnce).
- In BQ `annals_event_np`, some Once labels (automation.like.sent, dialogs.messages.attributed..locals, commission.multichat.operators.added) have a service reg_regid and NULL project, so `reg_project_nm='Once'` drops them.

Related: [[event-catalog-gaps]], [[weekly-report-reg-sourcegroup]].
