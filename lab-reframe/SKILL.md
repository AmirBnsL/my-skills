---
name: lab-reframe
description: Reframe assumptions, unblock killed lab.md bets when constraints change, and propose Local + Constraint-Breaker hypotheses. Use during /lab or when stuck optimizing inside a soft constraint.
---

Challenge inherited `[SOFT]` and `[WORLD]` constraints to escape local optima, surface newly unblocked graveyard entries, and produce a shortlist of concrete bets.

## 1. Update & Unblock (when a constraint or world assumption changed)

1. Update the affected `H#`, `S#`, or `W#` row in `lab.md` (keep its ID stable; mark `RELAXED`, `UPDATED`, or `RETIRED` with date and reason).
2. Scan the Experiment Log for every `KILLED` row whose `blocked_by` lists that ID (skip `intrinsic`). Flag every match as **`[UNBLOCKED]`** so it leads the shortlist.

## 2. Reframe & Propose (Checkpoint 1 — HITL)

1. Read repo-root `lab.md`. Skip any `KILLED` idea whose `blocked_by` IDs are all still active. (If invoked standalone with no `lab.md`, list the implicit `[HARD]` vs `[SOFT]` constraints first before proposing bets.)
2. When a candidate bet hinges on an unverified external fact (model VRAM/latency, library support, paper, API), verify primary sources first using `research`—or `zotero`, `context7`, or `obsidian` when relevant.
3. Present a tight brief of **2–4 concrete bets**:
   - Any **`[UNBLOCKED]`** graveyard candidates first.
   - At least **1 Local Bet** (improves inside current `[SOFT]` constraints).
   - At least **1 Constraint-Breaker Bet** (explicitly names the `S#` or `W#` ID it drops/replaces and why the structural swap could beat local tuning).
4. **Pause at Checkpoint 1:** wait for the user to pick a bet (or redirect) before branching or editing code.
