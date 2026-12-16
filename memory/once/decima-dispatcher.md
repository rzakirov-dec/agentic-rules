---
name: decima-dispatcher
description: Decima has its own dispatcher session «Децима: диспетчер» run by skill /decima-dispatcher; kanban artifact board SpLox59XLoGYT3qQfvRSBA; workers code in own worktrees
metadata:
  node_type: memory
  type: project
  originSessionId: 4fe28898-c185-40a1-bf12-a3c125cb2593
  modified: 2026-11-16T21:12:56.499Z
---

Since 2026-11-16 the session "Децима: диспетчер" (pinned, group Decima; its id is in `~/.claude/dispatcher/registry.json` of the computer it runs on) is the owner's single entry point for Decima work, modelled on the Once analytics "Диспетчер" (`~/.claude/skills/dispatcher/`).

- Rules: `~/.claude/skills/decima-dispatcher/` (SKILL.md, brief_template.md, review_checklist.md, acceptance_reviewer.md). Board since 2026-11-17: private kanban artifact https://claude.ai/artifact/SpLox59XLoGYT3qQfvRSBA, data in its db collection `cards` (ArtifactData; owner also drags cards there — cards with changedBy "ты" are the owner's edits). `~/.claude/dispatcher/decima_board.md` is only the log of owner answers. Page source copy: `~/.claude/dispatcher/decima_kanban.html`. Re-read rules + board after compaction.
- Workers: `start_session` user_asked/fresh/`use_worktree: true`, branch from fresh `origin/main` (local main is stale; main checkout holds Codex's uncommitted FEATURE-04 work). Read-only tasks may share the checkout.
- Acceptance (since 2026-11-17): levels by cost of error — 0 mechanics (dispatcher, always), 1 docs/small fix (dispatcher), 2 Fable agent `decima-reviewer` (`~/.claude/agents/decima-reviewer.md`, user-level, read-only, checklists inside), 3 = level 2 + mutation probe for calc code only; re-rounds review only the fix diff; max 3 rounds → owner accepts. Modelled on Lucy's `acceptance-reviewer` (Once_researches/.claude/agents). Push/merge/prod actions only with owner's explicit yes, prod from 18:00 UTC.
- Authoritative repo rules = `CLAUDE.md` on origin/main (rewritten 2026-11-11: one task = one worktree from fresh origin/main, main checkout is not a workspace, push = prod, access modes LOCAL/SERVER/GITHUB, window times in Asia/Tbilisi, Python 3.10 on prod). The main checkout sits on stale branch codex/feature-04-stage-0-oauth-spike; its CLAUDE.md is old, and the dispatcher's 2026-11-16 local 3-line rewrite there is superseded (owner not yet asked whether to revert it).

- Scope (owner, 2026-11-17): the dispatcher owns ONLY sessions it starts itself. Pre-existing Decima sessions (MCP, metric versioning, ID migration/Stage 5–8, auto-create, FEATURE-05 row charts, refresh interval) are run by the owner directly — never attach them, accept their work, roll out their branches or put them on the board; if they message the dispatcher, reply that the owner leads them.

- Since 2026-11-18 the board is the COMMON dispatchers board (same URL), shared with the Once and Lucy dispatchers: rules in `~/.claude/dispatcher/COMMON.md` (read before the skill), Decima cards have `board: "Децима"`, never touch other boards' cards; fields `due`, `waiting`, `waitingSince` added.

**Why:** owner wants to run many Decima tasks in parallel with one short decision each, like the analytics dispatcher.

**How to apply:** Decima task requests go through this session. Related: [[fable-acceptance-loop]], [[decima-prod-change-timing]], [[decima-test-only-prod-experiments]].
