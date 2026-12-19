---
name: lab-eval
description: Run a sealed-eval hypothesis on a lab/<slug> Git ratchet branch, judge WON/KILLED with blocked_by nogoods, and log to lab.md. Use during /lab or to gate a manual spike against lab.md.
---

Execute one hypothesis inside a Git **ratchet** against the **sealed** eval harness in `lab.md`, then log a verdict with mandatory `blocked_by` nogoods on failure.

## 1. Isolate & Implement (AFK ratchet)

1. Read `lab.md` for `Stack & Standards`, **Eval Command**, **Sealed Paths**, **Win Rule**, `eval_version`, and baseline metrics.
2. Create branch `lab/<slug>` from the base branch (fall back to in-place edits only outside a git repo; if gating an already-written manual spike, evaluate the current branch directly).
3. Load only the project-local skill(s) listed in `lab.md` matching the files you edit (plus `codebase-design` for new modules). Respect `Codebase Mode`: in **`team`** mode, match existing repo linters, conventions, and folder layout—leave existing directory organization and untouched files alone.
4. Implement the smallest faithful change needed to test the bet's riskiest assumption first (invoke `prototype` if a quick spike helps). Keep **Sealed Paths** read-only, and pause to ask before installing unapproved dependencies. If you uncover a genuine bug in the eval harness itself, abort the bet and invoke **`lab-setup`** (Branch B: Harness fix) before resuming.

## 2. Run Sealed Eval

Run the exact **Eval Command** from `lab.md`. On a syntax/import/runtime crash, allow up to **2 quick fix retries** before killing the bet. Save verbose output to `.lab/runs/<id>.log` when useful. Report only measured numbers from that run.

## 3. Judge & Log Verdict

1. Compare measured output against baseline and all `[HARD]` constraints under the current `eval_version`:
   - **`WON`**: satisfies every `H#` and beats baseline on the Win Rule. Commit changes on `lab/<slug>` using **`git-workflow`** (Conventional Commit + `Lab-Exp:` / `Eval-Version:` trailers).
   - **`KILLED`**: misses any `H#`, fails to beat baseline, or crashes past the 2-retry budget. Assign mandatory `blocked_by`: the active constraint ID(s) (`H#`, `S#`, `W#`) that killed it, or `intrinsic` if it failed fundamentally and should stay dead even if constraints relax.
2. Switch to the base branch and append the run to `lab.md` (ID, date, hypothesis, constraints touched, `eval_version`, metric delta + commit SHA or `.lab/runs/<id>.log`, verdict, `blocked_by`).
3. Clean up by verdict:
   - **`KILLED`**: delete `lab/<slug>` so the working tree stays clean (tag `lab-archive/<slug>` before deleting only if the spike is substantial and reusable once unblocked). Present a concise verdict brief and stop.
   - **`WON`**: **Pause at Checkpoint 2** with a decision-ready brief (metric delta vs baseline, branch `lab/<slug>`, commit SHA, and any `S#`/`W#` updates implied by the win). Offer the user's landing choice: **local merge**, **`gh pr create`** (via **`git-workflow`** + `/pr`), or **handoff to `/to-spec` → `/to-tickets`** if the spike needs multi-module productionizing. Apply the chosen option and update `Constraints` in `lab.md` only after approval.
