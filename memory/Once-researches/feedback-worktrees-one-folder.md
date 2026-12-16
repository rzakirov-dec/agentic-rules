---
name: feedback-worktrees-one-folder
description: "git worktrees go in one folder <clone>_worktrees/<task>, never loose in ~/PycharmProjects; remove when merged"
metadata:
  node_type: memory
  type: feedback
  originSessionId: e3bc7f79-4b36-48d6-9bc9-f65e300226ce
  modified: 2026-12-13T14:07:34.222Z
---

Рабочие копии веток (`git worktree`) класть только в `<клон>_worktrees/<задача>` (для Lucy — `~/PycharmProjects/once_lucy_worktrees/`), не россыпью в `~/PycharmProjects`. После слияния ветки и без незакоммиченных правок — `git worktree remove`.

**Why:** 13.12 пользователь возмутился, что PycharmProjects «засралась» 27 папками `once_lucy-*`: сессии клали копии рядом с клоном, а общего места никто не задал. 20 отработавших копий убрали.

**How to apply:** давая сессии задачу с веткой, называть ей путь в `_worktrees`; правило записано в `~/.claude/dispatcher/COMMON.md` §5. См. [[lucy-dispatcher]].
