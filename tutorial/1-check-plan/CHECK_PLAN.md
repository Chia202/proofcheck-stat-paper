# CBARA Appendix Proof Check — Execution Plan

## Context

- **Paper**: CBARA (Covariate-Balanced-and-Adjusted Response-Adaptive Randomization)
- **File**: `flat.tex` (~8359 lines, pdflatex, 142 pages)
- **Prior review**: `technical_review_report.md` covered body text (lines 159-1956) — 2 passes, found 4 issues (1 Medium, 3 Low), 0 formula errors
- **Scope of this check**: Appendix proofs (lines 1957-end, ~6400 lines)

---

## Part A: Proof Architecture Understanding

### A.1 What CBARA Does

CBARA simultaneously:
1. **Balances covariates** across treatment groups (like CAR procedures)
2. **Adapts the targeted allocation ratio** as data accumulate (like CARA procedures)

Imbalance vector: $\Lambda_n = \sum_{i=1}^n \frac{(T_i - \rho_{i-1}(X_i)) \phi(X_i)}{\rho_{i-1}(X_i)(1-\rho_{i-1}(X_i))}$

Allocation function (Eq. 797, negative feedback): $g_\theta(\Lambda, X) = \rho_\theta(X) - \frac{p_\theta \phi(X)^T \Lambda}{\max\{\|\phi(X)\|/[\rho_\theta(X)(1-\rho_\theta(X))],C_\theta\} \max\{\|\Lambda\|,C_\Lambda\}}$

### A.2 Three Core Components

**A. Covariate Imbalance and Allocation Function** (lines 277-327): $\Lambda_n$, $\Psi_n$, $g_\theta$ with $\rho_\theta(1-\rho_\theta)$ weighting critical for variance optimality.

**B. Model Parameter Estimation** (lines 333-362): IP-weighted M-estimation using $\rho_\theta$ (not $g_\theta$) as propensity score. Breaks martingale structure but preserves robustness under model misspecification.

**C. Allocation Parameter Update Mechanism** (lines 368-449): Distinguishes $\eta_n$ (estimate) from $\theta_n$ (allocation parameter). Two mechanisms: Increasingly Rare Update (sparse steps) and Clipped Update (capped step size).

### A.3 Dependency Graph (from intro Figure lines 406-442)

```
Theorem: allocation_update_weak     →  Assumption: weak_diminishing_adaptation    →  Theorems: LLN, cond_alloc_ratio
Theorems: estimation_consistency,   ↘
         estimation_difference      →  Assumption: strong_diminishing_adaptation  →  Theorems: CLT, estimation_CLT
Theorem: allocation_update_strong  ↗
```

**Arrow meaning**: B's condition is A, or B can be derived from A. **No circular dependency**.

### A.4 Core Proof Strategy (Section 5, lines 1525-1887)

**Challenge**: CBARA is not Markovian ($\theta_n$ varies), but we need Markov chain tools.
**Solution**: Pseudo-Markov chain + Poisson equation decomposition.

**Step 1 — Transition kernel connection**: Define $P_\theta$ for fixed $\theta$. Lemma: $\mathbb{E}[h(\Lambda_{n+1}) \mid \mathcal{F}_n] = P_{\theta_n}(\Lambda_n, h)$.

**Step 2 — Poisson decomposition**:
$$\sum \mathrm{Term}_n = \underbrace{\sum[\mathrm{Term}_n - \mathbb{E}[\mathrm{Term}_n \mid \mathcal{F}_{n-1}]]}_{\text{martingale 1}} + \underbrace{\sum h_{\theta_n}(\Lambda_n)}_{\text{dependent}}$$

Poisson: $\hat{h}_\theta - P_\theta\hat{h}_\theta = h_\theta - \pi_\theta h_\theta$ decomposes the dependent term into martingale 2 + remaining term.

