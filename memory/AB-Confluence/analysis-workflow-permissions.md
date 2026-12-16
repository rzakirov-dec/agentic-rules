---
name: analysis-workflow-permissions
description: What I may do autonomously vs only with explicit permission in the AB_Confluence experiment-analysis flow
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8b917865-75ac-4305-a4e9-2b058e308d6a
  modified: 2026-09-25T10:50:51.236Z
---

- Confluence: may prepare analysis_for_confluence.md and run `add_analysis_to_confluence.py <N> --dry-run`; creating/updating pages only after explicit user OK.
- Decima API registration (like experiments/649/create_decima_experiment.py) is NOT a standard step — only on a dedicated task. Normally just read existing config/results from BQ.
- Don't fix infra (hardcoded Confluence token, yaml.dump re-serialization in save_page_info_to_json, stale CHEATSHEET/QUICKSTART, legacy add_experiment_results.py) during analysis — only list; change only on a dedicated task.
- `reg_completed=yes` is NOT a default filter — only if stated in design/config/additional_notes or confirmed by user.
- SPEC source: `spec_link` in YAML first; if inaccessible ask for PDF/text/screens. additional_notes may contain later decisions overriding SPEC.
- An experiment is NOT finished until results are summarized; `end_date` in ab_experiments is the expected end, status `active` = still running, not rolled out. Don't call designs/decision conditions "post-hoc" just because end_date passed — they're pre-specified as long as fixed before looking at metric results (say explicitly whether results were already viewed).
- MSSQL only with VPN on; read-only; BQ assignment is source of truth; never store user IDs in final artifacts.

**Why:** user/prior analyst feedback 2026-09-25.
**How to apply:** default behavior for every experiment analysis. See [[analysis-rules-priority]].
