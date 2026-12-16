---
name: decima-local-api-bq-credentials
description: Local Decima API and pytest (any worktree) find the real service-account.json via hard-coded paths and write to prod BQ — block network / stub BQ clients
metadata:
  node_type: memory
  type: project
  originSessionId: 5305ee7c-391c-4b69-8ed1-b5b4aeba3aa9
  modified: 2026-11-17T13:44:20.218Z
---

`ab_test_utils/bigquery_connection.py::_detect_credentials_path` falls back to hard-coded paths, including the main working folder's `service-account.json`, so withholding `GOOGLE_APPLICATION_CREDENTIALS` does not stop a locally started API from reaching BigQuery. Endpoints like `edit-payload` and `editor-metrics-metadata` call BigQuery synchronously in the API process.

**Why:** found 2026-11-17 while load-testing Analysis Runtime Isolation Iteration 5; only the proxy-to-closed-port isolation kept the local server off BigQuery.

**How to apply:** start local API servers through `backend_api/scripts/load_test_api_runtime.py` (sitecustomize guard refuses non-loopback sockets) or replicate that guard; never rely on missing env credentials. Local DB copy lives in the worktree's gitignored `data/experiments/`. Related: [[decima-prod-change-timing]].

**Incident 2026-11-22:** column-versioning PR-A1 tests (`test_legacy_adapters_columns.py`, strict BQ hook not stubbed) went through `ColumnManager()` and INSERTed 2 test rows into prod `ab_once.query_columns` (Once/revenue overriding All/revenue in the SQL generator, Eva/users). Dispatcher deleted them with owner approval ~21:40 UTC. Any worker touching BQ-writing code must stub `_get_column_manager`/`bigquery.Client` in conftest so unstubbed creation fails, before running tests.

**Incident found 2026-11-25:** M2a MCP create tests run 2026-11-19 (before the guard) left 10 rows `mcp_path_*` (fake projects `P<hex>`, owners `path-<hex>@getonce.com`) in prod `ab_once.ab_experiments` (462 rows total). Removal needs owner approval; the M2a release stop check (`check_bigquery_only_experiments.py`) flags them.
Mechanism (found 2026-11-25): any test that starts the API with `with TestClient(app)` runs startup, which calls `trigger_experiment_sync_worker()` (`app/main.py`) and drains every `pending` row of `experiment_sync_jobs` in the shared session store in-process. Tests that queue jobs without triggering (MCP creates) must delete their jobs at teardown (`local_only` fixture, commit `a05525333`). The session guard (`ab_test_utils/tests/bigquery_guard.py`) now blocks and reports such attempts at teardown.
