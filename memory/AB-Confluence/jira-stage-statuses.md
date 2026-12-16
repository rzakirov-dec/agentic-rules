---
name: jira-stage-statuses
description: Jira PA stage tasks go to In Review only after the user approves that stage; Fable acceptance is not approval
metadata:
  node_type: memory
  type: feedback
  originSessionId: 1bec554f-2c41-4970-9a42-e81c7e2dc029
  modified: 2026-12-03T15:07:29.785Z
---

A stage task in Jira PA (Подготовка / Дизайн / Запуск / Подведение итогов) moves to **In Review only after the user has approved that stage's result**. Work that is done and passed the independent Fable acceptance, but that the user has not approved, stays **In Progress**. Agents never move tasks to Done.

**Why:** on 2026-12-03 I put «Подведение итогов» for 576 (PA-601) and 600 (PA-602) into In Review because their analyses had passed Fable acceptance. The user: «а почему подведение итогов в in review? я же еще их не апрувнул».

**How to apply:** when setting current statuses after the epic automation creates the stage tasks, check for each stage whether the user approved it in chat (quote it). If not, use In Progress, or To Do if the stage has not started. Related: [[analysis-workflow-permissions]].
