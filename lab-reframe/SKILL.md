---
name: lab-reframe
description: Reframe assumptions, unblock killed lab.md bets when constraints change, and propose Local + Constraint-Breaker hypotheses. Use during /lab, after a lab-tune plateau, or when stuck optimizing inside a soft constraint.
---

Outer-loop reframing: challenge inherited `[SOFT]` and `[WORLD]` constraints to escape local optima, revive newly unblocked graveyard entries, and produce a shortlist of concrete bets.

## 1. Update & Unblock (when a constraint or world assumption changed)

1. Update the affected `H#`, `S#`, or `W#` row in `lab.md` (keep its ID stable; mark `RELAXED`, `UPDATED`, or `RETIRED` with date and reason).
2. Scan the Experiment Log for every `KILLED` row whose `blocked_by` lists that ID (skip `intrinsic`). Flag every match as **`[UNBLOCKED]`** so it leads the shortlist.

## 2. Reframe & Propose (Checkpoint 1 — HITL)

1. Read repo-root `lab.md`. Skip any `KILLED` idea whose `blocked_by` IDs are all still active. (If invoked standalone with no `lab.md`, list implicit `[HARD]` vs `[SOFT]` constraints first.)
2. If invoked via **`lab-tune`'s 3-miss stuck bridge**, treat the plateau as evidence that an active `S#` is ceiling-bound and prioritize **Constraint-Breaker** bets targeting it.
3. When a candidate bet hinges on an unverified external fact (model VRAM/latency, library support, paper, API), verify primary sources first using `research`—or `zotero`, `context7`, or `obsidian` when relevant.
4. Present a tight brief of **2–4 concrete bets**:
   - Any **`[UNBLOCKED]`** graveyard candidates first.
   - At least **1 Local Bet** (improves inside current `[SOFT]` constraints).
   - At least **1 Constraint-Breaker Bet** (explicitly names the `S#` or `W#` ID it drops/replaces and why the structural swap could beat local tuning).
   - For each bet, include a 1-line **Pre-mortem** (the `#1 H#` or `W#` most likely to kill it, so the riskiest assumption gets tested first) and its recommended execution mode: **`lab-eval`** (single structural bet) or **`lab-tune`** (bounded AFK hill-climb).
5. **Pause at Checkpoint 1:** wait for the user to pick a bet and mode (or redirect) before branching or editing code.
