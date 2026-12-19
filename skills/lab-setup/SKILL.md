---
name: lab-setup
description: Set up an eval-first lab.md, project-local stack skills, and sealed end-to-end eval harness, or bump eval_version to fix a broken harness. Use when starting a /lab or repairing a sealed eval.
---

Create a repo's sealed eval harness, project-local stack standards, and `lab.md` before running bets, or repair a broken harness cleanly by bumping `eval_version`.

## Constraint taxonomy

Use stable short IDs across three kinds:
- `H1..` (`[HARD]`): non-negotiable goal or budget (latency, VRAM, privacy, accuracy floor).
- `S1..` (`[SOFT]`): inherited architectural or design choices—fair game to drop or replace.
- `W1..` (`[WORLD]`): external assumptions about what exists (models, APIs, libraries, hardware).

## Branch A: New lab (`lab.md` absent)

Read [`TEMPLATE.md`](TEMPLATE.md) for the `lab.md` schema and worked ML/AI example.

1. **Pin Goal and `[HARD]` constraints (`H#`).** Invoke `grilling` if the objective or hard budgets are fuzzy.
2. **Detect `Codebase Mode` & import project-local stack skills.**
   - Classify the repo as **`greenfield`** (personal/new repo) or **`team`** (existing/shared codebase with established layout or linters).
   - Discuss or inspect the repo's stack (e.g., `package.json`, `pyproject.toml`). For missing stack coding standards, use `find-skills` (`npx skills find <stack>`, preferring verified, high-install official sources), confirm picks with the user, and install **project-locally** (`-p`) so global context stays clean:
     - `greenfield` (or team wants committed skills): `npx skills add <owner/repo@skill> -p -y`
     - `team` (zero git diff for teammates): `npx skills add <owner/repo@skill> -p --no-lockfile --no-gitignore -y` and append the installed path to `.git/info/exclude`.
3. **Build and seal an end-to-end, architecture-agnostic eval first.** Score `inputs -> outputs` plus `[HARD]` budgets rather than intermediate pipeline stages, so radically different architectures compete on the same ruler. Run the Eval Command on the current state to verify it executes cleanly and record baseline metrics under `eval_version: v1`.
4. **Write repo-root `lab.md`** from `TEMPLATE.md`, recording `Stack & Standards` (`Codebase Mode`, stack, project-local skills, optional GitHub Issue link), `[SOFT]` (`S#`) and `[WORLD]` (`W#`) constraints, **Sealed Paths**, **Win Rule**, and the `v1` baseline run.

**Done when:** `lab.md` exists at repo root, the Eval Command ran cleanly against the baseline, and baseline metrics + `eval_version: v1` are logged.

## Branch B: Harness fix (`lab.md` exists, bug in Sealed Paths)

1. Explain the harness bug and confirm the exact edit to **Sealed Paths** with the user.
2. Apply the fix on the base branch, bump `eval_version` in `lab.md` (e.g. `v1 -> v2`), re-run the Eval Command against the current baseline, and append a new `BASELINE` row under the bumped version so scores across versions stay separate.
