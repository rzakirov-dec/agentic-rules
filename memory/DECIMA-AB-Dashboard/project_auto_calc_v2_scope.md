---
name: auto_calculations_v2 scope and flow
description: auto_calculations_v2 only processes creation_flow='precalculation' experiments, not prepared flow experiments
type: project
---

`auto_calculations_v2` (cron every 5 min) ONLY processes experiments with `creation_flow = 'precalculation'` in `ab_experiments`. SQL filter: `AND LOWER(TRIM(COALESCE(e.creation_flow, ''))) = 'precalculation'`.

**Why:** Two distinct creation flows exist — "precalculation" (BQ/direct) and "prepared" (UI upload). Auto-calc v2 handles scheduled recalculation for BQ-based experiments only.

**How to apply:**
- Don't assume auto_calc_v2 covers prepared-flow experiments — it doesn't
- Frequency is adaptive: 0.5h (<1 day old), 2h (1-3 days), 6h (3-14 days), 12h (14+ days)
- Results go to `ab_test_results` BQ table
- After 5 consecutive failures, `auto_update` is disabled for that experiment
