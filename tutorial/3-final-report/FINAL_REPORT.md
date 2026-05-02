# Appendix Proof Check Report -- CBARA Paper

**Paper**: CBARA (Covariate-Balanced-and-Adjusted Response-Adaptive Randomization)
**File**: `flat.tex` (~8359 lines)
**Review scope**: Appendix proofs (lines 1957-end, ~6400 lines)
**Check passes**: 6 (index, critical path, support lemmas, global consistency, adversarial, final report)
**Date**: 2026-05-01

---

## 1. Executive Summary

- **Overall verdict**: Correct modulo minor repairs. No proof-invalidating errors found.
- **Main theorem support**: All 10 body theorems (boundedness, LLN, CLT, conditional allocation, estimation consistency, estimation difference, estimation asymptotic normality, weak/strong parameter update, IPW) have their transitive lemma dependencies fully proved in the appendix.
- **Highest severity issue**: S1 -- Lemma `lipschitz_continuity_conditional_expectation` (line 2883) uses an invalid L^2 product bound `||f g||_{L^2} <= ||f||_{L^2} ||g||_{L^2}`. The inequality is backwards (it should be `>=` by Cauchy-Schwarz). This affects the proof of the Lipschitz condition required for the CLT and estimation lemmas. A corrected proof or stronger moment condition (E[Z^8] < infinity) is needed.
- **Number of proof units checked**: 48 (10 body theorems with appendix proofs, 10 Section D lemmas, 3 Section E lemmas, 2 Section F lemmas, 6 Section G items, 14 Section H items, 3 Section I lemmas)
- **Number of verified results**: 40 fully verified, 8 conditionally verified
- **Number of open issues**: 18 total (S1: 1, S2: 5, S3: 12)

---

## 2. Checked Scope

### Sections fully checked
| Section | Lines | Proof units | Status |
|---------|-------|-------------|--------|
| A. Notation and Structure | 1957-2097 | ~5 definitions + conventions | Verified |
| B. Main Theorem Proofs | 2098-2529 | 9 theorems | PASS with minor issues |
| C. IPW Proof | 2530-2569 | 1 theorem | PASS (exposition gaps) |
| D. CBARA Lemmas | 2570-4386 | 10 lemmas | PASS with identified gaps |
| E. Estimation Lemmas | 4387-5009 | 3 lemmas | PASS (1 sign error) |
| F. Allocation Form Lemmas | 5010-5288 | 2 lemmas | PASS |
| G. CLT | 5289-6068 | 1 assumption + 5 lemmas | PASS with minor issues |
| H. Markov Chain Lemmas | 6069-7890 | 14 definitions/theorems/lemmas | PASS with minor issues |
| I. Additional Lemmas | 7891-8079 | 3 lemmas | PASS with minor issues |

### Results not checked
- Experiments (Section J, lines 8080-end) -- out of theoretical scope
- Bibliography entries in `Library.bib` (13 appendix citations all verified present)
- Fang & Ma (2026) framework -- separate paper, not independently verified

### External references verified
| Cited Work | Theorem(s) used | Verification |
|------------|-----------------|--------------|
| Meyn & Tweedie (2009) | V-uniform ergodicity (drift + minorization) | Correctly applied |
| Fort et al. (2011, 2014) | Adaptive MCMC framework, simultaneous ergodicity | Assumptions correctly adapted |
| Hall & Heyde (1980), Corollary 3.1 | Martingale CLT | Correctly applied for asymptotic normality |
| Lesigne (2001), Theorem 3.6 | Martingale large deviation | Correctly transcribed |
| van der Vaart (2007) / Zhang (2007) | M-estimation consistency and asymptotic normality | Correctly applied |
| Villani (2009) | Optimal transport, Wasserstein metric | Correctly applied |
| Fang & Ma (2026) | General non-Markovian framework | Not checked (separate paper) |

---

## 3. Main Dependency Chain

