---
name: feedback-jira-comments-voice
description: "Comments/messages posted as the user — first person singular, add only what the task description lacks"
metadata:
  node_type: memory
  type: feedback
  originSessionId: ff09cc7f-9e24-41c1-aa0c-7bd0d96d608a
  modified: 2026-11-16T16:25:28.551Z
---

Text posted in Jira (or sent) on the user's behalf is written in first person singular: «я проверил», «предлагаю», not «мы проверили».
A comment in a stakeholder's Jira task adds only what the description lacks — no retelling of the task context the stakeholder already wrote there.

**Why:** 16.11.2026 the user deleted the PA-259 comment: it duplicated Sergei Levin's description and spoke as «мы» while posted from the user's account. Context for «a letter in Slack» was the user's earlier ask, not for a Jira comment.

**How to apply:** before posting, read the task description and comments; draft first-person, delta-only; show the draft before publishing. Related: [[feedback-no-local-paths-jira]].

Updates to my own recent comment (a follow-up result, a correction) go into that comment by editing it (`PUT /rest/api/3/issue/<KEY>/comment/<id>`), not as a new comment — the user asked this 17.11.2026 on PA-38.
