---
name: mssql-odbc-openssl
description: "MSSQL via pyodbc fails \"OpenSSL library could not be loaded\" after brew openssl@4 upgrade (03.12.2026) — use DYLD_LIBRARY_PATH to openssl@3"
metadata:
  node_type: memory
  type: reference
  originSessionId: 45639ee1-caf4-41ec-9ba8-e5fbccc92579
  modified: 2026-12-03T15:05:43.079Z
---

ODBC Driver 17 (`/opt/homebrew/lib/libmsodbcsql.17.dylib`) dlopens libssl from `/opt/homebrew/opt/openssl/lib/`. On 03.12.2026 Homebrew repointed `openssl` → openssl@4, and every new pyodbc connection fails with `SSL Provider: [OpenSSL library could not be loaded…]` (port 1433 still open, so it looks like a network issue but is not). Fix per process, no system change: `DYLD_LIBRARY_PATH=/opt/homebrew/opt/openssl@3/lib`. A long run started before the break hangs silently: `common.mssql()` retries connects with sleeps, so jobs never error out — check `lsof -p <pid> -i` for live sockets.

Related: [[weekly-report-reg-sourcegroup]].