**Step 3 — Remaining term control** (key innovation): The $V$-norm fails for CBARA because changing $\theta$ changes both probability AND destination state. New discrepancy: **Coupled Robust Lipschitz Continuity** (Definition 1710). With it, one-step kernel difference → $n$-step (Corollary 1749, $L_P \to nL_P$, $\tau$ gains $n(n-1)L_P^2/2$) → Poisson solution difference (split series into polynomial finite + exponential tail). Result: $|\hat{h}_\theta - \hat{h}_{\theta'}| = O(d(\theta,\theta')^\alpha)$.

**Step 4 — Explicit variance**: Special form $h_\theta(\Lambda) = \mathbb{E}_X[(g_\theta - \rho_\theta)f_\theta(X)]$ yields explicit Poisson solution → closed-form variance. Conditional variance function does NOT have this form.

### A.5 Boundedness (lines 1579-1604)

Geometric drift: $\mathbb{E}[e^{\lambda_1 \|\Lambda_{n+1}\|} \mid \mathcal{F}_n] \leq \beta e^{\lambda_1 \|\Lambda_n\|} + b$, $\beta < 1$. No Markov property needed.

### A.6 CLT Architecture (lines 5289-6068)

$S_N = T_{N,1} + T_{N,2} + T_{N,3} + T_{N,4}$ where $T_{N,1}+T_{N,2}$ is martingale (→ CLT) and $T_{N,3}+T_{N,4}$ is $o_P(1)$. Conditional variance = $G_\theta + F_\theta + 2H_\theta$. Specializes to three theorems: `additional_covariate_CLT`, `estimation_asymptotic_normality`, `IPW_estimator`.

### A.7 Four Critical Proof Chains

1. **Boundedness**: `drift_condition_inequality` → `convergence_V_as` → Thm `boundedness`
2. **LLN**: Simultaneous ergodicity + Hölder → Lemma `convergence_average` → Thms LLN
3. **CLT**: Coupled robust Lipschitz → $n$-step → Poisson Hölder → Lemma `CLT` → all CLT theorems → IPW
4. **Parameter update**: estimation consistency/difference → strong adaptation → update mechanism

### A.8 Key Definitions Table

| Concept | Line / Label | Role |
|---|---|---|
| $\Lambda_n$ | Eq. 286/622 | Covariate imbalance vector |
| $\Psi_n$ | Eq. 298/625 | Additional covariate imbalance |
| $g_\theta$ | Eq. 797 | Allocation function (negative feedback) |
| $P_\theta$ | Eq. 2585 | Transition kernel |
| Pseudo-Markov chain | Line 1572 | $\mathbb{E}[h(\Lambda_{n+1})\mid\mathcal{F}_n] = P_{\theta_n}(\Lambda_n,h)$ |
| Poisson eq. | Line 1639 | $\hat{h}_\theta - P_\theta\hat{h}_\theta = h_\theta - \pi_\theta h_\theta$ |
| $\pi_\theta$ | Line 1988 | Invariant probability of $P_\theta$ |
| Coupled robust Lipschitz | Def. 1710 | New discrepancy, key contribution |
| $V$-norm | Line 1967 | Standard tool, fails for CBARA |
| Weak diminishing adaptation | Assump. 377 | $\frac{1}{N}\sum\|\theta_n-\theta_{n+1}\| \xrightarrow{P} 0$ |
| Strong diminishing adaptation | Assump. 386 | $\theta_n \xrightarrow{P} \theta^*$, $\sum\|\theta_n-\theta_{n+1}\| = o_P(N^p)$, $p<1/2$ |
| Small set condition | Assump. 1137 | Simultaneous small set for $\phi/\rho_\theta$, $\phi/(1-\rho_\theta)$ |
| $W_\phi$ | Line 1104 | State space: span(supp(dist($\phi(X)$))) |

### A.9 Appendix Structure Mapping

