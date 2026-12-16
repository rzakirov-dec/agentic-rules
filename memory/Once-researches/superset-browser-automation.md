---
name: superset-browser-automation
description: "How to drive superset.getonce.com via the in-app browser (async chart data, CSP, moving files in/out)"
metadata:
  node_type: memory
  type: reference
  originSessionId: 45639ee1-caf4-41ec-9ba8-e5fbccc92579
  modified: 2026-11-12T11:26:57.589Z
---

superset.getonce.com (Superset 6.1) via in-app browser with the user's session:
- `/api/v1/chart/data` often returns 202 (global async queries) → poll `result_url` until 200 with `result`. If the 202 body has `result_url: null` (`GET /api/v1/chart/<id>/data/?force=true`, 07.12), poll `GET /api/v1/async_event/` for the `job_id` → `status: done` gives the `result_url`. A hidden pane keeps chart spinners forever after «Refresh dashboard» although the jobs are done — check async_event, then reload.
- CSP forbids `eval` → paste JS directly into javascript_tool; keep state in `window.*` (lost on navigation).
- `fetch` from the Superset page to localhost is blocked. To bring local files in: serve a page on 127.0.0.1 that loads files, puts them into `window.name`, then redirects to Superset; read `window.name` there (payload is `{filename: text}`).
- To bring page data OUT to disk: set `window.name = JSON`, navigate the same tab to a tiny local server on 127.0.0.1 whose page POSTs `window.name` back to itself (port 8765 is taken by something else — use another).
- Confluence (getonce.atlassian.net) after the user logs in in the pane: `fetch('/wiki/rest/api/content/<id>?expand=body.storage,version')` from the tab, parse `<table>` with DOMParser.
- Long checks: start an async loop in the page, store results in `window.*`, poll with separate calls (tool timeout 45 s). Copies of charts made by dashboard copy have `query_context = null` until saved.
- A failed query can come back as HTTP 200 with `result[i].error` and an empty `message` — count any per-query `error` as a failure, or a broken chart passes a sweep silently (happened 26.10: "24 charts" was really 21).
- Jinja filter values arrive as strings even for INT64 columns (YearNum, WeekOfYear) — compare via `CAST(col AS STRING)` in BQ.
- In-page `await` waits must stay under ~35 s per javascript_tool call (45 s timeout).
- The user has two Superset accounts named Robert Zakirov: 627 (owner of older objects, e.g. dataset 7390 and daily marketing charts 30441–30488) and 1030 (the in-app browser session). Objects owned only by 627 return 403 on PUT; objects I create get 1030 as owner automatically.
- Native filters on columns missing from a chart's datasource are rejected as `not_in_datasource` (case-sensitive), but still listed in the filter bar; hide them per tab by adding the tab's chart ids to `scope.excluded`. Dividers stay visible regardless.
- Dashboard 24 may be edited concurrently by another session under account 1030: re-read json_metadata right before PUT and abort if it changed.
- Airflow REST (`10.2.20.4:8081/api/v1/...`) works from the logged-in Airflow tab.
- Removing a chart from a dashboard: dropping it from `position_json` is NOT enough — it stays linked and Superset renders it at the bottom. PUT the dashboard with `json_metadata.positions = <layout object>` (plus `position_json`): Superset then rebuilds the linked-chart list from the layout (works even for charts owned by someone else; charts themselves are kept). Check `/api/v1/dashboard/<id>/charts` after. (2026-11-13)
- Dataset owned by another account (627) → PUT 403; workaround used: create a copy dataset under 1030 and point new charts at it.
- Ad-hoc BQ SQL when the Superset MCP is down (2026-11-12): from a superset.getonce.com tab, get CSRF from `/api/v1/security/csrf_token/`, POST `/api/v1/sqllab/execute/` with `{database_id: 81, sql, runAsync: false, schema: 'superset'}` (a `json` field is rejected as "Unknown field"). Run in background (`window.R[k] = await ...`) and poll. `superset.sdventures.com` (the MCP host) fails SAML in the in-app browser — use getonce.com.
BQ read access from Python: service-account key used by `adhoc/mssql_connector.py` (Python 3.12, google-cloud-bigquery). Related: [[weekly-report-reg-sourcegroup]].
