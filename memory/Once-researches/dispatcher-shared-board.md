---
name: dispatcher-shared-board
description: "All dispatchers (Once, Децима, Lucy) share one kanban artifact + COMMON.md rules; /overview reads cards only — set up 18.11.2026"
metadata:
  node_type: memory
  type: project
  originSessionId: 6b0e9a71-2302-4bae-9666-78fa5bcdccdb
  modified: 2026-11-18T14:29:08.455Z
---

Since 2026-11-18 the user's dispatchers share one board: artifact https://claude.ai/artifact/SpLox59XLoGYT3qQfvRSBA («Доска диспетчеров», formerly Decima's kanban), collection `cards`, field `board` = Once / Децима / Lucy (no board = Децима). Common rules: `~/.claude/dispatcher/COMMON.md` (section 10 = card rules); page source `~/.claude/dispatcher/kanban.html`, capabilities db + sample («Спросить о доске» panel answers from cards only). Stateless skill `/overview` (`~/.claude/skills/overview/`) reads cards and links to dispatcher sessions; never writes or messages. Backups of the old skills: `~/.claude/backups/dispatcher_hub_2026-11-18/`.

**Why:** user wanted one entry point and one visual board instead of three different board formats; top level must not relay messages.

**How to apply:** status lives on cards, not in md tables; a card move by the user is an instruction to that dispatcher but never a «да» for outward actions. Next planned step: comments on cards sent to Claude to reach the right dispatcher — test on one card first. Related: [[lucy-dispatcher]].
