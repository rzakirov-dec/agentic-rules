---
name: event-catalog-gaps
description: "Once undocumented front/back events task — compare BQ event tables vs Confluence PA catalogs, prioritized sheet for devs/QA"
metadata:
  node_type: memory
  type: project
  originSessionId: 08e4b2c4-d633-4c52-b553-f4cfecc54699
  modified: 2026-10-28T09:22:50.577Z
---

Started 2026-10-28. Goal: one table of front (`sdg-rc-bi-ss.superset.olap_events_command_cutted_add_np`, key `eventtype`) and back (`sdg-rc-vanguard.emart.annals_event_np`, key `label`, partition `event_dt_part`) events that are missing or thin in Confluence PA pages 237120146 (back) / 237348669 (front), ranked by importance, sent to devs/QA to fill. Plan and preliminary gap live in `adhoc/event_catalog_gaps/`.

**Why:** the back catalog covers ~1/3 of active labels; KPI-feeding events (credits debited, payments, subscriptions) are undocumented.

**How to apply:** decisions 2026-10-28: Once only (Winksy is inside Once), drop technical noise, deliver CSVs (user uploads to Google Sheets), partial docs as a separate block, back 90d / front since 2026-08-20. Tables built by `build_table.py` into `outputs/` (A undocumented, B partial, C documented-absent, excluded noise); next step is the devs filling them, then syncing back to Confluence/docs. annals_event_np history starts 2026-10-04. BQ works via the DECIMA_AB_Dashboard service-account key; the pythonProject key returns invalid JWT. See [[superset-browser-automation]] for getting Confluence data out of the browser. KPI links were verified against MSSQL procedure code on 2026-10-28 (`mssql_usage.py`, column «Используется в MSSQL»), see [[mssql-annals-lineage]]. Do not commit this work to `user-segmentation-production` — it is a separate project; where to commit is still open.

Hand-off sheet (2026-10-28): https://docs.google.com/spreadsheets/d/1IFlmnFpY0U8qsjT_wy_kjIDgZx8LswZAyyvfY_C2qOc — tabs «Как заполнять», A/B/C, «Исключённый шум», «Источники данных»; written via the Google Sheets connector (service-account write was blocked by auto-mode). The user's own Sheet1 with Table1 (backend/frontend, Once/Winsky dropdowns) must be left alone.