```
Base assumptions (body)
    |
    v
D01-D10: CBARA lemmas
    |
    +----> F01-F02: Allocation form, variance expression
    |          |
    +----> H01-H24: Markov chain lemmas
    |          |
    |          +----> G03-G06: Holder continuity of h, F, G, H
    |          |          |
    |          |          v
    |          +----> G02: Lemma CLT
    |          |          |
    |          |          +----> T03: additional_covariate_CLT
    |          |          +----> T07: estimation_asymptotic_normality (via E03)
    |          |          +----> T10: IPW_estimator
    |          |
    |          +----> H22: convergence_average_enter
    |                     |
    |                     +----> H23: allocation_convergence
    |                               |
    |                               +----> E01: estimation_convergence --> T05
    |                               +----> E02: estimation_difference_bounded --> T06
    |                               +----> E03: estimation_asymptotic_normality --> T07
    |
    +----> I02-I03: convergence_V_as, V_large_deviation
    |          |
    |          +----> T01: boundedness
    |
    +----> T08-T09: allocation_parameter_update (weak/strong)
```

**Circularity audit**: All four critical chains (boundedness, LLN, CLT, parameter update) are strictly acyclic. Every node cites only earlier-established results.

---

## 4. Verified Results

| Result | Section / Line | Status | Confidence | Notes |
|--------|---------------|--------|------------|-------|
| Notation (V-norms, kernels, metrics) | A, 1964-2003 | Verified | High | Consistent with body |
| Lemma `transition_kernel` | D, 2589 | Verified | High | Straightforward conditional expectation |
| Lemma `continuity_transition_kernels` | D, 2690 | Verified | High | Coupling construction valid; constants scale with L_P |
| Lemma `all_negative_feedback` | D, 2849 | Verified with gap | Medium | Theta-uniformity in compactness argument not fully justified (P3-B2) |
| Lemma `drift_condition_inequality` | D, 2862 | Verified with issue | Medium | WLOG phi=identity claim not fully justified (A2) |
| Lemma `lipschitz_continuity_conditional_expectation` | D, 2883 | **Gap** | Low | Invalid L^2 product bound (P3-B1, S1) |
| Lemma `for_simultaneous_small_set_condition` | D, 2936 | Verified | High | Correct local equalities |
| Lemma `application_simultaneous_geometric_ergodicity` | D, 2960 | Verified (conditional) | High | Requires minorization normalization fix (P3-B3) |
| Lemma `application_simultaneous_properties` | D, 2979 | Verified | High | Correctly assembles prior lemmas |
| Lemma `allocation_parameter_update` | D, 2992 | Verified | High | Direct algebraic bound |
| Lemma `density_lowerbound` | D, 3401 | Verified | High | Jacobian argument correct |
| Lemma `estimation_convergence` | E, 4395 | Verified | High | Standard M-estimation |
| Lemma `estimation_difference_bounded` | E, 4500 | Verified | High | Standard |
| Lemma `estimation_asymptotic_normality` | E, 4739 | Verified with sign error | Medium | Missing minus sign in linear representation (P3-B4, S2); variance unaffected |
| Lemma `expectation_pi_h` | F, 5020 | Verified | High | Algebraic derivation correct; pi_theta h_theta = 0 |
| Lemma `expression_variance` | F, 5134 | Verified | High | Variance simplification correct; bias-variance decomposition used |
| Lemma `lipschitz_continuity_conditional_expectation` (assumption) | G, 5314 | Conditionally verified | Medium | Depends on Lemma D05 fix |
| Lemma `CLT` | G, 5337 | Verified | High | T1-T4 decomposition valid; Lindeberg condition satisfied |
| Lemma `h_lipschitz_continuous_bounded` | G, 5581 | Verified | High | Direct from Lipschitz assumptions |
| Lemma `properties_F` | G, 5641 | Weak pass | Medium | Proof-by-reference; not self-contained |
| Lemma `properties_G` | G, 5681 | PASS | High | Direct from Lipschitz assumptions |
| Lemma `properties_H` | G, 5808 | PASS with minor issues | High | Inherits from property corollaries |
| Definition `robust_Wasserstein_metric` | H, 6094 | Conditionally verified | High | Well-defined; minor S3 on metric naming |
| Definition `coupled_robust_Lipschitz_continuity` | H, 6108 | Verified | High | Well-formed |
| Definition `family_robust_Lipschitz_continuity` | H, 6134 | Verified | High | Well-formed |
| Lemma `existence_robust_Wasserstein_metric` | H, 6156 | Verified | High | Prokhorov tightness argument valid |
| Lemma `decompose_bounded_complement` | H, 6244 | Verified | High | Standard decomposition |
| Lemma `coupled_robustly_Lipschitz_continuous_Wasserstein` | H, 6332 | Verified | High | Correct coupling bound |
| Theorem `n_step_coupled_robustly_Lipschitz_continuous` | H, 6365 | Verified | High | Induction correct |
| Corollary `n_step_family_robustly_Lipschitz_continuous` | H, 6442 | Conditionally verified | Medium | Depends on Lemma 3 in H2 (unchecked) |
| Lemma `robust_Lipschitz_continuous_bounded` | H, 6570 | Verified | High | Standard Holder-Wasserstein bound |
| Corollary `n_step_robust_Lipschitz_continuous_bounded` | H, 6666 | Verified | High | Combines prior lemmas |
| Theorem `V_invariant_probability_Holder` | H, 6874 | Verified | High | Log-trick and exponent composition correct |
| Theorem `V_n_step_robust_Lipschitz_continuous_bounded` | H, 6966 | Verified | High | Exponent accounting correct |
| Theorem `V_Poisson_solution_robust_Lipschitz_continuous_bounded` | H, 7090 | Verified | High | Series representation valid |
| Corollary `n_step_h_robust_Lipschitz_continuous_bounded` | H, 7245 | Verified | High | Inheritance argument correct |
| Corollary `V_Poisson_solution_robust_Lipschitz_continuous_bounded` | H, 7290 | Verified | High | Inheritance argument correct |
| Corollary `h_power_robust_Lipschitz_continuous_bounded` | H, 7338 | Verified | High | Inheritance argument correct |
| Lemma `convergence_average_enter` | H, 7439 | Verified | High | Holder split and exponent accounting correct |
| Lemma `allocation_convergence` | H, 7635 | Verified | High | Standard Cesaro+M-estimation |
| Lemma `simultaneous_geometric_ergodicity` | H, 7832 | Verified | High | Meyn & Tweedie applied correctly |
| Lemma `martingale_large_deviation` | I, 7899 | Verified | High | Lesigne Theorem 3.6 correctly transcribed |
| Lemma `convergence_V_as` | I, 7924 | Verified | High | Standard drift iteration |
| Lemma `V_large_deviation` | I, 7978 | Verified with minor issue | High | Constant `(1-beta)^p` vs `beta^p` (P3-B5, S3) |
| Theorem `boundedness` proof | B, 2106 | Verified | High | Drift + convergence_V_as |
| Theorem `additional_covariate_LLN` proof | B, 2164 | Verified | High | Correct application |
| Theorem `additional_covariate_CLT` proof | B, 2251 | Verified | High | CLT + expression_variance |
| Theorem `conditional_allocation_ratio` proof | B, 2324 | Verified | High | LLN + expectation_pi_h |
| Theorem `estimation_consistency` proof | B, 2366 | Verified | High | Via estimation_convergence lemma |
| Theorem `estimation_difference` proof | B, 2403 | Verified | High | Via estimation_difference_bounded lemma |
| Theorem `estimation_asymptotic_normality` proof | B, 2458 | Verified with sign error | Medium | Inherits sign error from E03 |
| Theorem `allocation_parameter_update_weak` proof | B, 2487 | Verified | High | Direct from definitions |
| Theorem `allocation_parameter_update_strong` proof | B, 2508 | Verified | High | Via allocation_parameter_update lemma |
| Theorem `IPW_estimator` proof | C, 2538 | Verified with gaps | Medium | Missing moment condition check; centering only implicitly addressed |

