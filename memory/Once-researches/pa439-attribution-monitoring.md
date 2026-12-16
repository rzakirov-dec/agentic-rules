---
name: pa439-attribution-monitoring
description: "PA-439 daily attribution-quality monitor (Sandbox proc + SQL Agent job 07:50 UTC, dashboard 2125); trial without alerts 13–26.11.2026, then threshold calibration"
metadata:
  node_type: memory
  type: project
  originSessionId: 8df197b2-5ac0-4dd1-9d1d-50d14e08c16c
  modified: 2026-11-12T16:41:05.733Z
---

PA-439 monitor v1 deployed 2026-11-12: `Sandbox.dbo.p_once_attribution_monitoring_build`, tables `once_attribution_monitoring_*`, SQL Agent job `once_attribution_monitoring_daily (PA-439)` at 07:50 UTC, Superset dashboard 2125 (datasets 9624–9630, charts 41985–41994). Code: `adhoc/pa439_attribution_monitoring/`.

**Why:** user decided (12.11) own Sandbox procedure + job, no notifications during a 2-week trial, Winksy included, thresholds per platform reusable for PA-429.

Jira: PA-439 closed 12.11 (stage 1), stage 2 = PA-510 (due 04.12), epic PA-509.

**Stage 2 (08.12.2026):** user chose statistical thresholds (no heuristics) → agreed_v2 = median + 3σ (robust MAD, binomial floor) AND excess ≥ 20 regs, deployed with `once_attribution_monitoring_alerts_v` (message texts). Dictionary gaps = events (new StageName from 1st reg, lost Channel, weekly list), not share thresholds. User prefers isTest fix over domain exclusion; AF freshness threshold only after measuring delay history.

**Delivery (08.12):** Slack via Airflow DAG (DE-only code) → Jira PA-628 for Aleksei Salikhov (due 15.12), first 2 weeks only to owner DM. Fable acceptance ran 4 rounds 08.12 (episode close only by ok pair, nodata/28-run caps, shifted-norm 🟠, ongoing announce); episode logic test `scripts/test_episodes.py`. PA-628 description v2 + new DAG attachment published 08.12 (user «да»).

**How to apply:** next — smoke row in alert_manual when DE deploys, dashboard 2125 P95 labels (Superset MCP was down), AF freshness collection; nothing external without «да». Full facts live in the KB page `projects/pa439_attribution_monitoring.md` ([[once-knowledge-base]]).
