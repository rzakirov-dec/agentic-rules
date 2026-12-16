---
name: ltv-prediction-v2
description: "Once LTV D540 project (adhoc/ltv_prediction_convergence): decided LTV XY+ (XY + interval/rule + fact projection), own model C5 frozen"
metadata:
  node_type: memory
  type: project
  originSessionId: f0205ed9-50d1-4f1e-b9e6-bad98618d1aa
  modified: 2026-10-23T00:11:10.021Z
---

State as of 2026-10-23 in adhoc/ltv_prediction_convergence:
- Main model C5 (curve hurdle, separate whale models, anchors D0/7/14/29), C1 as control; forecast journal runs manually (`run_weekly_v2.sh`, VPN). v1 frozen; don't overwrite journal runs/models.
- Key lesson: 2025 cohorts are the model-selection period. On 2026 cohorts C5 ≈ LTV XY in large cohorts (~1 pp, n.s.), better ~2 pp in 101–250; XY must be scaled ×0.965 (D900→D540) for fair comparison.
- Post-D29 fact update (fact D60/D90 × forecast ratio) helps: true D540 (Apr 2025, 18 cohorts) 11.9→9.4%; clean check on true D180 for 2026 large cohorts 7.7→3.6% at week 16 (`run_update_d180_check.py`).
- Management deck (Slides artifact UESyWae14ebHyvLJvx7UHm, final v93, 20 slides) reframed: known error + 80% interval + decide/wait rule. Built from CSV by `presentation_build/`; plan/evidence in `presentation_final_plan.md`.
- 2026-11-03 decision: no switch to own model; build "LTV XY+" (interval + decide/wait rule on XY, x0.965 for 540-day ROAS, fact projection D60/s60, D90/s90 by Source x Whale after day 60/90, aggregate small campaigns, monthly A/E). Static correction coefficients rejected (XY error is spread, not shift; sum bias ~0 in 2026). Fact projection checked in `run_xy_fact_update_check.py`: 251+ 2026 true D180 9.2% -> 3.6% at week 16; true D540 Apr-2025 20.8% -> 11.7%.
- 2026-11-03: deck was already presented; no further deck work needed. Next: DE spec `ltv_xy_plus_spec.md` (share table, intervals, decide/wait, monitoring, acceptance cohort FB 2025-12-15), committed cc246a3c on branch user-segmentation-production.
- Commits: user wants commits without parquet/csv, .cbm models, extracts; commit only when asked.

**Why:** next sessions continue from here (XY team sync, pilot, D60/D90 anchors).
**How to apply:** start from presentation_final_plan.md, model_overview.md, README. Validate any claim on out-of-selection cohorts; check slides in the real Slides runtime (download runtime files, serve locally with a `_files.json` listing). Builder needs Python 3.12 (nested f-string quotes).
