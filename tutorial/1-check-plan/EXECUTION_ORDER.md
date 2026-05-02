# CBARA Appendix Proof Check — Execution Order & Parallelism

## Dependency Map

```
                    ┌─────────────────────────────────────────────┐
                    │  A: Notation + Structure (1957-2097)        │
                    └─────────────────────────────────────────────┘
                                       │
                    ┌──────────────────┼──────────────────┐
                    ▼                  ▼                  ▼
          ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
          │ D1: Transition   │  │ D2: Kernel      │  │ I: Additional   │
          │ Kernel Def (2578)│  │ Continuity (2684)│  │ Lemmas (7891)   │
          └─────────────────┘  └─────────────────┘  └─────────────────┘
                    │                  │
                    ▼                  ▼
          ┌─────────────────┐  ┌─────────────────┐
          │ D3: Technical   │  │ H1: Wasserstein  │
          │ Lemmas (2841)   │  │ + Coupling Defs  │
          └─────────────────┘  │ (6069-6154)      │
                    │           └─────────────────┘
                    ▼                  │
          ┌─────────────────┐  ┌──────┴──────┐
          │ D4: Negative    │  ▼             ▼
          │ Feedback (3040) │ H2: Kernel     H3: Function
          └─────────────────┘ Lemmas (6154)  Lemmas (6522)
                    │           │             │
                    ▼           └──────┬──────┘
          ┌─────────────────┐         ▼
          │ D5: Drift        │ H4: Simultaneous
          │ Condition (3124) │ Ergodicity (6773)
          └─────────────────┘         │
                    │           ┌──────┴──────┐
                    ▼           ▼             ▼
          ┌─────────────────┐ H5: LLN       H6: Geometric
          │ D6: Small Set   │ Lemmas (7409)  Ergodicity (7827)
          │ Condition (3354) │               │
          └─────────────────┘               │
                    │                       │
                    ▼                       │
          ┌─────────────────┐              │
          │ D7: Ergodicity  │◄─────────────┘
          │ Application(4025)│
          └─────────────────┘
                    │
          ┌─────────┼─────────┬─────────────────┐
          ▼         ▼         ▼                 ▼
    ┌──────────┐ ┌──────┐ ┌──────────┐  ┌──────────────┐
    │ D8: Param│ │F: Var│ │E: Est    │  │G2: Hölder    │
    │ Update   │ │Form  │ │Lemmas    │  │h,F,G,H       │
    │ (4168)   │ │(5010)│ │(4387)    │  │(5560)        │
    └──────────┘ └──────┘ └──────────┘  └──────────────┘
                                        │
                    ┌───────────────────┘
                    ▼
          ┌─────────────────┐
          │ G1: Lemma CLT    │
          │ Proof (5289)     │ ← Gate for all CLT theorems
          └─────────────────┘
                    │
      ┌─────────────┼─────────────┬──────────────────┐
      ▼             ▼             ▼                  ▼
┌───────────┐ ┌──────────┐ ┌───────────┐  ┌──────────────────┐
│ B: Bounded│ │B: LLN    │ │B: CLT     │  │B: Estimation CLT │
│ ness(2106)│ │(2164)    │ │(2251)     │  │(2458)            │
└───────────┘ └──────────┘ └───────────┘  └──────────────────┘
                                              │
                    ┌─────────────────────────┘
                    ▼
          ┌─────────────────┐
          │ C: IPW Proof    │
          │ (2530)          │
          └─────────────────┘
```

## Phase Plan

### Phase 0 — Pre-check (before any proof checking)

| ID | Task | Lines | Effort |
|---|---|---|---|
| P0.1 | Build theorem/lemma/definition inventory from grep output | — | low |
| P0.2 | Cross-reference: do all `\ref{}` in appendix resolve? | — | low |
| P0.3 | Build initial notation ledger from Section A + body I.10 | — | low |

**All three can run in parallel.**

---

### Phase 1 — Foundations (no appendix-internal dependencies)

