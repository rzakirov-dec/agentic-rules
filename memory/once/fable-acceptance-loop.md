---
name: fable-acceptance-loop
description: "Work done by side sessions counts as \"conditionally done\" only after a Fable 5.2 reviewer says OK; rework loop, max 3 rounds, owner gives the final accept"
metadata:
  node_type: memory
  type: feedback
  originSessionId: d353dc1b-8860-433f-a19b-dd64e0f841a6
  modified: 2026-11-16T18:27:17.810Z
---

When a side session I started (e.g. Decima PR sessions) reports "done", run an acceptance loop before calling it ready:

1. Quick own sanity check: the commits exist, and I rerun the tests myself.
2. Spawn an independent reviewer via the Agent tool with model "fable" (Fable 5.2). Give it the task brief, the relevant spec/roadmap sections and the commit range. Do NOT give it the session's report or my own conclusions. Ask for a verdict: OK, or defects with severity, file:line and a failure scenario.
3. Blocking defects go back to the same session for rework. After the fix, run a NEW Fable reviewer that confirms the previous findings are fixed and re-reviews the new diff.
4. Non-blocking nits are listed for the owner, who decides whether to fix or defer.
5. If blockers remain after 3 rounds, stop and escalate to the owner.
6. Fable OK = "conditionally done". Report it to the owner with the verdict and evidence. The owner gives the final accept. Push and server actions still need explicit approval.

**Why:** owner, 2026-11-16. This mirrors the acceptance rule of the owner's "dispatcher" orchestration session. PR0 got only a one-round, non-Fable review, which the owner considered insufficient.

**How to apply:** for every side-session deliverable, starting with metric versioning PR1a. Related: [[decima-prod-change-timing]].