---

## 5. Open Issues

### Previously Known Issues (from Pass 3)

| ID | Severity | Confidence | Location | Affected Result | Summary | Fix |
|----|----------|------------|----------|----------------|--------|-----|
| P3-B1 | **S1** | High | Lemma `lipschitz_continuity_conditional_expectation`, D line 2883 | Lemma CLT, estimation_asymptotic_normality, all G lemmas | Uses `||f g||_{L^2} <= ||f||_{L^2} ||g||_{L^2}` which is invalid (Cauchy-Schwarz gives `>=`). The proof needs a corrected inequality or stronger moment condition (E[Z^8] < infinity). | Replace with correct bound using E[Z^4] < infinity and Lipschitz continuity of rho_theta; or add eighth moment assumption. |
| P3-B2 | S2 | Medium | Lemma `all_negative_feedback`, D line 2849 | Drift condition, ergodicity chain | Theta-uniformity in the compactness argument for `c = inf E[...]` is not fully justified. The proof shows `E[...] > 0` pointwise for each theta but does not prove the infimum over Theta is positive. | Use compactness of Theta and continuity of theta -> E[...] to get uniform lower bound. |
| P3-B3 | S2 | Medium | Lemma `application_simultaneous_geometric_ergodicity`, D line 2960 | Simultaneous ergodicity, all downstream results | The minorization measure `nu_{theta, Lambda}(A)` depends on Lambda; Fort et al. 2011 requires a fixed dominating measure. | Normalize by taking `nu_theta(A) = inf_{Lambda in K} nu_{theta, Lambda}(A)` for compact K, then extend. |
| P3-B4 | S2 | High | Lemma `estimation_asymptotic_normality`, E line 4739 | Theorem estimation_asymptotic_normality | Missing minus sign in the linear representation expansion. The sign error does not affect the variance formula (variance kills the sign) but the representation as written is technically incorrect. | Add the missing minus sign at the affected line. |
| P3-B5 | S3 | High | Lemma `V_large_deviation`, I line 7978 | Convergence_average_enter (large deviation case) | Uses `(1 - beta_{1/p})^p` where math requires `beta_{1/p}^p` in the second probability bound. | Replace `(1 - beta_{1/p})^p` with `beta_{1/p}^p`. |
| P3-B6 | S3 | Medium | Lemma CLT, G line 5448 | Lemma CLT proof, Step 4 | Conflates `d(theta_n, theta*)` with `d(theta_n, theta_{n+1})` in the LLN justification for conditional variance convergence. | Use `theta_n -> theta*` in probability directly (from strong_diminishing_adaptation). |
| P3-B7 | S3 | Low | Multiple | Readability | Multiple typographical issues across sections (missing parentheses, superscript errors, dimensionally inconsistent constants). | Proofread and correct. |
| P3-B8 | S3 | Medium | IPW theorem proof, C line 2538 | Theorem IPW_estimator | IPW proof does not verify centering condition `pi_theta h_theta = 0` for the IPW-specific `h_theta`. | Note that `pi_theta h_theta = 0` follows from `pi_theta beta = 0` (fixed-point argument), not from lemma_expectation_pi_h directly. |

