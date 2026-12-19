# my-skills

Personal agent skills packaged in the open `SKILL.md` format (compatible with Claude Code, Antigravity CLI, Codex, OpenCode, Cursor, and `npx skills`).

## Install

Install from GitHub on any machine:

```bash
npx skills add AmirBnsL/my-skills
```

Or install an individual skill:

```bash
npx skills add AmirBnsL/my-skills@lab
```

For local development (editable symlinks into `~/.agents/skills/` and `~/.gemini/config/skills/`):

```bash
git clone https://github.com/AmirBnsL/my-skills.git
cd my-skills
./install.sh
```

## Skills

### `/lab` — Two-Loop Constraint-Aware Experiment System

A minimal user-invoked orchestrator backed by repo-root `lab.md` that separates `[HARD]` (`H#`), `[SOFT]` (`S#`), and `[WORLD]` (`W#`) constraints, forces **Constraint-Breaker** bets alongside local optimization, runs sealed end-to-end evals on Git ratchet branches, and logs `blocked_by` nogoods that automatically surface as `[UNBLOCKED]` when constraints change.

| Skill | Invocation | Role |
|---|---|---|
| [`lab`](skills/lab/SKILL.md) | User-invoked (`/lab`) | Thin root orchestrator; auto-detects setup vs experiment cycle |
| [`lab-setup`](skills/lab-setup/SKILL.md) | Model-invoked | Eval-first init (`lab.md`, project-local stack skills via `npx skills add -p`, sealed end-to-end eval + baseline) and `eval_version` harness fixes |
| [`lab-reframe`](skills/lab-reframe/SKILL.md) | Model-invoked | Outer loop: constraint updates, `blocked_by` unblocking, pre-mortem, Local + Constraint-Breaker proposals |
| [`lab-eval`](skills/lab-eval/SKILL.md) | Model-invoked | Single-bet `lab/<slug>` Git ratchet, 2-retry crash budget, `WON`/`KILLED` + `blocked_by` logging |
| [`lab-tune`](skills/lab-tune/SKILL.md) | Model-invoked | Inner AFK hill-climber (`.lab/runs.tsv`, bounded iterations) with 3-miss stuck bridge back to `lab-reframe` |
| [`git-workflow`](skills/git-workflow/SKILL.md) | Model-invoked | Conventional Commits with lab trailers, `/pr`-backed `gh pr create` with eval evidence, and GitHub Issue / Matt Pocock stack bridge |
