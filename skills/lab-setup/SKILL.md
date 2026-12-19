---
name: lab-setup
description: Set up an eval-first lab.md and sealed end-to-end eval harness, or bump eval_version to fix a broken harness. Use when starting a /lab or repairing a sealed eval.
---

Create a repo's sealed eval harness and `lab.md` before running bets, or repair a broken harness cleanly by bumping `eval_version`.

## Constraint taxonomy

Use stable short IDs across three kinds:
- `H1..` (`[HARD]`): non-negotiable goal or budget (latency, VRAM, privacy, accuracy floor).
- `S1..` (`[SOFT]`): inherited architectural or design choices—fair game to drop or replace.
- `W1..` (`[WORLD]`): external assumptions about what exists (models, APIs, libraries, hardware).

## Branch A: New lab (`lab.md` absent)

Read [`TEMPLATE.md`](TEMPLATE.md) for the `lab.md` schema and worked ML/AI example.

1. **Pin Goal and `[HARD]` constraints (`H#`).** Invoke `grilling` if the objective or hard budgets are fuzzy.
2. **Build and seal an end-to-end, architecture-agnostic eval first.** Score `inputs -> outputs` plus `[HARD]` budgets rather than intermediate pipeline stages, so radically different architectures compete on the same ruler. Run the Eval Command on the current state to verify it executes cleanly and record baseline metrics under `eval_version: v1`.
3. **Write repo-root `lab.md`** from `TEMPLATE.md`, recording `[SOFT]` (`S#`) and `[WORLD]` (`W#`) constraints, **Sealed Paths**, **Win Rule**, and the `v1` baseline run.

**Done when:** `lab.md` exists at repo root, the Eval Command ran cleanly against the baseline, and baseline metrics + `eval_version: v1` are logged.

## Branch B: Harness fix (`lab.md` exists, bug in Sealed Paths)

1. Explain the harness bug and confirm the exact edit to **Sealed Paths** with the user.
2. Apply the fix on the base branch, bump `eval_version` in `lab.md` (e.g. `v1 -> v2`), re-run the Eval Command against the current baseline, and append a new `BASELINE` row under the bumped version so scores across versions stay separate.