| ID | Proof Unit | Lines | Key Content | Depends On |
|---|---|---|---|---|
| P1.1 | **A: Notation + Structure Overview** | 1957-2097 | V-norms, $P_\theta$ notation, signed measures, metrics | body only |
| P1.2 | **D1: Transition Kernel Definition** | 2578-2683 | Lemma `transition_kernel`: $\mathbb{E}[h(\Lambda_{n+1})\mid\mathcal{F}_n] = P_{\theta_n}(\Lambda_n, h)$ | body Lemma 5.1 |
| P1.3 | **D2: Transition Kernel Continuity** | 2684-2840 | Lemma `continuity_transition_kernels`: coupled robust Lipschitz with $L_P$ | Assumption `lipschitz_continuity_functions_kernels` |
| P1.4 | **I: Additional Lemmas** | 7891-8079 | Martingale large deviation (Lésigne 2001), auxiliary results | external only |

**All four can run in parallel.** These define the core objects everyone else uses. P1.3 is the most important — it establishes the key innovation.

---

### Phase 2 — Markov Chain Theory (depends on Phase 1)

| ID | Proof Unit | Lines | Key Content | Depends On |
|---|---|---|---|---|
| P2.1 | **H1: Wasserstein + Coupling Definitions** | 6069-6154 | Robust Wasserstein metric, coupled robust Lipschitz (formal), family robust Lipschitz | P1.1 |
| P2.2 | **H2: Kernel Lemmas** | 6154-6521 | 3 lemmas + Theorem + Corollary `n_step`. $L_P \to nL_P$, $\tau$ gains $n(n-1)L_P^2/2$ | P2.1, P1.3 |
| P2.3 | **H3: Function Lemmas** | 6522-6773 | Local Hölder continuity def, Lemma + Corollary on function continuity | P2.1 |
| P2.4 | **D3: Technical CBARA Lemmas** | 2841-3040 | 8 lemmas on CBARA-specific properties | P1.2, P1.3 |

**P2.2, P2.3, P2.4 run in parallel** (all depend on Phase 1, but not on each other).
P2.1 must complete before P2.2 and P2.3.

---

### Phase 3 — Drift, Small Set, Ergodicity (depends on Phase 2)

| ID | Proof Unit | Lines | Key Content | Depends On |
|---|---|---|---|---|
| P3.1 | **D4: Negative Feedback Proof** | 3040-3124 | Lemma `all_negative_feedback`: allocation function reduces imbalance | P2.4 |
| P3.2 | **D5: Drift Condition Proof** | 3124-3354 | Lemma `drift_condition_inequality`: $(P_\theta V^\alpha)(\Lambda) \leq \beta_\alpha V^\alpha + b_\alpha$ | P3.1 |
| P3.3 | **H4: Simultaneous Ergodicity** | 6773-7408 | Assumption 6806 + 3 Theorems: V-norm convergence, invariant prob Hölder, LLN for averages | P2.2, P2.3 |

**P3.1 → P3.2 must be sequential.** P3.3 can run in parallel with P3.1+P3.2.

P3.3 is the **largest single unit** (~635 lines). The three theorems inside it are sequential (Thm 1 → Thm 2 → Thm 3).

---

### Phase 4 — Small Set + Ergodicity Application (depends on Phase 3)

| ID | Proof Unit | Lines | Key Content | Depends On |
|---|---|---|---|---|
| P4.1 | **D6: Small Set Condition Proof** | 3354-4025 | Lemma `for_simultaneous_small_set_condition` + density lowerbound sub-lemma | P3.1 |
| P4.2 | **D7: Ergodicity Application** | 4025-4168 | Lemma `application_simultaneous_geometric_ergodicity`: verifies Assumption 6806 | P3.2, P4.1, P3.3 |
| P4.3 | **H5: LLN Lemmas** | 7409-7827 | Lemma `convergence_average_enter` + Lemma `convergence_average` | P3.3 |
| P4.4 | **H6: Simultaneous Geometric Ergodicity** | 7827-7890 | Lemma for simultaneous geometric ergodicity | P3.3 |

**P4.1 and P4.3 can run in parallel.** P4.2 requires P4.1. P4.4 depends only on P3.3.

---

### Phase 5 — CLT Preparation (depends on Phase 3-4)

| ID | Proof Unit | Lines | Key Content | Depends On |
|---|---|---|---|---|
| P5.1 | **F: Allocation Form Lemmas** | 5010-5288 | Lemma `expectation_pi_h` (expectation under $\pi_\theta$) + Lemma `expression_variance` (explicit variance) | P4.2, P3.3 |
| P5.2 | **E: Estimation Lemmas** | 4387-5009 | M-estimation consistency, asymptotic normality, IPW properties lemmas | P4.3 |
| P5.3 | **D8: Parameter Update Proof** | 4168-4386 | Lemma `allocation_parameter_update` | P4.3 |
| P5.4 | **G2: Hölder Continuity of h, F, G, H** | 5560-6068 | 4 lemmas on Hölder continuity of CLT component functions | P3.3, P2.2 |