| Section | Lines | Content | # Theorems/Lemmas |
|---|---|---|---|
| A. Structure of Proofs | 1957-2097 | Notation + proof overview | — |
| B. Main Theorem Proofs | 2098-2529 | Proofs of Thms 4.1-4.9 | 9 theorems |
| C. Treatment Effect Estimation | 2530-2569 | IPW estimator proof | 1 theorem |
| D. CBARA Lemmas | 2570-4386 | Transition kernel, continuity, drift, small sets, ergodicity | ~15 lemmas |
| E. Estimation Lemmas | 4387-5009 | M-estimation consistency / normality | ~3 lemmas |
| F. Allocation Form Lemmas | 5010-5288 | Expectation under $\pi_\theta$, variance expression | 2 lemmas |
| G. CLT | 5289-6068 | Lemma CLT + Hölder continuity of h/F/G/H | 5 lemmas |
| H. Markov Chain Lemmas | 6069-7890 | Wasserstein, coupling, simultaneous ergodicity, LLN | ~12 results |
| I. Additional Lemmas | 7891-8079 | Martingale large deviation, auxiliary | ~3 lemmas |
| J. Experiments | 8080-end | Experimental | — |

---

## Part B: Workspace Setup

For this check, create the following structure under `/Users/wma/Documents/Overleaf/cbara/check-proof-appendix/audit/`:

```
audit/
  01_index/
    theorem_inventory.md        # All theorems/lemmas/propositions/corollaries with labels
    definition_inventory.md     # All definitions with domains
    equation_index.md           # Key displayed equations with labels
    citation_index.md           # External theorem citations
  02_ledgers/
    assumption_ledger.md        # Assumptions: global, local, standing, implicit
    notation_ledger.md          # Symbol → meaning → first defined → later uses
    constants_ledger.md         # Constants: scope, dependencies, drift check
  03_dependencies/
    dependency_graph.md         # Full dependency table, circularity audit
    critical_chain_audit.md     # The 4 critical chains verified
  04_local_checks/
    section_A_structure.md
    section_B_main_theorems/
      boundedness_check.md
      LLN_check.md
      CLT_check.md
      estimation_consistency_check.md
      estimation_difference_check.md
      estimation_CLT_check.md
      allocation_update_check.md
    section_C_IPW/
      IPW_proof_check.md
    section_D_CBARA_lemmas/
      transition_kernel_check.md
      kernel_continuity_check.md
      technical_lemmas_check.md
      drift_condition_check.md
      small_set_check.md
      ergodicity_check.md
    section_E_estimation_lemmas/
    section_F_allocation_form/
    section_G_CLT/
      lemma_CLT_check.md
      holder_continuity_check.md
    section_H_markov_chain/
      wasserstein_check.md
      coupling_lemmas_check.md
      simultaneous_ergodicity_check.md
      LLN_lemmas_check.md
    section_I_additional/
  05_adversarial/
    hidden_assumptions_audit.md
    counterexample_search.md
    boundary_cases_audit.md
  06_reports/
    session_log.md
    issue_log.md
    appendix_proof_check_report.md  # Final deliverable
```

---

## Part C: Severity, Confidence, and Status System

### C.1 Severity Levels

| Level | Meaning |
|---|---|
| S0 — Fatal | Main theorem or central lemma does not follow. Blocks acceptance. |
| S1 — Major | Key assumption, dependency, or proof step missing/incorrect, but likely repairable. |
| S2 — Moderate | Local ambiguity, incomplete justification, or mismatch. May not affect final theorem. |
| S3 — Minor | Typo, unclear notation, missing reference, expository issue. |

### C.2 Confidence Levels

| Level | Meaning |
|---|---|
| High | Directly supported by exact references and reconstructed reasoning. |
| Medium | Likely, but depends on interpretation or an unchecked dependency. |
| Low | Suspicion requiring further review. |

### C.3 Verification Status Per Proof Unit

- **Verified** — all dependencies checked, logic sound.
- **Verified with minor comments** — correct, with minor notes.
- **Conditionally verified** — correct if listed dependencies hold.
- **Unclear** — cannot determine from available information.
- **Gap found** — specific missing step or assumption identified.
- **Incorrect** — error found.
- **Not checked** — not yet examined.