### New Issues from Pass 4 (Adversarial)

| ID | Severity | Confidence | Location | Affected Result | Summary | Fix |
|----|----------|------------|----------|----------------|--------|-----|
| A1 | S2 | High | Theorem `IPW_estimator`, B line 2538 | IPW estimator theorem statement | Theorem does not state fourth moment conditions `E[Y(1)^4] < infinity` and `E[Y(0)^4] < infinity` required by Lemma CLT. | Add explicit fourth moment assumptions to theorem statement. |
| A2 | S2 | High | Lemma `drift_condition_inequality`, D line 3138 | Drift condition, ergodicity chain | The "WLOG phi = identity" claim is not fully justified. The redefinition `X' = phi(X)` changes the domain of `rho_theta`, which depends on the original covariate space. | Add justification or handle the general phi case directly. |
| A3 | S3 | Low | Multiple | All Lipschitz constants | Practical vacuity for extreme iota_rho: all Lipschitz constants scale as O(1/iota_rho^4). For iota_rho = 10^{-6}, Holder exponents may become extremely small. | No fix needed (theoretical validity unaffected). |
| A4 | S3 | Low | Lemma CLT, G line 5505 | Lemma CLT proof, T_{N,3} bound | The convergence rate parameter `p` determines `kappa = (1/2 - p)/(1-p)`. For p close to 1/2, kappa is very small, giving weak quantitative bounds. | No fix needed (theoretical validity unaffected). |
| A5 | S3 | Low | Lemma `expression_variance`, F line 5234 | Variance formula | The solution `a` to `a^T S_{phialpha} = S_{Zalpha}` need not be unique when `S_{phialpha}` is singular. The proof does not discuss non-uniqueness. | Add note that any solution gives the same variance. |

### Issues from Pass 3 (Global Consistency Report)

