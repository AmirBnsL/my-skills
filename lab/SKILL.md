---
name: lab
description: Run constraint-aware hypothesis and sealed-eval experiment loops in a repo, logging wins and blocked_by nogoods in lab.md.
disable-model-invocation: true
argument-hint: "optional note: constraint change, hunch, or new capability"
---

Run disciplined experiment loops that escape local optima: challenge soft architectural assumptions with bold **constraint-breaker** bets, test every bet against a **sealed** end-to-end eval harness, and record outcomes in repo-root `lab.md` using a Git **ratchet** with ATMS-style `blocked_by` nogoods.

## Entry (auto-detect)

Check repo root for `lab.md`:

- **No `lab.md`** → run **Setup**.
- **`lab.md` exists** + user passed a constraint/world change or new capability → run **Update & Unblock**, then **Reframe → Test → Verdict**.
- **`lab.md` exists** + no constraint change → run **Reframe → Test → Verdict** (incorporating any user hunch).

## Core rules

- **Constraints** carry stable IDs across three kinds:
  - `H1..` (`[HARD]`): non-negotiable goal or budget (latency, VRAM, privacy, accuracy floor).
  - `S1..` (`[SOFT]`): inherited architecture or design choices—explicitly fair game to drop or replace.
  - `W1..` (`[WORLD]`): external assumptions about what exists (models, libraries, APIs, hardware).
- **Sealed eval**: `lab.md` declares one immutable **Eval Command**, **Sealed Paths**, **Metrics & Win Rule**, and `eval_version` (e.g. `v1`). Treat Sealed Paths as read-only during a bet. If a bet uncovers a genuine bug in the eval harness itself, abort the bet and propose a standalone harness fix that bumps `eval_version` (`v1 -> v2`) so scores across versions stay separate.
- **Git ratchet**: isolate every code-editing bet on a fresh branch `lab/<slug>` from the base branch (fall back to in-place edits only outside a git repo). Write `lab.md` updates on the base branch so the experiment log survives discarded code.

## Setup (eval-first)

Read [`TEMPLATE.md`](TEMPLATE.md) for the `lab.md` schema and worked ML/AI example.

1. **Pin Goal and `[HARD]` constraints (`H#`).** Use `grilling` if the objective or hard budgets are fuzzy.
2. **Build and seal an end-to-end, architecture-agnostic eval first.** Score `inputs -> outputs` plus `[HARD]` budgets rather than intermediate pipeline stages, so radically different architectures compete on the same ruler. Run the Eval Command on the current state to confirm it executes cleanly and record baseline numbers under `eval_version: v1`.
3. **Record `[SOFT]` (`S#`) and `[WORLD]` (`W#`) constraints** alongside the baseline in repo-root `lab.md`.

**Done when:** `lab.md` exists at repo root, the Eval Command has run cleanly against the baseline, and baseline metrics + `eval_version: v1` are logged. Ask if the user wants to run the first bet now.

## Update & Unblock

When a constraint or world assumption changes:

1. Update the affected `H#`, `S#`, or `W#` row in `lab.md` (keep its ID stable; note status `RELAXED` / `UPDATED` / `RETIRED` with date and reason).
2. Scan the Experiment Log for every `KILLED` row whose `blocked_by` lists that ID (skip `intrinsic`). Flag every match as **`[UNBLOCKED]`** so it leads the next proposal round.

## Reframe → Test → Verdict

### 1. Reframe & Propose (Checkpoint 1 — HITL)

1. Read `lab.md`. Skip any idea currently `KILLED` whose `blocked_by` IDs are all still active.
2. When a candidate bet depends on an unverified external fact (e.g., whether an open-weight model, paper, or API fits a `[HARD]` budget), check primary sources first using the `research` skill—or `zotero`, `context7`, or `obsidian` when relevant.
3. Present a tight brief of **2–4 concrete bets**:
   - Any **`[UNBLOCKED]`** graveyard candidates first.
   - At least **1 Local Bet** (improves inside current `[SOFT]` constraints).
   - At least **1 Constraint-Breaker Bet** (explicitly names the `S#` or `W#` ID it drops/replaces and why the structural swap could beat local tuning).
4. **Pause at Checkpoint 1**: wait for the user to pick a bet (or redirect) before branching or editing code.

### 2. Implement & Run Sealed Eval (AFK ratchet)

1. Create branch `lab/<slug>` from the base branch.
2. Implement the smallest faithful change needed to test the hypothesis, keeping **Sealed Paths** untouched.
3. Run the exact **Eval Command** from `lab.md`. Save verbose output to `.lab/runs/<id>.log` when useful. Report only measured numbers from that run.

### 3. Judge & Log Verdict (Checkpoint 2 — HITL on win)

1. Score the measured output against baseline and `[HARD]` bounds under the current `eval_version`:
   - **`WON`**: satisfies every `[HARD]` constraint and beats baseline on the Win Rule. Commit changes on `lab/<slug>`.
   - **`KILLED`**: violates a `[HARD]` constraint or fails to beat baseline. Assign mandatory `blocked_by`: the active constraint ID(s) (`H#`, `S#`, `W#`) that killed it, or `intrinsic` if it failed fundamentally and should stay dead even if constraints relax.
2. Switch back to the base branch and append the entry to `lab.md` (ID, date, hypothesis, constraints touched, `eval_version`, metric delta + commit SHA or `.lab/runs/<id>.log`, verdict, `blocked_by`).
3. Clean up by verdict:
   - **`KILLED`**: delete `lab/<slug>` so the working tree stays clean (if the spike is substantial and reusable once unblocked, tag `lab-archive/<slug>` before deleting the branch). Present a concise verdict brief and stop.
   - **`WON`**: **Pause at Checkpoint 2** with a decision-ready brief (metric delta vs baseline, branch `lab/<slug>`, commit SHA, and any `S#` / `W#` constraint updates implied by the win). Merge `lab/<slug>` and update `Constraints` in `lab.md` only after the user approves.
