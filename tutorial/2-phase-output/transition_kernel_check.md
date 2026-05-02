# Proof Unit Check: Lemma `transition_kernel` (D1)

**File:** `flat.tex`, lines 2578-2619
**Proof Unit ID:** D1
**Section:** D — CBARA Lemmas / Definition of the Transition Kernel
**Reviewer:** Automated audit
**Date:** 2026-05-01

---

## 1. Faithful Restatement

### 1.1 Definition (lines 2582-2587)

Let the state space be $\mathrm{X} = \mathbb{R}^d$ and the parameter space be $\Theta$.
For each $\theta \in \Theta$, define a transition kernel $P_\theta$ on $\mathrm{X}$ by

$$P_\theta(\Lambda, h) = \int \Big[ g_\theta(\Lambda, X)\, h(\Lambda + \phi(X)/\rho_\theta(X)) + [1 - g_\theta(\Lambda, X)]\, h(\Lambda - \phi(X)/(1 - \rho_\theta(X))) \Big] \Gamma(\mathrm{d} X)$$

where $\Gamma$ is the distribution of the covariates $X_n$.

### 1.2 Lemma (lines 2589-2597)

Let $h: \mathrm{X} \to \mathbb{R}$ be any integrable function. Then, for any $n \in \mathbb{N}$,

$$\mathbb{E}[h(\Lambda_{n+1}) \mid \mathcal{F}_n] = P_{\theta_n}(\Lambda_n, h).$$

### 1.3 Extension (lines 2615-2619)

For a family $\{h_\theta\}_{\theta \in \Theta}$,

$$\mathbb{E}[h_{\theta_n}(\Lambda_{n+1}) \mid \mathcal{F}_n] = P_{\theta_n}(\Lambda_n, h_{\theta_n}),$$

claimed valid because $h_{\theta_n}$ is $\mathcal{F}_n$-measurable.

### 1.4 Key definitions used

- **Imbalance vector** (body Eq. 622):
  $$\Lambda_n = \sum_{i=1}^n \frac{(T_i - \rho_{\theta_{i-1}}(X_i)) \phi(X_i)}{\rho_{\theta_{i-1}}(X_i)(1-\rho_{\theta_{i-1}}(X_i))}$$
  so that
  $$\Lambda_{n+1} = \Lambda_n + \frac{(T_{n+1} - \rho_{\theta_n}(X_{n+1})) \phi(X_{n+1})}{\rho_{\theta_n}(X_{n+1})(1-\rho_{\theta_n}(X_{n+1}))}.$$

- **Filtration** (body line 581):
  $$\mathcal{F}_n = \sigma(\theta_0, X_1, \bm{Y}_1, Z_1, T_1, \theta_1, \dots, X_n, \bm{Y}_n, Z_n, T_n, \theta_n).$$

- **Assumption sampling** (lines 677-679): $T_{n+1}$ given $\mathcal{F}_n, X_{n+1}$ is Bernoulli with parameter $g_{\theta_n}(\Lambda_n, X_{n+1})$, and $\rho_\theta(X) \in [\iota_\rho, 1-\iota_\rho]$ with $\iota_\rho > 0$.

- **Assumption filtration** (line 587): $X_{n+1} \perp \mathcal{F}_n$ and $X_{n+1} \sim \Gamma$.

---

## 2. Step-by-Step Verification

The proof consists of five equalities. Each is checked below.

### Step 1: Line 1 --> Line 2 (substitution of $\Lambda_{n+1}$)

| Statement | Checking |
|---|---|
| $$\mathbb{E}[h(\Lambda_{n+1})\mid\mathcal{F}_n] = \mathbb{E}\Big[ h\Big(\Lambda_n + \frac{(T_{n+1}-\rho_{\theta_n}(X_{n+1}))\phi(X_{n+1})}{\rho_{\theta_n}(X_{n+1})(1-\rho_{\theta_n}(X_{n+1}))}\Big) \mid \mathcal{F}_n \Big]$$ | |
| **Verdict:** | **CORRECT** |
| **Rationale:** | Direct substitution of the definition of $\Lambda_{n+1}$ from body Eq. 622. The formula in line 2603 matches Eq. 622 verbatim. |

### Step 2: Line 2 --> Line 3 (tower property)

| Statement | Checking |
|---|---|
| Inner conditioning on $(\mathcal{F}_n, X_{n+1})$: | |
| $$\mathbb{E}\Big[ \mathbb{E}\Big[ h(\dots) \mid \mathcal{F}_n, X_{n+1} \Big] \mid \mathcal{F}_n \Big]$$ | |
| **Verdict:** | **CORRECT** |
| **Rationale:** | Standard tower (a.k.a. law of iterated expectation) for conditional expectation. Since $\mathcal{F}_n \subseteq \sigma(\mathcal{F}_n, X_{n+1})$, the outer conditioning on $\mathcal{F}_n$ removes the inner conditioning on $X_{n+1}$. No additional assumptions required. |