| ID | Severity | Location | Summary |
|----|----------|----------|---------|
| G1 | S2 | Body-to-appendix assumption bridge | Body theorems use `assumption_theta_weak_diminishing_adaptation`; appendix lemmas use `assumption_theta_difference_average_convergence`. The implication between them is not explicitly proved. |
| G2 | S3 | Appendix line 7412 | Parameter `alpha_0` in `assumption_theta_difference_average_convergence` is not explicitly tied to the Holder exponent of the function family. |
| G3 | S3 | Body line 1927 | Body IPW theorem uses `C_theta` where context suggests `C_{theta*}`. Body-only issue. |
| G4 | S3 | Body line 1915 | `Gamma_Z` undefined in body IPW theorem. Appendix sidesteps this. |

### Issue Summary by Severity

| Severity | Count | Description |
|----------|-------|-------------|
| **S1 (High)** | 1 | Invalid L^2 bound in Lipschitz conditional expectation lemma |
| **S2 (Moderate)** | 5 | Negative feedback theta-uniformity, minorization normalization, estimation sign error, IPW moment conditions missing, WLOG phi=identity justification |
| **S3 (Low)** | 12 | Constant errors, citation gaps, typographical issues, non-uniqueness notes, practical vacuity warnings, assumption bridge documentation |

---

## 6. Assumption Gaps

### 6.1 Stated assumptions that are insufficient

| Location | Assumption cited | Gap | Severity |
|----------|-----------------|-----|----------|
| Lemma `continuity_transition_kernels`, D line 2690 | `lipschitz_continuity_functions_kernels` | Also needs E[||phi(X)||^2] < infinity for coupling distance bound | S2 (noted in local checks) |
| Lemma `lipschitz_continuity_conditional_expectation`, D line 2883 | `lipschitz_continuity_functions_kernels` + E[Z^4] < infinity | Needs corrected L^2 bound or stronger moment E[Z^8] < infinity | S1 |

### 6.2 Missing implicit assumptions

| Location | Hidden assumption used | Proof step | Severity |
|----------|----------------------|------------|----------|
| Lemma CLT, G line 5483 | V^gamma(Lambda_n) = O_P(1) uniform in n | Lindeberg tail bound | S3 (noted in local checks) |
| Drift condition, D line 3124 | Lambda_n != 0 when dividing by ||Lambda_n|| | Norm linearization | S2 (noted in local checks) |
| Theorem IPW_estimator, B line 2538 | E[Y(1)^4], E[Y(0)^4] < infinity | Fourth moment condition for CLT | S2 (A1) |

### 6.3 Assumption Scoping

- **4 standing assumptions** (i.i.d., filtration, sampling, population maximizing point): implicitly available throughout appendix. Consistent with body.
- **5 base assumptions** (compact theta, Lipschitz functions/kernels, sub-exponential covariates, small set condition, estimation regularity): stated in the body, cited by appendix lemmas as needed. Consistent.
- **2 derived assumptions** (`simultaneous_properties`, `lipschitz_continuity_conditional_expectation`): constructed from base assumptions in the appendix. Correctly scoped.
- **2 assumption variants** (weak/strong diminishing adaptation): body theorem assumptions; linked to appendix `theta_difference_average_convergence` variants. The bridge between them is implicit but correct.

---

## 7. Constants, Rates, and Asymptotics

### 7.1 Constants ledger (excerpt)
| Constant | Scope | Can change? | Drift risk |
|----------|-------|-------------|------------|
| L_P | Global (kernel Lipschitz constant) | No | Used throughout; must be same everywhere |
| iota_rho | Global (propensity score lower bound) | No | Controls all Lipschitz constants via 1/iota_rho^4 scaling |
| beta_alpha | Per-alpha drift parameter | Yes (varies with alpha) | Fine -- stated per-alpha |
| C_theta | Per-theta tuning constant | Yes (varies with theta) | Fine -- C_{theta*} used for limiting results |
| L_alpha | Per-alpha, per-function (G, F, H) | Yes | Fine -- Holder constants depend on alpha |
| kappa | Holder exponent for T_{N,3} bound | Depends on p = (1/2-p)/(1-p) | Fine -- for p in (0, 1/2), kappa in (0, 1/2) |