**All four can run in parallel.** Each depends only on Phase 3-4 results.

---

### Phase 6 — CLT Core (depends on Phase 5)

| ID | Proof Unit | Lines | Key Content | Depends On |
|---|---|---|---|---|
| P6.1 | **G1: Lemma CLT Proof** | 5289-5560 | $T_{N,1}+T_{N,2}+T_{N,3}+T_{N,4}$ decomposition, conditional variance, Lindeberg | P5.1, P5.2, P5.4 |

**This is the single most important proof unit.** Gate for all CLT theorems.

---

### Phase 7 — Main Theorems (depends on Phase 6 and earlier)

| ID | Theorem | Lines | Depends On |
|---|---|---|---|
| P7.1 | **B: boundedness** | 2106-2163 | P3.2 |
| P7.2 | **B: additional_covariate_LLN** | 2164-2250 | P4.3 |
| P7.3 | **B: conditional_allocation_ratio** | 2324-2422 | P4.3 |
| P7.4 | **B: additional_covariate_CLT** | 2251-2323 | P6.1, P5.1 |
| P7.5 | **B: estimation_consistency** | 2423-2434 | P5.2, P4.3 |
| P7.6 | **B: estimation_difference** | 2434-2458 | P5.2 |
| P7.7 | **B: estimation_asymptotic_normality** | 2458-2487 | P6.1, P5.2, P5.1 |
| P7.8 | **B: alloc_update_weak** | 2487-2508 | P5.3 |
| P7.9 | **B: alloc_update_strong** | 2508-2529 | P5.3, P7.5, P7.6 |
| P7.10 | **C: IPW_estimator** | 2538-2569 | P6.1, P5.1 |

**Parallelism in Phase 7**:
- Group A (boundedness/LLN): P7.1, P7.2, P7.3 — can run after Phase 3-4
- Group B (estimation): P7.5, P7.6, P7.8 — can run after Phase 5
- Group C (CLT results): P7.4, P7.7 — need Phase 6
- Group D (final): P7.9, P7.10 — need Group B + C

---

## Parallelism Summary

| Phase | Parallel Units | Gate |
|---|---|---|
| 0 | P0.1 ‖ P0.2 ‖ P0.3 | — |
| 1 | P1.1 ‖ P1.2 ‖ P1.3 ‖ P1.4 | — |
| 2 | P2.2 ‖ P2.3 ‖ P2.4 | P2.1 done |
| 3 | (P3.1→P3.2) ‖ P3.3 | P2 done |
| 4 | P4.1 ‖ P4.3 ‖ P4.4 | P3 done |
| 5 | P5.1 ‖ P5.2 ‖ P5.3 ‖ P5.4 | P3+P4 done |
| 6 | P6.1 (solo) | P5 done |
| 7 | P7.1+P7.2+P7.3 ‖ P7.5+P7.6+P7.8 ‖ P7.4+P7.7 ‖ P7.9+P7.10 | Phase 6 |

## Suggested Batch Execution

For practical work sessions, group into ~12 batches:

```
Session 1:  Phase 0 (indexing, 3 parallel tasks)
Session 2:  Phase 1 (foundations, 4 parallel units) 
Session 3:  Phase 2 (Markov chain + technical lemmas, 4 parallel units)
Session 4:  Phase 3 (drift + ergodicity, 3 units: 2 sequential + 1 parallel)
Session 5:  Phase 4 (small set + LLN lemmas, 4 parallel units)
Session 6:  Phase 5 (CLT prep, 4 parallel units)
Session 7:  Phase 6 (Lemma CLT, solo — most critical)
Session 8:  Phase 7 Group A (boundedness + LLN theorems, 3 parallel)
Session 9:  Phase 7 Group B (estimation + update theorems, 3 parallel)
Session 10: Phase 7 Group C+D (CLT theorems + IPW, 4 parallel)
Session 11: Global consistency (Pass 3 — notation drift, assumption propagation)
Session 12: Adversarial review (Pass 4) + Final report (Pass 5)
```

Sessions 2, 5, 8, 9, 10 have highest parallelism and can use multiple agents simultaneously.