---

## Part D: Six-Pass Execution Plan

### Pass 1: Map the Terrain (Indexing)

**Goal**: Know what exists. Identify the main dependency chain. Identify high-risk sections.

**Concrete tasks**:
1.  Extract all `\label{...}` and `\ref{...}` from `flat.tex`, cross-reference
2.  Build theorem inventory: every `\begin{theorem}`, `\begin{lemma}`, `\begin{proposition}`, `\begin{corollary}` from line 1957 onward
3.  Build definition inventory: every `\begin{definition}` and `\begin{assumption}` from line 1957 onward
4.  Build initial dependency graph: for each lemma, list which lemmas it cites and which cite it
5.  Build notation ledger: every symbol defined in appendix notation section (lines 1964-2003)
6.  Record all external citations (`\cite{...}`) used in appendix proofs
7.  Cross-check: do all `\ref{...}` in appendix resolve to valid `\label{...}`?
8.  Check which body-review issues (Issues 2-4 from `technical_review_report.md`) recur in appendix

**Agent prompt template for Pass 1 indexing**:

```
You are indexing the appendix proofs of the CBARA paper (flat.tex, lines 1957-end).

Task: Extract all formal proof objects from lines 1958-8359.

For each object found, record:
- Label from \label{...}
- Type (theorem/lemma/proposition/corollary/definition/assumption)
- Line number
- Short statement summary
- All \ref{...} it cites (its dependencies)
- Whether it is referenced later (check grep for its label)

Also flag:
- Labels with no referencing \ref (orphan results)
- \ref that point to non-existent labels (broken references)
- \cite that refer to non-bibliography entries

Output: Markdown table + list of broken/orphan references.
```

**Artifacts**: `theorem_inventory.md`, `definition_inventory.md`, `equation_index.md`, `citation_index.md`

---

### Pass 2: Check Critical Path

**Goal**: Verify the chain leading to the main theorems. Prioritize lemmas used by many later results.

**Targets (in order)**:
1.  **Lemma CLT** (lines 5337-5355) — the central CLT; used by Thms `additional_covariate_CLT`, `estimation_asymptotic_normality`, `IPW_estimator`
2.  **Lemma continuity_transition_kernels** (lines 2690-2695) — coupled robust Lipschitz for one-step kernels; used by Corollary `n_step` and all Hölder continuity results
3.  **Corollary n_step** (lines 6442-6448) — $n$-step inflation; used by Poisson solution Hölder bound
4.  **Lemma convergence_average_enter** (lines 7439-7460) — WLLN for parameter-dependent averages; used by Thms LLN
5.  **Lemma expression_variance** (lines 5134-5166) — explicit variance form; used by IPW theorem
6.  **Theorem boundedness** proof (lines 2106-2163) — does it correctly apply Lemma `drift_condition_inequality`?
7.  **Theorem additional_covariate_CLT** proof (lines 2251-2323) — does the CLT lemma specialize correctly?
8.  **Theorem IPW_estimator** proof (lines 2538-2569) — does it compose Lemma CLT + Lemma expression_variance?

**Agent prompt template for Pass 2**:

```
You are checking one proof unit on the critical path of the CBARA appendix.

Proof unit to check:
[Paste exact LaTeX of lemma/theorem statement and its full proof]

Context package — these are established and available:
- Definitions: [list with line numbers]
- Assumptions: [list with line numbers]
- Prior lemmas this proof cites: [list with exact statements]
- Notation conventions: [key ones used here]

Task: Verify whether the proof establishes the stated result under the stated assumptions.

Produce:
1. Faithful restatement of the claim
2. Explicit assumptions used (check each is cited and available)
3. Implicit/hidden assumptions (from common failure checklist)
4. Step-by-step verification table:
   | Step | Line(s) | Claim | Justification cited | Verdict (Valid/Gap/Unclear) | Notes |
   |---|---|---|---|---|---|
5. Constants/quantifiers check: are they propagated correctly?
6. Edge cases: dimension=1, variance=0, singular matrix, boundary of Θ, sample size minimal
7. Issues found (with severity S0-S3 and confidence High/Medium/Low)
8. Final verdict: Verified / Conditionally verified / Gap found / Unclear

Rules:
- Do NOT silently fix the proof. If a repair is needed, state it separately.
- Cite exact line numbers for every claim.
- If a dependency is unchecked, mark result "conditionally verified."
- Distinguish "dependency is available" from "dependency is verified."
```

