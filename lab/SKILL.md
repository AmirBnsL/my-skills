---
name: lab
description: Orchestrate a constraint-aware hypothesis and sealed-eval experiment loop via lab-setup, lab-reframe, and lab-eval.
disable-model-invocation: true
argument-hint: "optional note: constraint change, hunch, or new capability"
---

Minimal root orchestrator for constraint-aware experiment loops backed by repo-root `lab.md`. Load each child skill only when entering its phase so implementation details stay out of context during reframing.

## Routing (auto-detect from repo root)

Check whether `lab.md` exists at repo root:

1. **No `lab.md`** → invoke **`lab-setup`** (passes any initial idea from the user). Stop after Setup unless the user asks to run the first bet now.
2. **`lab.md` exists** → run one cycle:
   - **Phase 1 — Reframe & Propose:** invoke **`lab-reframe`** (passing any user note, constraint/world change, or hunch). **Pause at Checkpoint 1** until the user picks a bet.
   - **Phase 2 — Implement, Eval & Verdict:** invoke **`lab-eval`** for the chosen bet. **Pause at Checkpoint 2** only if the bet wins (before merging or editing `Constraints`).

## Tree map

- `lab-setup` — eval-first init (`lab.md` + sealed end-to-end eval + baseline) and `eval_version` harness fixes (uses `grilling`)
- `lab-reframe` — constraint updates, `blocked_by` unblocking, and Local + Constraint-Breaker proposals (uses `research`, `zotero`, `context7`, `obsidian` on demand)
- `lab-eval` — `lab/<slug>` Git ratchet, sealed eval execution, `WON`/`KILLED` + `blocked_by` logging (uses `prototype` on demand)
