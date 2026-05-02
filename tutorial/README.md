# Tutorial Annotations

The tutorial in this directory walks through checking the CBARA paper appendix using the toolkit. It shows what every output file looks like at every stage. It is a reference example, not a paper to be checked.

## What Is Canonical (Reusable Across All Papers)

- The bootstrap process (Mode A → CHECK_PLAN.md + EXECUTION_ORDER.md)
- The proof-unit check template: step table, dependency table, issues with severity
- The FINAL_REPORT.md structure: executive summary → verified results → open issues → conditional results → recommended repairs → final judgment
- The severity system: S0 (fatal) through S3 (minor)
- The confidence system: High / Medium / Low
- The Pass 0-5 framework (indexing → critical path → support lemmas → global consistency → adversarial → final report)

## What Is Paper-Specific (Adapt for Each Paper)

- **Phase count**: CBARA's dependency structure required 8 execution phases (0-7). Your paper will have a different number of phases, depending on dependency depth. In the canonical system, Phases 0-N cover Passes 0-2. Passes 3-5 are the same for all papers.
- **Section naming**: CBARA's 04_local_checks/ uses section_A_structure/, section_B_main_theorems/, etc. Name your subdirectories to match your paper's actual appendix sections.
- **Directory layout**: The tutorial's flat teaching layout (0-before/, 1-check-plan/, 2-phase-output/, 3-final-report/) exists for exposition only. In production, outputs go inside the numbered audit/ structure.

## Where the Tutorial Differs from Canonical

| Tutorial convention | Canonical convention |
|---|---|
| `my-paper/` root | `papers/<paper-name>/` |
| CHECK_PLAN + EXECUTION_ORDER in `1-check-plan/` dir | At paper root: `papers/<name>/CHECK_PLAN.md` |
| Flat output layout (1-check-plan/, 2-phase-output/, etc.) | Numbered audit subdirectories (01_index/, 02_ledgers/, ... 06_reports/) |

## Phase-to-Pass Mapping (CBARA-Specific)

The walkthrough uses 8 CBARA-specific phases. Here is how they map to canonical passes:

| Tutorial Phase | Canonical Pass |
|---|---|
| Phase 0 (Indexing) | Pass 0 |
| Phase 1 (Foundations) | Pass 1 |
| Phases 2-7 (Escalating complexity) | Pass 1-2 |
| Global Consistency | Pass 3 |
| Adversarial Review | Pass 4 |
| Final Report | Pass 5 |
