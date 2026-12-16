---
name: budget-recommender-prod
description: Once budget recommendation system — productionization + geo-flag layer (June 2026)
metadata: 
  node_type: memory
  type: project
  originSessionId: 980d36b9-18fe-455e-9a77-cb3fdcd633d5
---

The `budget_recommendation_system/` produces a weekly Excel budget report for the **Once** project. As of June 2026 it was prepared for production: the user hands the `deploy/` folder to Data Engineering to run in **Airflow weekly**, pushed to their GitLab.

Key facts:
- **Source table:** `Sandbox.dbo.once_weekly_wow_finance_v2_tbl` (MSSQL). The dev CSV is exactly `SELECT * FROM` that table. Needs VPN — cannot be queried from this environment.
- **"SS" in team feedback = Superset** dashboard on the same tables.
- **Config is env-driven** (`production/config.py`): `ONCE_REQUIRE_DB` (fail-hard in prod), `ONCE_STATE_BACKEND` (json dev / mssql prod), `ONCE_TARGET_WEEK`, `ONCE_DATA_LAG_WEEKS`, `ONCE_DATA_TABLE`.
- **Flip-detection state** is pluggable (`production/state.py`): prod uses MSSQL table `Sandbox.dbo.once_budget_l2_state` (DDL in `deploy/sql/`), idempotent MERGE.
- **Output delivery:** new Google Sheet per week into a Drive folder (DE-owned publish step; generator stays delivery-agnostic).

Analytical model: L2 (Channel×Platform, 8W rolling, decisions) → L1 (country ranking within SCALE, 4W) → **geo-flags** (`run_geo_flags`, country-level review flags for ALL channels, reliability-gated, ρ≈0.38 so labeled review-only not commands) → alerts. Decisions run on 8W; 4W + current shown for context with a divergence guardrail.

The W21 feedback (themes 1-5) is implemented. `CPA_4W`/`EROI_4W` columns in `df_weekly` are misleadingly named — they are **8W rolling** (rolling_nw always suffixes `_4W`); genuine 4W is in `*_true4w`. See [[once-budget-cpa-naming]] if created.
