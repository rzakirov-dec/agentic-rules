---
name: airflow-dag-deployment
description: How DAGs get into Once Airflow (10.2.20.4:8081, 2.6.1), user's role limits, Slack plumbing — for planning own DAGs/bots
metadata:
  type: reference
---

Checked 2026-11-02 (read-only): Airflow 2.6.1, 438 DAGs, all code in `/opt/airflow/dags` (DE-owned; shared helpers `operators.utils.task_fail_slack_alert`, `SLACK_CONN_ID`; `slack_sdk` installed). Analyst-owned DAGs are only rows in Postgres config tables (conn `sdg_loader`): `loader.bq_etl_config` (MSSQL/impala → BQ copy, optional `sql_sensor` on conn `Dragon_sdg_loader`, count checks) and `loader."computing"` (scheduled BQ SQL into a table, BQ partition sensors). No custom-Python path for analysts.

User `r.zakirov` role = `[Public, User]`: can read DAGs/sources, trigger/clear runs; no Connections/Variables/config (403). So a custom DAG (e.g. weekly report validation + own Slack bot) needs DE once: add the file to their deploy and create the Slack token connection. Idea: keep rules/recipients in a table the user owns so later changes need no DE.

Weekly Report RC DAGs `mssql.superset.olap.Once_Weekly_Report_{ChartsDataset,WoW}_RegSourceGroup_RC` were at `0 13 * * *` by 2026-11-02 (move done). See [[weekly-report-reg-sourcegroup]], [[superset-browser-automation]].
