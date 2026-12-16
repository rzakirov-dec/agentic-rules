---
name: multiple-testing-policy
description: "When and how to correct for multiple comparisons in Once A/B analyses (Holm vs BH, families)"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8b917865-75ac-4305-a4e9-2b058e308d6a
  modified: 2026-09-25T10:37:35.115Z
---

- Define logical families first; never one correction over all report metrics.
- Pre-specified decision-relevant metrics → Holm (FWER). Reference impl: experiments/621/analyze_engagement_retention.py `holm_adjust`.
- Large exploratory sets of metrics/slices → Benjamini–Hochberg allowed; results stay labelled exploratory and alone never justify rollout.
- Single pre-specified primary metric → no correction.
- Example families: RR3/RR7/RR14/RR30; CR to 1+/5+/10+/20+/50+/100+ messages; several test arms vs one control on the primary metric; several money metrics of one pre-specified hypothesis.

**Why:** user feedback 2026-09-25.
**How to apply:** in analysis; and in designs record primary metric, families, decision-relevant metrics, correction method, exploratory-only slices. See [[design-yaml-rules]].
