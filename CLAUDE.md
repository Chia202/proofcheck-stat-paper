# proofcheck-stat-paper

Toolkit for systematically checking proofs in statistics / ML-theory paper appendices using coding agents.

## Workspace

```
papers/<paper-name>/
  paper.tex                       # LaTeX source (user provides this)
  CHECK_PLAN.md                   # Proof architecture + verification strategy
  EXECUTION_ORDER.md              # Dependency-ordered phased plan
  audit/
    01_index/                     # Theorem inventory, cross-ref audit, equation index
    02_ledgers/                   # Notation, assumption, constants ledgers
    03_dependencies/              # Dependency graph
    04_local_checks/              # Per-section proof-unit checks
    05_adversarial/               # Hidden assumptions, counterexamples
    06_reports/                   # Issue log, FINAL_REPORT.md, PROGRESS.md
```

All outputs go in `papers/<paper-name>/audit/`. Never modify toolkit files at root.

## Quick Start: What to Say

| User says | Agent does |
|---|---|
| "Check the appendix proofs in `papers/<name>/paper.tex`" | Full workflow: read guideline + workflow → bootstrap → execute Pass 0-5 |
| "Bootstrap a check plan for `papers/<name>/paper.tex`" | Generate CHECK_PLAN + EXECUTION_ORDER only, stop for human review |
| "Re-check `papers/<name>/` after author revisions" | Re-read paper, diff changes, update prior checks, re-run affected passes |
| "Quick-check the appendix in `papers/<name>/paper.tex`" | Minimal pass: inventory → critical chain → hidden assumptions → issue log (skip full local checks) |

## How It Works: Pass 0-5

| Pass | Name | What happens | Key artifacts |
|---|---|---|---|
| 0 | Indexing | Extract all theorems/lemmas/definitions, cross-ref audit, notation ledger | `01_index/`, `02_ledgers/` |
| 1 | Critical Path | Check main-chain lemmas in dependency order, find blockers early | `04_local_checks/` (critical units) |
| 2 | Support Lemmas | Check remaining proof units, constants ledger, event ledger | `04_local_checks/` (remaining units) |
| 3 | Global Consistency | Notation drift, assumption propagation, circularity, theorem assembly | `03_dependencies/`, updated ledgers |
| 4 | Adversarial Review | Counterexamples, boundary cases, hidden assumptions, external theorem misuse | `05_adversarial/` |
| 5 | Final Report | Synthesize everything: verified, conditional, open issues, verdict | `06_reports/FINAL_REPORT.md` |

Within Passes 0-2, workflow.md uses paper-specific "Phases" for dependency-ordered execution batching. Passes 3-5 are cross-cutting (same for every paper). See guideline.md §5 for the detailed Stage-to-Pass mapping.

## Reference Documents

| File | Audience | Purpose | When to read |
|---|---|---|---|
| `guideline.md` | Human + Agent | Principles, severity (S0-S3), 19 failure patterns, all templates | Read first — the reference manual |
| `workflow.md` | Human + Agent | Execution methodology, paper-type adaptations, workspace setup | Read second — bridges principles to execution |
| `bootstrap.md` | Agent | Prompt templates for generating CHECK_PLAN + EXECUTION_ORDER | Run (don't just read) when bootstrapping a new paper. Mode A = fully automatic; Mode B = human provides knowledge block |
| `tutorial/` | Human | CBARA paper walkthrough — shows what every output looks like | Reference, not a paper to check. Adapt structure to each paper |

## Severity System

- S0 — Fatal: main theorem does not follow
- S1 — Major: missing/incorrect step, likely repairable
- S2 — Moderate: local ambiguity
- S3 — Minor: typo, unclear notation

## Key Principles

- Evidence first: cite exact line numbers and equation labels
- Small proof units: one lemma/theorem per agent invocation
- No silent repairs: if a fix is needed, state it separately
- Conditionally verified: mark as such if upstream dependencies are unchecked
- Be honest about unchecked scope in the final report
- Follow the pass order: do not skip Pass 0 (indexing) or Pass 3 (global consistency)

## Notes for the Agent

- The tutorial shows one specific paper (CBARA). Adapt the phase count, section names, and directory layout to the paper you are checking.
- For paper-type-specific adaptations (asymptotic, concentration, optimization, Markov chain, M-estimation), see `workflow.md` §10.
- When in doubt about a proof step, consult the 19 common failure patterns in `guideline.md` §19.
- Before starting any checking, ensure CHECK_PLAN.md and EXECUTION_ORDER.md exist (generated via bootstrap or manually).
- For multi-session checks, use `templates/PROGRESS.md` to track progress between sessions.
- Requirements: LaTeX source of the paper, git (for version-tracking check outputs).
