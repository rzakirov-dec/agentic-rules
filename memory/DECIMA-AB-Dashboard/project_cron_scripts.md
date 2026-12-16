---
name: Production cron scripts layout
description: Which cron scripts exist, what they do, and their schedules — cron_worker, auto_calc_v2, setup_production_cron
type: project
---

Production cron scripts in repo root:

- **`cron_worker_fixed.sh`** — main data loading wrapper. Runs `cron_worker.py --timeout=300`. Lockfile `/tmp/cron_worker.lock`. Every 5 min.
- **`cron_auto_calculations_v2.sh`** — auto-calculations for precalculation experiments. Runs `ab_calculations_v2.run_auto_calculations_v2`. Lockfile `/tmp/cron_auto_calculations_v2.lock`. Every 5 min.
- **`setup_production_cron.sh`** — installs/uninstalls all cron tasks. Commands: install, uninstall, status, logs. Includes git auto-update (10 min), data loading (5 min), auto-calc v2 (5 min), cleanup (1 hour).
- **`cron_precompute_dashboard.sh`** (planned) — dashboard precompute. Once daily at 3:00 UTC. Separate lockfile.

**How to apply:** When adding new cron jobs, follow the pattern of existing scripts (lockfile, log file, venv activation). Always update `setup_production_cron.sh` to include the new job in install/uninstall/status/logs.
