---
name: lab-tune
description: Run a bounded AFK hill-climbing loop inside current soft constraints on a lab/<slug> branch, logging to .lab/runs.tsv and escalating to lab-reframe on a 3-miss plateau. Use during /lab or to optimize a metric autonomously.
---

Inner AFK optimization loop: grind atomic improvements inside the current `[SOFT]` architecture against the **sealed** eval, then escalate back to **`lab-reframe`** the moment hill-climbing hits a plateau.

## 1. Setup Loop

1. Read `lab.md` for `Stack & Standards`, **Eval Command**, **Sealed Paths**, **Win Rule**, `eval_version`, baseline, and active `H#`/`S#`.
2. Load only the project-local skill(s) listed in `lab.md` matching the files you edit. Respect `Codebase Mode`: in **`team`** mode, match existing repo conventions and layout—leave existing directory organization and untouched files alone.
3. Create branch `lab/tune-<slug>` from the base branch, set the iteration cap (**default: 8**, or user-specified `N`), and ensure `.lab/runs.tsv` exists with header: `iter	commit	metrics	status	note`.

## 2. Autonomous Hill-Climb (up to `N` iterations)

Repeat without pausing until `N` iterations finish or the **stuck bridge** fires:

1. **Mutate**: make **one focused, atomic change** inside current `S#`. Keep **Sealed Paths** read-only; pause and ask before installing unapproved dependencies. If a genuine bug in the eval harness surfaces, abort and invoke **`lab-setup`** (Branch B: Harness fix).
2. **Commit first**: commit the attempt on `lab/tune-<slug>` (`tune(<scope>): <atomic change>`) so rollback is exact.
3. **Evaluate**: run the exact **Eval Command**. On a syntax/import/runtime crash, allow up to **2 quick fix retries** (`git commit --amend`) before marking `crash`. Report only measured numbers.
4. **Keep or discard**:
   - **Beats current best & passes every `H#`**: keep commit, update current best, append `keep` to `.lab/runs.tsv`, reset consecutive misses to `0`.
   - **Same, worse, violates any `H#`, or unfixable crash**: revert (`git reset --hard HEAD~1`), append `discard` (or `crash`) to `.lab/runs.tsv`, increment consecutive misses.
5. **Stuck bridge**: after **3 consecutive misses**, stop the loop immediately—you have hit a plateau inside current `S#`.

## 3. Promote Summary & Exit

Switch to the base branch and append **one net summary row** to `lab.md` (linking `.lab/runs.tsv` and best commit SHA):

- **Net improvement (`WON`)**: **Pause at Checkpoint 2** with a decision-ready brief (net metric delta vs baseline, kept commits on `lab/tune-<slug>`, `.lab/runs.tsv` summary). Offer **local merge** or **`gh pr create`** (via **`git-workflow`** + `/pr`, squashing inner `tune(...)` commits if helpful). If the run ended via the 3-miss stuck bridge, flag the plateau and offer to run **`lab-reframe`** next.
- **No improvement (`KILLED`)**: record `blocked_by` (the active `S#` or `H#` causing the plateau), delete `lab/tune-<slug>`, and **automatically invoke `lab-reframe`** to break past the plateau with a Constraint-Breaker bet.
