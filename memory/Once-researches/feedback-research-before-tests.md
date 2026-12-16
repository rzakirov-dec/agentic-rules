---
name: feedback-research-before-tests
description: "Don't jump to test designs or prototypes before the research questions and key parameters are solidly established"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 2eb16839-0300-4ee6-a068-9063247c0131
  modified: 2026-11-15T23:37:36.556Z
---

Don't propose test designs (geo-holdouts, A/B) or prototypes until the research itself is solid: first study the questions and scenarios thoroughly, narrow the ranges, and only then plan a test, once the numbers are trustworthy and the test is the obvious next step. Parameters picked to fit the data (e.g. an attribution window chosen because volumes matched) are hypotheses. Check them with whoever owns the mechanism (DE for loaders, marketing for campaign settings) before building on them.

**Why:** On 16.11.2026 the user pushed back on two of my overnight suggestions. For PA-504 I had proposed test designs; the user said it was premature while the scenario ranges were still wide. For PA-259 I had proposed a C_7d prototype; the user asked whether the 7-day window was really identified, and it wasn't.

**How to apply:** When planning next steps, prefer deepening the research: run a sensitivity analysis on the assumptions that flip the decision, look for natural experiments, and ask the owner of the mechanism. Say plainly what was chosen by fit and what is actually known. Related: [[feedback-lean-decks]].
