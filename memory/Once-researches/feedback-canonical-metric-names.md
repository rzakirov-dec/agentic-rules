---
name: feedback-canonical-metric-names
description: "If a shared text uses a canonical metric name (ROAS, LTV, CR2…), compute it exactly by the KB canon, not a home-made variant"
metadata:
  node_type: memory
  type: feedback
  originSessionId: ec390ddc-7a21-46fe-bb9e-ced1134b52a8
  modified: 2026-12-01T12:43:22.144Z
---

When a result names a metric the team already has (ROAS, LTV, CR2, ARPPU…), compute it by the canonical definition in the Once knowledge base (`metrics/defs/`, e.g. `metric.roas.weekly_legacy`), not a self-made variant with a caveat.

**Why:** 01.12.2026, November growth attribution: I reported a home-made "ROAS D7 gross" (gross from registration / spend, all regs) = 0.84 → 0.93; the user said "надо по канону считать, если мы используем тот же нейминг". The canonical Net ROAS D7 was 0.62 → 0.65 — a much weaker story.

**How to apply:** before putting a named metric into a draft for people, look up its canon in the KB and use that SQL; if a non-canonical cut is really needed, give it a different name. Related: [[once-knowledge-base]].