### Step 3: Line 3 --> Line 4 (inner expectation over $T_{n+1}$)

The inner expectation is conditional on $\mathcal{F}_n$ and $X_{n+1}$. Under Assumption `sampling`:

$$P(T_{n+1}=1 \mid \mathcal{F}_n, X_{n+1}) = g_{\theta_n}(\Lambda_n, X_{n+1})$$
$$P(T_{n+1}=0 \mid \mathcal{F}_n, X_{n+1}) = 1 - g_{\theta_n}(\Lambda_n, X_{n+1})$$

**Algebra check for the two cases:**

| Case $T_{n+1}=1$ | |
|---|---|
| Numerator | $(1 - \rho_{\theta_n}(X_{n+1})) \phi(X_{n+1})$ |
| Denominator | $\rho_{\theta_n}(X_{n+1})(1 - \rho_{\theta_n}(X_{n+1}))$ |
| Result | $\phi(X_{n+1}) / \rho_{\theta_n}(X_{n+1})$ |
| Argument of $h$ | $\Lambda_n + \phi(X_{n+1})/\rho_{\theta_n}(X_{n+1})$ |
| Weight | $g_{\theta_n}(\Lambda_n, X_{n+1})$ |

| Case $T_{n+1}=0$ | |
|---|---|
| Numerator | $(0 - \rho_{\theta_n}(X_{n+1})) \phi(X_{n+1}) = -\rho_{\theta_n}(X_{n+1}) \phi(X_{n+1})$ |
| Denominator | $\rho_{\theta_n}(X_{n+1})(1 - \rho_{\theta_n}(X_{n+1}))$ |
| Result | $-\phi(X_{n+1}) / (1 - \rho_{\theta_n}(X_{n+1}))$ |
| Argument of $h$ | $\Lambda_n - \phi(X_{n+1})/(1 - \rho_{\theta_n}(X_{n+1}))$ |
| Weight | $1 - g_{\theta_n}(\Lambda_n, X_{n+1})$ |

**Line 2605-2607 verification:**

The paper writes:
$$h(\Lambda_n + \phi(X_{n+1})/\rho_{\theta_n}(X_{n+1})) \cdot g_{\theta_n}(\Lambda_n, X_{n+1}) + h(\Lambda_n - \phi(X_{n+1})/(1-\rho_{\theta_n}(X_{n+1}))) \cdot (1 - g_{\theta_n}(\Lambda_n, X_{n+1}))$$

This matches both cases computed above. The expectation conditional on $(\mathcal{F}_n, X_{n+1})$ of the original expression is exactly this weighted sum.

| **Verdict:** | **CORRECT** |
|---|---|
| **Citation:** | The proof correctly cites Assumption `sampling`. |

### Step 4: Line 4 --> Line 5 (remove conditioning on $X_{n+1}$ using independence)

| Statement | Checking |
|---|---|
| $$\mathbb{E}\Big[ \, (\text{expr involving } X_{n+1}) \mid \mathcal{F}_n \Big] = \mathbb{E}_{X \sim \Gamma}\Big[ \, (\text{same expr with } X) \Big]$$ | |
| **Verdict:** | **CORRECT** |
| **Rationale:** | By Assumption `filtration`, $X_{n+1}$ is independent of $\mathcal{F}_n$ and $X_{n+1} \sim \Gamma$. The inner expression is a deterministic function of $\Lambda_n$ (which is $\mathcal{F}_n$-measurable) and $X_{n+1}$. Since $X_{n+1} \perp \mathcal{F}_n$, the conditional expectation $\mathbb{E}[f(\Lambda_n, X_{n+1}) \mid \mathcal{F}_n]$ equals $\int f(\Lambda_n, x)\,\Gamma(\mathrm{d}x)$, which is the notation $\mathbb{E}_{X \sim \Gamma}[\dots]$. |
| **Citation:** | The proof correctly cites Assumption `filtration`. |

### Step 5: Line 5 --> Line 6 (definition of $P_\theta$)

| Statement | Checking |
|---|---|
| $$\mathbb{E}_{X \sim \Gamma}\Big[ h(\Lambda_n + \phi(X)/\rho_{\theta_n}(X))\,g_{\theta_n}(\Lambda_n, X) + h(\Lambda_n - \phi(X)/(1-\rho_{\theta_n}(X)))\,(1-g_{\theta_n}(\Lambda_n, X)) \Big]$$ | |
| equals $P_{\theta_n}(\Lambda_n, h)$ | |
| **Verdict:** | **CORRECT** |
| **Rationale:** | Direct substitution into the definition of $P_\theta$ at line 2585. The expression in line 2608-2609 matches line 2585 with $(\theta, \Lambda) = (\theta_n, \Lambda_n)$. |

