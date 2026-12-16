---
name: once-operators-sources
description: Where Once operators (creators) live — MSSQL directory + presence give all-time history; BQ tables cover only recent periods
metadata:
  node_type: memory
  type: reference
  originSessionId: 505c6018-56d0-47f9-ad20-c8ae1cecd7f1
  modified: 2026-11-05T11:43:47.395Z
---

Once operators = "креаторы" (people answering messages for animators/Freemember). Found 2026-11-05 for PA-464 (Privacy Risk Assessment, answered in Jira comment 57092; files in adhoc/pa464_privacy_risk_assessment/).

- All-time source (MSSQL, read-only via [[mssql-annals-lineage]] helper): directory `raw.Usr.Multichat_Operators_Stat_uDates` (3,824 rows since 2020, OperatorId = operator UserID, names/agency/IsActive/LastOnline) + `dwh.Usr.Multichat_Operators_Presence` (OperatorRegID/OperatorUserID, OperatorRPID 28 = Once incl. Winksy). Sessions with IP: `raw.Usr.Reports_OperatorSessions` (since 03.2024).
- BQ: `olap_messages.operatorregid` only since 2025-04-16; `Once_Creator_Daily`/`Once_Creator_Hours_Daily` (creator_regid, dashboard 87 "Once Creators Performance") since 12.2025/01.2026; `olap_operatorsessions` stale after 2026-04-15. olap_messages requires a `date` filter.
- Operator accounts in registrations: usertype Animator (id 3) now; before autumn 2025 they were Client with istest=true. So usertype Animator ≠ service accounts.

**How to apply:** for operator counts or history go to MSSQL directory+presence, not BQ.
