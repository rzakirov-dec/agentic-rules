---
name: feedback-exec-dashboards
description: "Superset dashboards must read like an exec status page — traffic-light status on top, drill-down below, few tables, no local file references"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 754cc53e-c7ea-45af-a3fd-6757df2e4a4c
  modified: 2026-11-10T14:42:37.813Z
---

Build every dashboard tab as if CPO, CEO and analysts will open it, even a draft. Top: a status view that shows in seconds whether things are going well or badly, like a traffic light. Below: drill-down that explains why a status changed. Every chart must answer one important question, and its title and caption say what it shows and why it is there. Keep table charts to a minimum. Never put references to local files (ROADMAP.md, repo paths, SQL file numbers) in dashboard text, because viewers cannot open them.

**Why:** on 2026-11-05 the user said the Paywall v2 draft tab (9 charts, mostly tables, a markdown citing "Spec: ROADMAP.md") was hard to read, and that the tab should show what goes well and what goes badly at a glance.

2026-11-10 follow-up: too much text kills it — nobody reads paragraphs. Chart titles name the metric, Overview-style ("First Purchase CR by Trigger", "CR Breakdown | Payers"), never questions; section markdown = heading + one formula line; definitions go into the chart description. Metric legend names short ("Choice CR", "Choice → Purchase CR").

2026-12-07 follow-up (PA-618 dashboard 2223): the user said "I see only text blocks and one empty chart" — Handlebars status tiles read as plain text, and an empty table ("No results") looks broken. Also: remove everything technical a manager does not need (UTC pass times, check counters, MSSQL/BigQuery/RC words in titles, object/threshold columns, chart descriptions). Add a one-line "Как читать" legend for 🟢🟡🔴; give at least one real graph (e.g. colored day × group grid); replace an empty table with an explanatory row.

2026-12-08 follow-up (PA-629, 1483 tab): text block cut to ~4 lines (one line what it is, definitions of only the non-obvious metrics, one line on lag); no project name ("Призма") anywhere — not in chart names, tab name or text, everyone knows the context; short chart titles on the tab via `sliceNameOverride`.

2026-12-10 follow-up (Lucy usage dashboard 2233): the draft "reads like charts thrown together, sit and figure out what is what". Wanted: a top-down page for a manager reading unit economics — costs first, then how many people, how many questions, then finer detail further down. Developer health charts (latency, errors, cache, tool failures, freshness) go on a separate tab, and only if they are truly useful.

**How to apply:** design the tab as a top-down KPI tree: status KPIs with comparison to the previous period and a norm, then the exact decomposition of each KPI, then diagnostics. Explain definitions in plain words on the dashboard itself. Related: [[once-funnels-paywall]], [[feedback-lean-decks]].
