---
name: analysis-rules-priority
description: Which rule files govern local A/B analysis in AB_Confluence and which are platform-only; reference examples
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8b917865-75ac-4305-a4e9-2b058e308d6a
  modified: 2026-09-25T10:32:57.330Z
---

Priority of rule sources for local A/B analysis (confirmed 2026-09-25):
1. analysis_agent/ANALYSIS_RULES.md  2. DECISION_FRAMEWORK.md  3. QA_CHECKLIST.md (analytical checks only, not JSON/heading checks)
4. BQ_RESULTS_CONTRACT.md  5. metrics_dictionary.csv (actual: 106 metrics, 8 fields; METRIC_DICTIONARY_CONTRACT.md is target state, not reality)
6. Experiment_analysing_rules.md — only BQ connection + metric dictionary sections; the rest is older and partly outdated.
Reference reports: experiments/649, 621, 623 (analysis_for_confluence.md). CONFLUENCE_MARKDOWN_TEMPLATE is not rigid — structure per experiment.
SYSTEM_PROMPT.md, OUTPUT_SCHEMA.json, IMPLEMENTATION_SPEC.md are for the in-platform agent; no JSON output locally unless asked.

**Why:** single source of truth doesn't exist yet; previous analyst agent + user clarified this.
**How to apply:** follow this order on conflicts. Related: [[analysis-report-style]], [[analysis-workflow-permissions]].