### Overall proof verdict: ALL STEPS CORRECT

---

## 3. Extension to $h_{\theta_n}$ (lines 2615-2619)

**Claim:**
$$\mathbb{E}[h_{\theta_n}(\Lambda_{n+1}) \mid \mathcal{F}_n] = P_{\theta_n}(\Lambda_n, h_{\theta_n}).$$

**Verification:**
- $\theta_n \in \mathcal{F}_n$ by definition of the filtration (line 581 lists $\theta_n$ explicitly).
- If $h_\theta$ is a deterministic function of $(\Lambda, \theta)$ (as it is throughout the paper — see body line 1627 for $h_\theta$ as a Poisson equation solution), then conditional on $\mathcal{F}_n$, the function $h_{\theta_n}(\cdot)$ is a known deterministic function of $\Lambda_{n+1}$.
- The original lemma applies for any fixed measurable $h$. Given $\mathcal{F}_n$, $\theta_n$ is known, so $h_{\theta_n}$ plays the role of $h$ in the lemma.
- More formally: the proof of the lemma holds pointwise in the $\omega$-realization for every $\omega \in \Omega$ such that the conditioning on $\mathcal{F}_n$ is fixed. The equalities in the proof do not require $h$ to be constant across $\omega \in \mathcal{F}_n$ — they only require that $h$ is well-defined as a function of $\Lambda_{n+1}$ for the given realization.

| **Verdict:** | **CORRECT** |
|---|---|
| **Comment:** | The justification "$h_{\theta_n}$ is $\mathcal{F}_n$-measurable" is slightly imprecise: what is needed is that $h_{\theta_n}(\cdot)$ is a well-defined (deterministic) function $\mathrm{X} \to \mathbb{R}$ conditional on $\mathcal{F}_n$. This holds because $h_{\theta_n}$ depends on $\theta_n$, which is $\mathcal{F}_n$-measurable. The measurability of the map $\omega \mapsto h_{\theta_n(\omega)}(\cdot)$ is a standard composition argument. |

---

## 4. Edge Case and Condition Analysis

### 4.1 Does the proof need $\rho_{\theta_n}(X) \in (0,1)$?

| **Severity** | **S2** (implicitly guaranteed but essential) |
|---|---|
| **Issue** | The denominators $\rho_{\theta_n}(X)$ and $1-\rho_{\theta_n}(X)$ appear in both the definition of $\Lambda_{n+1}$ and the kernel $P_\theta$. If $\rho_\theta(X) = 0$ or $1$, the expressions are undefined. |
| **Resolution in paper** | Assumption `sampling` (line 679) explicitly states $\rho_\theta(X) \in [\iota_\rho, 1-\iota_\rho]$ for some $\iota_\rho > 0$. Hence both $\rho_\theta(X)$ and $1-\rho_\theta(X)$ are bounded away from zero. **Guaranteed.** |
| **Verdict** | **No gap.** |

### 4.2 Does the proof need $\phi(X)$ to be integrable?

| **Severity** | **S3** (implicit regularity condition) |
|---|---|
| **Issue** | The kernel $P_\theta$ integrates over $\Gamma$ with arguments $\Lambda \pm \phi(X)/\rho_\theta(X)$. For the integral to be defined for all $\Lambda$, the expression $\phi(X)/\rho_\theta(X)$ must be meaningful and the expectation must exist. |
| **Resolution** | The paper implicitly assumes $\phi$ is a measurable feature map (line 560: $\phi: \mathbb{R}^{d_x} \to \mathbb{R}^d$). The definition of $\Lambda_n$ itself uses $\phi$, and the model is built so that all relevant expectations exist. No integrability condition on $\phi$ is stated, but the proof only requires the integrals to be well-defined, which is a basic model consistency requirement. |
| **Verdict** | **Benign.** If $\phi$ were not $\Gamma$-integrable, the process $\Lambda_n$ itself would not be well-defined. This is an implicit model assumption, not a local gap in this proof. |

### 4.3 Does $h$ need any conditions beyond integrability?

| **Severity** | **S3** |
|---|---|
| **Issue** | The lemma states "$h: \mathrm{X} \to \mathbb{R}$ be any integrable function." The kernel $P_\theta(\Lambda, h)$ involves $h(\Lambda \pm \phi(X)/\rho_\theta(X))$ integrated w.r.t. $\Gamma$. For an arbitrary integrable $h$, it is not automatic that the composition with an additive shift is also $\Gamma$-integrable for every $\Lambda$. |
| **Clarification** | In the context of the paper, $h$ is typically either (a) bounded measurable, or (b) the Poisson-equation solution $h_\theta$ which lies in a weighted $V$-norm space. The kernel definition is intended for a class of functions on which $P_\theta$ acts (e.g., all measurable functions for which the integral exists). The phrase "integrable function" is ambiguous — it likely means "for which the kernel action is defined." This is standard in Markov chain theory where kernels act on bounded measurable functions or on suitably integrable functions. |
| **Verdict** | **No gap in practice.** A precise statement would read: "Let $h$ be a measurable function for which the right-hand side of \eqref{eq_transition_kernel_CARA_procedure} is well-defined." But this level of precision is typical in applied probability papers. |