**Artifacts**: `critical_chain_audit.md` + individual check files in `04_local_checks/`

---

### Pass 3: Check Support Lemmas

**Goal**: Verify technical lemmas that support the critical path but are not on it directly.

**Targets**:
1.  **Section D — Drift and small set lemmas** (lines 3040-4024): `all_negative_feedback`, `drift_condition_inequality`, `for_simultaneous_small_set_condition`, `application_simultaneous_geometric_ergodicity`
2.  **Section F — Allocation form lemmas** (lines 5018-5288): `expectation_pi_h`, `expression_variance`
3.  **Section G — Hölder continuity lemmas** (lines 5560-6068): Properties of h, F, G, H
4.  **Section H — Markov chain theorems** (lines 6806-7890): simultaneous stability/ergodicity, invariant probability Hölder, LLN for averages
5.  **Section E — Estimation lemmas** (lines 4387-5009): M-estimation consistency/normality

**For each support lemma, run the same proof-unit check template from Pass 2.**
Additionally, for this pass:
- Build the constants ledger: track which constants are absolute vs. parameter-dependent vs. distribution-dependent
- Build the event ledger for probability proofs: are all high-prob events defined? Are intersections properly union-bounded?

**Artifacts**: Lemma audit records under `04_local_checks/section_*`, `constants_ledger.md`

---

### Pass 3: Global Consistency

**Goal**: Check notation drift, assumption propagation, circular dependencies, final theorem assembly.

**Concrete tasks**:

1.  **Notation drift check**:
    - Does $\rho^*(X)$ (body Issue 3) appear in appendix? Is it defined?
    - Does $C_\theta$ vs $C_{\theta^*}$ confusion (body Issue 2) propagate to appendix?
    - Does $Z$ and $\Gamma_Z$ ambiguity (body Issue 4) get resolved in appendix?
    - Check for any symbol used in appendix but defined only in body (or vice versa)
    - Check $\|\cdot\|$ always means $\ell_2$ norm (both on $\mathbb{R}^d$ and $\Theta$)
    - Check $\mathbb{E}_\theta$ vs $\mathbb{E}$ — are they consistently distinguished?

2.  **Assumption propagation check**:
    - Every appendix lemma that cites an assumption must have that assumption in scope
    - Standing assumptions for appendix sections: check they are stated or inherited from body
    - Cross-check: do the 5 assumptions in Proposition (line 445) actually cover everything needed?

3.  **Dependency circularity audit**:
    - Trace every dependency chain. Does it terminate at a definition, assumption, or external theorem?
    - Does any appendix lemma cite a body result that depends on that appendix lemma?
    - Does the main theorem appear as a dependency in any appendix proof?

4.  **Final theorem assembly**:
    - For Theorem `IPW_estimator` (line 1909): list every lemma it depends on → verify each is proved
    - For Theorem `estimation_asymptotic_normality` (line 1371): same
    - For Theorem `additional_covariate_CLT` (line 1193): same

5.  **Variance formula cross-check**:
    - Verify that Theorems 4.3, 4.7, and IPW share the same linear system structure for $a$
    - Verify $\sigma^{*2}_{(Z)}$ in Lemma CLT matches the forms in the three theorems

**Agent prompt template for Pass 3**:

