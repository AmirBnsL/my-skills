---
name: git-workflow
description: Apply structured Conventional Commits with optional lab.md trailers, open PRs using the /pr template with eval evidence, and link GitHub Issues/specs without duplicating lab.md. Use when committing, opening PRs, or landing a winning /lab bet.
---

Unified Git commit, PR, and GitHub Issue structure compatible with both `/lab` and the Matt Pocock issue/spec stack (`/wayfinder`, `/to-spec`, `/to-tickets`, `/pr`).

## 1. Structured Commits

Use Conventional Commits with an imperative subject (≤ 72 chars):

```text
<type>(<scope>): <imperative summary>
```

Types: `feat`, `fix`, `perf`, `refactor`, `test`, `eval`, `docs`, `chore`.

When a commit relates to a `/lab` run or GitHub issue, append structured trailers:

```text
Lab-Exp: EXP-### (optional: retires S#)
Eval-Version: v1 | <concise baseline -> measured delta>
Refs: #<issue>  (or Closes #<issue>)
```

For high-frequency inner-loop attempts in `lab-tune`, use compact subjects (`tune(<scope>): <atomic change>`) and offer to squash into a clean summary commit before opening a PR.

## 2. Pull Requests (`gh pr create`)

1. Verify the target repo before pushing or opening a PR (`gh repo view --json nameWithOwner`; in forks, confirm the target so PRs never open against an upstream repo by accident).
2. Draft the body with the **`pr`** skill template (`Summary`, `Evidence`, `Merge Danger`):
   - **Summary**: minimal diagram, file tree, or diff-sketch of the architectural change.
   - **Evidence**: for `/lab` wins, populate `Before` (baseline) and `After` (measured) with the exact sealed eval numbers + `eval_version` from `lab.md`.
   - **Merge Danger**: state `one-way` or `two-way` door (explicitly calling out any retired/changed `S#` constraint) and blast radius.
   - Include `Lab-Exp: EXP-###` and `Refs #N` / `Closes #N` when applicable.

## 3. GitHub Issues & Matt Pocock Stack Bridge

- **Auto-detect tracker:** honor `docs/agents/issue-tracker.md` if `/setup-matt-pocock-skills` configured it; otherwise infer GitHub from `git remote -v` via `gh` (stay local-only if there is no remote).
- **Clear ownership boundary:** `lab.md` is the single source of truth for constraints (`H#`/`S#`/`W#`), experiments, and `blocked_by` nogoods. GitHub Issues own specs (`/to-spec`), tracer-bullet tickets (`/to-tickets` with native `blocked-by` edges), optional parent `lab` / `wayfinder:map` issue links, and winning PRs.
- **Spike-to-production handoff:** when a `WON` bet is a minimal architectural spike that needs multi-module productionizing, hand off into `/to-spec` → `/to-tickets` rather than overloading the experiment branch.