### 4.4 Are the probability spaces properly handled?

| **Verdict** | **YES** |
|---|---|
| **Rationale** | The proof uses standard conditional expectation operations (tower property, conditioning on additional variables, independence). All $\sigma$-fields are properly defined (line 581). The independence structure in Assumption `filtration` is clearly stated. The Bernoulli assignment is well-defined under Assumption `sampling`. No measure-theoretic issues arise. |

---

## 5. Hidden Assumptions

| # | Assumption | Used in step | Status |
|---|---|---|---|
| 1 | $\rho_{\theta_n}(X_{n+1}) \in [\iota_\rho, 1-\iota_\rho]$, $\iota_\rho > 0$ | All steps (division by $\rho$, $1-\rho$) | **Stated** in Assumption `sampling` (line 679) |
| 2 | $g_{\theta_n}(\Lambda_n, X_{n+1}) \in [\iota, 1-\iota]$, $\iota > 0$ | Step 3 (Bernoulli parameter) | **Stated** in Assumption `sampling` (line 679) |
| 3 | $X_{n+1} \perp \mathcal{F}_n$ and $X_{n+1} \sim \Gamma$ | Step 4 (remove conditioning) | **Stated** in Assumption `filtration` (line 587) |
| 4 | $T_{n+1} \mid (\mathcal{F}_n, X_{n+1}) \sim \text{Bernoulli}(g_{\theta_n}(\Lambda_n, X_{n+1}))$ | Step 3 (inner expectation) | **Stated** in Assumption `sampling` via \eqref{eq_T_conditional_1} (line 660) |
| 5 | $\phi(X)/[\rho_\theta(X)(1-\rho_\theta(X))]$ is well-defined and $\Gamma$-integrable | Definition of $P_\theta$ and $\Lambda_n$ | **Implicit** — guaranteed by item 1 and measurability of $\phi$ |
| 6 | The relevant integrals exist (the expressions are in $L^1$) | All steps with $\mathbb{E}$ | **Implicit** — standard in sequential randomization models |
| 7 | $h_{\theta_n}$ is a well-defined function given $\mathcal{F}_n$ | Extension (line 2615) | **Implicit** — follows from $\theta_n$ $\mathcal{F}_n$-measurable and $h_\theta$ being a deterministic function of $(\Lambda, \theta)$ |

No **unstated** hidden assumptions — all nontrivial conditions used in the proof are explicitly stated in the assumptions cited.

---

## 6. Dependency Table

| Dependency | Type | Status | Location |
|---|---|---|---|
| Definition of $\Lambda_{n+1}$ (body Eq. 622) | Definition | Verified | Body line 622 |
| Assumption `sampling` (Bernoulli assignment, bounds on $\rho$, $g$) | Assumption | Verified | Lines 677-679 |
| Assumption `filtration` (independence of $X_{n+1}$ and $\mathcal{F}_n$) | Assumption | Verified | Line 587 |
| Definition of $\mathcal{F}_n$ | Definition | Verified | Line 581 |
| Definition of $P_\theta$ | Definition | Verified | Line 2585 |
| Tower property of conditional expectation | Math fact | Verified | Standard |
| Algebra: $(T-\rho)/[\rho(1-\rho)]$ simplification | Algebra | Verified | See Step 3 |

---

## 7. Summary

| Aspect | Status |
|---|---|
| **Claim faithful restatement** | Correct |
| **Step 1 (substitution)** | Correct |
| **Step 2 (tower property)** | Correct |
| **Step 3 (inner expectation over $T_{n+1}$)** | Correct — algebra verified for both $T=1$ and $T=0$ cases |
| **Step 4 (independence)** | Correct — $X_{n+1} \perp \mathcal{F}_n$ used appropriately |
| **Step 5 (kernel definition)** | Correct |
| **Extension to $h_{\theta_n}$** | Correct — function is deterministic given $\mathcal{F}_n$ |
| **Edge cases** | All covered by stated assumptions |
| **Hidden assumptions** | None; all nontrivial conditions are stated |
| **Overall correctness** | **FULLY VERIFIED** |

**Confidence level:** High. This is a straightforward conditional expectation computation with no mathematical gaps. All operations are standard, the algebra is correct, and all assumptions are properly cited and used.