```
You are auditing global consistency of the CBARA appendix proofs.

Inputs:
- Theorem inventory: [paste]
- Notation ledger: [paste]
- Assumption ledger: [paste]
- Dependency graph: [paste]

Tasks:
1. Notation: For each symbol with multiple uses, flag if meaning shifts. Flag symbols used before definition.
2. Assumptions: For each lemma, check all cited assumptions are in scope. Flag missing inherited assumptions.
3. Circularity: Walk every dependency chain. Report any cycle.
4. Final assembly: For each main theorem, list all transitive dependencies and verify the chain is complete.
5. Variance: Verify formula consistency across Theorems 4.3, 4.7, IPW.

Output: Issue log entries with severity/confidence, plus verification table for each check.
```

**Artifacts**: Updated `dependency_graph.md`, `assumption_ledger.md`, `notation_ledger.md`

---

### Pass 4: Adversarial Review

**Goal**: Try to break the proof. Search for counterexamples. Stress assumptions and boundary cases.

**Concrete tasks adapted to this paper's proof types**:

1.  **Hidden assumption search** (run per section):
    - Does any proof divide by $\rho_\theta(X)(1-\rho_\theta(X))$ without checking $\rho_\theta \in (0,1)$?
    - Does any proof invert a matrix without proving invertibility? (e.g., $\ddot{M}_{\eta^*}$, $A$ in linear system)
    - Does any proof exchange $\lim$ and $\mathbb{E}$ without dominated convergence?
    - Does any proof apply compactness of $\Theta$ without verifying the function is continuous?
    - Does any proof treat $O_P(1)$ as bounded uniformly over $\theta$?
    - Does any proof condition on an event of probability zero?
    - Does any proof swap supremum and expectation?
    - Does any proof use geometric ergodicity without verifying the drift condition holds uniformly over $\Theta$?

2.  **Counterexample search**:
    - $d = 1$: does the small set condition still hold? Are singular value conditions still meaningful?
    - $N$ minimal: do all asymptotic claims have finite-sample caveats?
    - $\phi(X)$ constant: does $W_\phi$ degenerate? Are dimension arguments still valid?
    - $\rho_\theta(X) \to 0$ or $1$: do bounds blow up?
    - $\Lambda_n = 0$ exactly: does the drift condition proof handle this (division by $\|\Lambda_n\|$)?
    - $C_\theta$ too small: does the variance optimality still hold?
    - Distributions with no moments beyond 4th: do the 4th moment conditions suffice for all CLT applications?

3.  **Quantifier audit**:
    - "For every $\theta \in \Theta$, there exists $C(\theta)$" vs. "There exists $C$ such that for every $\theta$"
    - Is geometric ergodicity established uniformly over $\Theta$ or pointwise?
    - Is Hölder continuity uniform in the local neighborhood size $\Delta$?
    - "For every $\alpha \in (0,1)$, there exists $L_\alpha$" — does the constant depend on $\alpha$? Is that acceptable?

4.  **External theorem misuse check**:
    - Theorem 3.6 from Lésigne (2001) on martingale large deviations: verify conditions match
    - Standard M-estimation theory from van der Vaart (2007) / Zhang (2021): verify IP-weighting adapts correctly
    - Markov chain theory from Meyn & Tweedie (2009): verify small set + drift → geometric ergodicity
    - Fort et al. (2011, 2014) adaptive MCMC theory: verify which results are adapted vs. directly cited

5.  **Constants and asymptotics review**:
    - Which constants are hidden in $O$, $o$, $O_P$, $o_P$ notation?
    - Does any $O(1)$ term depend on $\theta$ in a way that breaks uniformity?
    - The CLT rate is $1/\sqrt{N}$; are there any $o_P(1)$ terms that are only $O_P(1/\sqrt[4]{N})$?
    - Does the $n$-step Lipschitz constant $n^2$ term ever dominate the exponential decay from ergodicity?

**Artifacts**: `hidden_assumptions_audit.md`, `counterexample_search.md`, `boundary_cases_audit.md`

---

### Pass 5: Final Report