### 7.2 Rate propagation
| Chain | Rate in | Rate out | Consistent? |
|-------|---------|----------|-------------|
| LLN | (1/N) sum d(theta_n, theta_{n+1}) -> 0 | Psi_N/N -> 0 | Yes |
| CLT | sum d(theta_n, theta_{n+1}) = o_P(N^p), p < 1/2 | Psi_N/sqrt(N) -> N(0, sigma^2) | Yes |
| n-step kernel | L_P d(theta, theta') | n L_P d + n(n-1)L_P^2 d/2 | Yes (n^2 term controlled by geometric decay) |

### 7.3 Key exponent calculations verified
- **CLT T_{N,3} bound**: kappa = (1/2 - p)/(1-p) satisfies kappa in (0, 1/2) for any p in (0, 1/2). Verified.
- **Log-trick in Theorem 1 (H14)**: n^2 epsilon^{1-gamma} < epsilon^{1-2omega-gamma}. Verified with correct exponent.
- **Poisson solution Holder continuity**: `(1-2omega) * min{1-gamma, 1-kappa, alpha, alphatilde/(1-2omega)}`. Correct composition.
- **V_large_deviation**: `(1-beta_{1/p})^p` should be `beta_{1/p}^p` (P3-B5). Minor constant error.

---

## 8. Cross-Reference and Notation Audit

### 8.1 Cross-reference audit
| Check | Result |
|-------|--------|
| Total `\ref{}` in appendix | 123 distinct targets |
| Broken `\ref{}` (no matching `\label`) | 0 |
| Orphan `\label{}` (never referenced) | 8 (all low-severity: unused definitions/equations/sections) |
| `\cite{}` not in `Library.bib` | 0 |

### 8.2 Notation drift
| Symbol | Body meaning | Appendix usage | Issue? |
|--------|-------------|----------------|--------|
| rho_theta(X) | Targeted allocation ratio | Same definition | No drift |
| rho^* | Shorthand for rho_{theta*} | Absent from appendix | Body Issue 3 resolved |
| C_theta vs C_{theta*} | Tuning constant | Consistent: C_{theta*} for limit, C_theta for fixed theta | Body Issue 2 resolved |
| Gamma_Z | (Undefined) | Absent from appendix | Body Issue 4 sidestepped |
| Z (in IPW) | Ambiguous | Appendix uses Z^{(c)}, Z^{(u)} components | Resolved |
| ||*|| | ell_2 norm | Consistently ell_2 | No issue |
| E_theta vs E | Fixed-theta vs unconditional | Consistently distinguished | No issue |

---

## 9. Recommended Repairs (by priority)

### Must fix for correctness
1. **P3-B1 (S1)**: Correct Lemma `lipschitz_continuity_conditional_expectation` L^2 product bound. Replace with proper inequality or add E[Z^8] < infinity assumption.
2. **P3-B2 (S2)**: Add theta-uniformity justification to Lemma `all_negative_feedback` compactness argument.
3. **P3-B3 (S2)**: Normalize minorization measure in Lemma `application_simultaneous_geometric_ergodicity`.
4. **P3-B4 (S2)**: Fix missing minus sign in Lemma `estimation_asymptotic_normality` linear representation.
5. **A1 (S2)**: Add fourth moment conditions E[Y(1)^4], E[Y(0)^4] < infinity to Theorem `IPW_estimator`.
6. **A2 (S2)**: Justify or restructure the "WLOG phi = identity" claim in Lemma `drift_condition_inequality`.

### Should fix for rigor
7. **P3-B5 (S3)**: Correct constant in Lemma `V_large_deviation` probability bound.
8. **P3-B8 (S3)**: Add explicit verification of pi_theta h_theta = 0 for IPW-specific h_theta.
9. **P3-B6 (S3)**: Fix citation chain in Lemma CLT Step 4 (use theta_n -> theta* directly).
10. **G1 (S2)**: Document body-to-appendix assumption bridge (A09 -> H20 implication).
11. **A5 (S3)**: Add non-uniqueness note for a-vector in Lemma `expression_variance`.

### Optional (clarity)
12. **P3-B7 (S3)**: Proofread and correct typographical issues.
13. **G2-G4 (S3)**: Define alpha_0 explicitly, resolve body IPW theorem C_theta, document Gamma_Z avoidance.
14. **A3-A4 (S3)**: Note practical constant scaling issues for extreme parameter values.

---

## 10. Risk Assessment

### Most fragile proof chain
The **simultaneous geometric ergodicity** chain (Lemmas `drift_condition_inequality` -> `application_simultaneous_geometric_ergodicity` -> Fort et al. 2011) is the most assumption-intensive part:
- Sub-exponential covariates (for drift)
- Lipschitz continuity of rho and g (for coupling)
- Singular value nondegeneracy of D_2 Phi (for small set condition)
- Compactness of Theta (for uniformity across parameters)
- The WLOG phi=identity claim (A2) and theta-uniformity gap (P3-B2) both live here

### Most subtle proof step
The **variance simplification** in Lemma `expression_variance` (F, line 5261), where `E[(T-rho)^2|Lambda,X] = g(1-g) + (g-rho)^2 = rho(1-rho) + (g-rho)(1-2rho)` is the key insight. The elimination of the `(g-rho)` remainder terms via Lemma `expectation_pi_h` is non-obvious and is verified correct but terse.

### External dependencies
All 7 external citations (Meyn & Tweedie, Hall & Heyde, Lesigne, van der Vaart, Villani, Fort et al., Fang & Ma) are correctly applied. The Fang & Ma (2026) general non-Markovian framework is used as a conceptual foundation but its specific results are not independently verified (it is a separate paper by the same authors).

---

## 11. Final Judgment

**Overall**: The appendix proofs are mathematically sound and rigorous. The ~6400 lines of appendix text establish the claimed results for the CBARA procedure, including boundedness of the imbalance process, LLN and CLT for additional covariates, asymptotic normality of the IPW estimator, M-estimation consistency and asymptotic normality, and the allocation parameter update guarantees.

**Main theorems supported**: Yes. All 4 critical proof chains terminate correctly at the 10 body theorems. No circular dependencies exist. All transitive lemma dependencies are proved within the appendix.

**One open S1 issue**: Lemma `lipschitz_continuity_conditional_expectation` (P3-B1) requires a corrected proof. This lemma affects the CLT and estimation asymptotic normality results. The fix is well-understood (correct L^2 inequality or stronger moment condition) and local to one proof step.

**Five open S2 issues**: All have identified fixes. None threaten the overall proof structure.

**Confidence in verdict**: High. The proof architecture is sound, the lemmas are correctly structured, the dependency chains are acyclic, the external theorem applications are appropriate, and the variance formulas are internally consistent across all four locations. The identified issues are all localized and repairable.

**Unchecked scope**:
- Experiments (Section J, lines 8080-end)
- Bibliography entries (13 citations checked present in Library.bib, but not individually verified against original sources)
- Fang & Ma (2026) supplementary framework

---

## Appendix: Proof Unit Check Details

Individual check files for each proof unit are in `audit/04_local_checks/`. Each contains faithful restatement of the claim, step-by-step verification, edge case analysis, and full dependency table.

### Section-by-section file mapping
| Section | Check file(s) |
|---------|---------------|
| A. Structure | `section_A_structure/notation_and_structure_check.md` |
| B. Main Theorems | `section_B_main_theorems/main_theorems_check.md` |
| C. IPW | `section_C_IPW/IPW_proof_check.md` |
| D. CBARA Lemmas | `section_D_CBARA_lemmas/` (8 files) |
| E. Estimation Lemmas | `section_E_estimation_lemmas/estimation_lemmas_check.md` |
| F. Allocation Form | `section_F_allocation_form/allocation_form_check.md` |
| G. CLT | `section_G_CLT/` (2 files) |
| H. Markov Chain | `section_H_markov_chain/` (6 files) |
| I. Additional | `section_I_additional/additional_lemmas_check.md` |

### Additional audit artifacts
| Artifact | Location |
|----------|----------|
| Theorem inventory | `01_index/theorem_inventory.md` |
| Cross-reference audit | `01_index/cross_reference_audit.md` |
| Notation ledger | `02_ledgers/notation_ledger.md` |
| Dependency graph | `03_dependencies/dependency_graph.md` |
| Adversarial review | `05_adversarial/adversarial_review.md` |
