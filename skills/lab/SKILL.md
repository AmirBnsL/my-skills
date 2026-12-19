---
name: lab
description: Orchestrate a two-loop constraint-aware experiment system via lab-setup, lab-reframe, lab-eval, and lab-tune.
disable-model-invocation: true
argument-hint: "optional note: constraint change, hunch, or new capability"
---

Minimal root orchestrator for a two-loop experiment system backed by repo-root `lab.md`. Load each child skill only when entering its phase so implementation details stay out of context during reframing.

## Routing (auto-detect from repo root)

Check whether `lab.md` exists at repo root:

1. **No `lab.md`** → invoke **`lab-setup`** (passes any initial idea from the user). Stop after Setup unless the user asks to run the first bet now.
2. **`lab.md` exists** → run one cycle:
   - **Outer loop — Reframe & Propose:** invoke **`lab-reframe`** (passing any user note, constraint/world change, or hunch). **Pause at Checkpoint 1** until the user picks a bet and mode.
   - **Execute chosen mode:**
     - Structural / single bet → invoke **`lab-eval`** (single-bet Git ratchet → Checkpoint 2 on `WON`).
     - Bounded AFK optimization inside current `S#` → invoke **`lab-tune`** (inner hill-climber → `.lab/runs.tsv` → escalates back to **`lab-reframe`** on a 3-miss plateau).

## Tree map

- `lab-setup` — eval-first init (`lab.md` + project-local stack skills + sealed end-to-end eval + baseline) and `eval_version` harness fixes (uses `grilling`, `find-skills`)
- `lab-reframe` — constraint updates, `blocked_by` unblocking, pre-mortem, and Local + Constraint-Breaker proposals (uses `research`, `zotero`, `context7`, `obsidian` on demand)
- `lab-eval` — single-bet `lab/<slug>` Git ratchet, 2-retry crash budget, `WON`/`KILLED` + `blocked_by` logging (uses `prototype`, `git-workflow`, `codebase-design` on demand)
- `lab-tune` — bounded AFK inner hill-climber (`commit → eval → keep/reset`), `.lab/runs.tsv`, 3-miss stuck bridge back to `lab-reframe` (uses `git-workflow`)
- `git-workflow` — Conventional Commits with lab trailers, `/pr`-backed `gh pr create` with eval evidence, and GitHub Issue / Matt Pocock stack bridge