**Goal**: State what is verified, what is conditional, and what remains unresolved.

**Final report structure** (`appendix_proof_check_report.md`):

1.  **Executive Summary** — overall verdict, highest-severity issue, number of checked units, number of open issues
2.  **Checked Scope** — sections/results checked vs. not checked, external references checked vs. not
3.  **Main Dependency Chain** — how the main theorems depend on intermediate results (visual + table)
4.  **Verified Results** — table with status and confidence per result
5.  **Conditionally Verified Results** — results that depend on unchecked upstream lemmas
6.  **Open Issues** — ranked by severity, each with: location, affected result, downstream impact, evidence, possible repair
7.  **Notation and Reference Problems** — drift, broken refs, ambiguous notation
8.  **Assumption Gaps** — stated assumptions that are insufficient, missing implicit assumptions
9.  **Constants / Rates / Probability Concerns**
10. **Recommended Repairs** — actionable fixes ordered by priority
11. **Final Judgment** — whether the proofs appear correct, correct modulo repairs, incomplete, or incorrect
12. **Unchecked Scope** — honest statement of what was not examined

---

## Part E: Prioritization by Risk

For execution with limited time, prioritize in this order within each pass:

| Rank | Section / Proof Unit | Risk Reason |
|---|---|---|
| 1 | Lemma CLT (G, 5337-5355) | Foundation for all CLT results. $T_{N,1}$–$T_{N,4}$ decomposition, Lindeberg. |
| 2 | Lemma continuity_transition_kernels (D, 2690) | Key innovation. Coupling construction must be valid. |
| 3 | Corollary n_step (H, 6442) | $n^2$ inflation critical for series bound. Check composition. |
| 4 | Simultaneous ergodicity theorems (H, 6806-7890) | Uniformity over $\Theta$ is subtle. Easy to miss gaps. |
| 5 | Hölder continuity of h/F/G/H (G, 5560-6068) | Conditional variance components. Heavy use of prior lemmas. |
| 6 | drift_condition_inequality (D, 3124) | Boundedness foundation. Linearization argument must be valid. |
| 7 | Lemma expression_variance (F, 5134) | Explicit variance for IPW. Special form of $h_\theta$ crucial. |
| 8 | for_simultaneous_small_set (D, 3354) | Density lower bound + smoothness → small set. |
| 9 | Thm boundedness proof (B, 2106) | First main theorem. Only needs drift. |
| 10 | Thm IPW proof (C, 2538) | Composes CLT + variance. End-to-end check. |
| 11 | M-estimation lemmas (E, 4387-5009) | Standard theory, lower risk but IPW twist. |
| 12 | Notation/Structure (A, 1957-2097) | Foundational, shorter. |

---

## Part F: Common Failure Patterns for This Paper

From the guideline §19, the patterns most likely to appear in this paper:

### Logical
- Proving convergence for fixed $\theta$ but claiming it uniformly over $\Theta$ (Simultaneous ergodicity)
- Treating $\Lambda_n = O_P(1)$ as bounded uniformly enough for all subsequent steps
- Assuming the Poisson equation solution $\hat{h}_\theta$ has the explicit form for ALL $h_\theta$ (it only does for special form)

### Quantifier
- "For every $\alpha \in (0,1)$ there exists $L_\alpha$" — each $\alpha$ gets its own constant; is this used correctly?
- Pointwise geometric ergodicity ($\exists \rho_\theta < 1$ per $\theta$) vs. uniform ($\exists \rho < 1$ for all $\theta$)
- $O_P$ bounds that may depend on $\theta$ in a way that breaks subsequent uniformity

### Probability
- Event intersections in CLT proof: $T_{N,3} \xrightarrow{P} 0$ and $T_{N,4} \xrightarrow{P} 0$ used simultaneously
- High-prob bounds on martingale differences applied over all $N$ — union bound implications
- $\Lambda_n = O_P(1)$ used inside an expectation without justification

