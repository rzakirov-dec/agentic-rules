---
name: pa429-dq-structure
description: "PA-429 DQ/alerts by Miro metric tree — structure lives in shared repo once_knowledge knowledge/dq (tree.yaml, checks per branch, dq_build.py); local only, push needs «да»"
metadata:
  node_type: memory
  type: project
  originSessionId: 6b55bcec-fe31-4107-b793-9d2ed5a5a601
  modified: 2026-11-26T11:09:29.874Z
---

PA-429 (Lyosha's DQ post 24.11, doc «DQ Once»): cover tables/events under the Miro metric tree (Frame 1, 86 nodes, final per user 26.11) with checks, top-down. Stage 1 study — `once_researches:adhoc/data_quality/README.md`; structure proposal — `STRUCTURE.md` there.

User chose (26.11) option A: everything in shared repo `~/PycharmProjects/once_knowledge`, section `knowledge/dq` — first stage-2 section of [[pa508-once-knowledge-repo]]. Skeleton da36706 + acceptance fixes 4217d51 (Fable, 26.11), pushed to main 26.11 (db72a08..4217d51): tree.yaml, checks/<branch>.yaml (revenue example, status draft), sql/, scripts/dq_build.py (links → metric/table ids anywhere in repo; generates coverage.md, requests.csv in DE template fields), CI step `--check`. Facts and decisions are in KB (data/data_quality.md, decision_log 26.11).

**Why:** Robert + Vlad fill their branches via PR in one format; Lyosha (DE) reads requests.csv and marks `live` with dag_id/task_id.
**How to apply:** further pushes, messages to Lyosha/Vlad only on explicit «да». Pilot blockers: daily Revenue Net not in BQ (no tax/commission rates), MCF/Costs weekly-only (manual cost sheets); analysts' SA has no read on dq_mart.dq_metrics. Branch owners in shared repo are roles, not names (Lucy rule).
