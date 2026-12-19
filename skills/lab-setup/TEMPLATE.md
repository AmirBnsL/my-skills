# `lab.md` Template & Worked Example

Disclosed reference for [`SKILL.md`](SKILL.md). Consult during **Setup** when creating a repo's `lab.md`.

---

## Blank Template (domain-agnostic)

Copy into repo-root `lab.md` and fill in during Setup:

```markdown
# Lab: <Project / Problem Name>

## Goal

<One or two sentences: the end-to-end outcome this lab optimizes for.>

## Stack & Standards

- **Codebase Mode**: `greenfield` | `team` *(team: existing repo linters, conventions, and folder structure win unconditionally; imported skills apply only to newly written code where the repo has no convention)*
- **Stack**: `<languages / frameworks>`
- **Project Skills**: `<project-local skills installed via npx skills add -p, loaded only when editing matching files; or "none">`
- **Tracker Link**: `<optional GitHub Issue / wayfinder:map #N, or local-only>`

## Constraints

### Hard (`H#` — non-negotiable invariants)
| ID | Constraint | Rationale | Status |
|---|---|---|---|
| H1 | <e.g., p95 latency <= 800 ms> | <why this is fixed> | ACTIVE |

### Soft (`S#` — inherited choices, fair game to challenge)
| ID | Choice | Rationale (when chosen) | Status |
|---|---|---|---|
| S1 | <e.g., 3-stage pipeline A -> B -> C> | <original reason, date> | ACTIVE |

### World (`W#` — external assumptions about capabilities/ecosystem)
| ID | Assumption | Verified | Status |
|---|---|---|---|
| W1 | <e.g., No local model meets X under Y GB> | YYYY-MM-DD | ACTIVE |

## Sealed Eval Harness

- **eval_version**: `v1`
- **Eval Command**: `<single reproducible command>`
- **Sealed Paths**: `<paths read-only during bets, e.g., eval/, benchmarks/dataset.jsonl>`
- **Win Rule**: <satisfy all `H#` + primary metric improvement over baseline>
- **Baseline (`v1`)**: `<commit SHA>` — `<key measured metrics>` (log: `.lab/runs/baseline-v1.log`)

## Experiment Log

| ID | Date | Hypothesis | Touches | Eval | Metrics vs Baseline | Ref | Verdict | `blocked_by` |
|---|---|---|---|---|---|---|---|---|
| EXP-000 | YYYY-MM-DD | Baseline | — | v1 | <baseline metrics> | `<sha>` | BASELINE | — |
```

---

## Worked Example (ML/AI Pipeline)

Shows an end-to-end, architecture-agnostic eval letting a single omni model compete directly against an inherited `STT + VLM + TTS` pipeline, plus a `W#` update unblocking a previously killed bet.

```markdown
# Lab: Local Voice+Vision Assistant

## Goal

Answer spoken questions about a live camera frame with natural spoken replies on a single consumer GPU.

## Stack & Standards

- **Codebase Mode**: `greenfield`
- **Stack**: Python 3.12 (`uv`), PyTorch
- **Project Skills**: `python-best-practices` (project-local, loaded when editing `.py`)
- **Tracker Link**: `Refs #12`

## Constraints

### Hard (`H#` — non-negotiable invariants)
| ID | Constraint | Rationale | Status |
|---|---|---|---|
| H1 | End-to-end time-to-first-audio (TTFA) p95 <= 800 ms | Conversational turn-taking threshold | ACTIVE |
| H2 | Peak VRAM <= 12 GB (fully local, zero cloud calls) | Target single-GPU deployment + privacy | ACTIVE |
| H3 | Task accuracy >= 0.85 on sealed 100-clip eval set | Minimum useful answer quality | ACTIVE |

### Soft (`S#` — inherited choices, fair game to challenge)
| ID | Choice | Rationale (when chosen) | Status |
|---|---|---|---|
| S1 | 3-stage pipeline: Whisper STT -> VLM -> Kokoro TTS | Modular components available at project start (2026-08) | RETIRED (2026-12-18; replaced by EXP-003) |

### World (`W#` — external assumptions about capabilities/ecosystem)
| ID | Assumption | Verified | Status |
|---|---|---|---|
| W1 | No open-weight omni (image+audio->audio) model fits <= 12 GB VRAM at >= 0.85 accuracy | 2026-12-18 | UPDATED (2026-12-18; 4B Q4 omni checkpoint released) |

## Sealed Eval Harness

- **eval_version**: `v1`
- **Eval Command**: `uv run python eval/run_e2e.py --dataset eval/clips_100.jsonl --out .lab/runs/latest.log`
- **Sealed Paths**: `eval/run_e2e.py`, `eval/clips_100.jsonl`, `eval/judge_rubric.md`
- **Win Rule**: All `H1`–`H3` pass; lower TTFA p95 wins ties, higher task accuracy breaks ties within 50 ms.
- **Baseline (`v1`)**: `a1b2c3d` — TTFA p95 `1180 ms`, Peak VRAM `9.4 GB`, Accuracy `0.86` (log: `.lab/runs/baseline-v1.log`)

## Experiment Log

| ID | Date | Hypothesis | Touches | Eval | Metrics vs Baseline | Ref | Verdict | `blocked_by` |
|---|---|---|---|---|---|---|---|---|
| EXP-000 | 2026-12-01 | Baseline (`STT + VLM + TTS`) | `S1` | v1 | TTFA 1180ms, 9.4GB, acc 0.86 | `a1b2c3d` | BASELINE | — |
| EXP-001 | 2026-12-03 | Stream VLM tokens into TTS per clause (Local) | inside `S1` | v1 | TTFA 890ms (-290ms), 9.5GB, acc 0.86 | `.lab/runs/exp-001.log` | KILLED | `H1` |
| EXP-002 | 2026-12-04 | Replace 3-stage pipeline with 8B omni model (Constraint-Breaker) | drops `S1`, tests `W1` | v1 | OOM at 15.8GB | `.lab/runs/exp-002.log` | KILLED | `H2`, `W1` |
| EXP-003 | 2026-12-18 | [UNBLOCKED by W1] Single 4B Q4 omni model (Constraint-Breaker) | drops `S1`, uses updated `W1` | v1 | TTFA 430ms (-750ms), 7.8GB, acc 0.89 | `e4f5a6b` | WON | — |
```