### Analysis
- Limit/expectation exchange in the Poisson equation series: $\sum_{k=0}^\infty$ and $\mathbb{E}$ commutation
- Derivative/integral exchange in small-set proof (Jacobian of $\Phi_\theta$)
- Compactness of $\Theta$ used to extract uniform constants from pointwise bounds

### Asymptotic
- $o_P(1)$ terms that may not be uniform in the nuisance parameter
- The $n^2$ Lipschitz constant inflation: does it overwhelm $\rho^{-n}$ geometric decay for every $\rho$?
- Finite-sample validity of all asymptotic claims (the paper states all results asymptotically)

### Citation
- Fort et al. (2011, 2014) on adaptive MCMC: their theorems assume $V$-norm continuity, but this paper explicitly replaces $V$-norm with coupled robust Lipschitz. Are the adaptations valid?
- Lésigne (2001) Theorem 3.6: exact conditions must match the martingale structure here
- Meyn & Tweedie (2009): small set + drift → geometric ergodicity; verify the specific theorem number

---

## Part G: Agent Task Design Principles

From the guideline §20:

1.  **Small, bounded tasks**: One lemma per agent invocation. Provide context package.
2.  **Evidence-first output**: Every conclusion cites exact line numbers and equation labels.
3.  **Structured output**: Tables, status labels, severity labels, confidence labels.
4.  **Cross-check critical lemmas**: Run normal verification + hidden-assumption search + constants/quantifier review as separate agent calls. Compare.
5.  **Prevent overconfidence**: Include in every prompt: "If a step is unclear, mark it unclear. Do not infer missing assumptions. Do not repair the proof silently."
6.  **Unchecked dependencies must be declared**: "A result should be marked verified only if all required dependencies are checked or explicitly listed as conditional."

---

## Part H: Session Cadence

For each working session:

1. Pick 3-5 proof units from the prioritization table
2. Prepare context packages (statement + proof + definitions + assumptions + dependencies)
3. Run agent local checks (in parallel where independent)
4. Review agent outputs manually
5. Update issue log, dependency graph, assumption/notation ledgers
6. Decide next targets based on blockers found
7. Write session summary:
   ```markdown
   ## Session Summary: [Date]
   - Proof units checked:
   - New verified results:
   - New issues (with severity):
   - Updated dependencies:
   - Open blockers:
   - Next targets:
   ```

---

## Part I: Final Acceptance Criteria

From guideline §22, adapted for this paper:

- [ ] Every main theorem dependency identified (Thms `boundedness`, `additional_covariate_LLN`, `additional_covariate_CLT`, `conditional_allocation_ratio`, `estimation_consistency`, `estimation_difference`, `estimation_asymptotic_normality`, `IPW_estimator`)
- [ ] Critical path lemmas locally checked or explicitly marked conditional
- [ ] No unresolved S0 issue
- [ ] All S1 issues repaired, downgraded with evidence, or explicitly reported
- [ ] Assumption propagation verified: Appendix Section H assumptions checked against Appendix D where they are established
- [ ] Notation drift checked: body-text Issues 2-4 traced through appendix
- [ ] Constants, rates, probability levels, and quantifiers checked for the critical path
- [ ] Circular dependencies ruled out or reported
- [ ] Final report states checked and unchecked scope honestly

---

## Part J: Quick-Start (Minimal Time Version)

If only limited time, execute this subset:

1.  Build theorem inventory (Pass 1, task 2 only)
2.  Identify main theorem dependency chain from the inventory
3.  Check Lemma `CLT` proof (the most critical single unit)
4.  Check Lemma `continuity_transition_kernels` proof (the key innovation)
5.  Check Thm `IPW_estimator` proof (end-to-end composition)
6.  Track assumptions and notation while checking
7.  Run hidden-assumption prompt on the CLT chain
8.  Run constants/rates prompt on the CLT chain
9.  Produce issue log with severity
10. State final confidence and unchecked scope

This quick-start is not a full proof check, but catches many serious errors.
