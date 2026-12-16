---
name: Precompute Dashboard Architecture Decisions
description: Key architecture decisions for precompute dashboard flow — storage, cron, table separation, auto_calculations_v2 coexistence
type: project
---

Precompute dashboard stores cumulative + daily timeseries in `ab_test_dashboard_results` (SQLite + BQ). Last cumulative slice also written to `ab_test_results` for Results tab and user exports.

**Why:** Dashboard tab needs timeseries (days × metrics × groups × slices), Results tab needs final snapshot. Two tables serve different purposes — `ab_test_dashboard_results` for Dashboard, `ab_test_results` for Results + manual BQ exports.

**How to apply:**
- `auto_calculations_v2` stays as-is (variant A) — safety net, writes to `ab_test_results` independently
- Precompute dashboard is additive, runs on separate off-peak cron (3:00 UTC), separate lockfile
- No priority broker needed — off-peak avoids conflicts with live user calculations
- DELETE + INSERT per experiment (no MERGE), empty results = keep previous data
- Prepared flow remains as live fallback + for dynamic filters beyond configured slices
- Future: unified experiment CRUD where user switches between precomputed (fixed slices) and live (full dynamic filters)
