# PC-1128: Newton-to-Boltzmann Limit for an Inverse-Fourth-Power Gas

This repository provides a complete mathematical resolution of **PC-1128** (*Newton-to-Boltzmann limit for a gas with inverse-power interactions*) for the repulsive inverse-fourth-power potential $\Phi(r) = \kappa r^{-4}$ ($s = 4 > 1$, $\kappa > 0$), accompanied by a Lean 4.35.0 formalization of supporting analytic-series and diagonal-schedule lemmas and a standalone Python verifier.

## Main Result

**Theorem.** For every coupling $\kappa > 0$ and every smooth nonnegative initial probability density $f_0$ in the Gaussian-weighted analytic or Gevrey-$7/6$ class specified in `PROOF.md` (including explicit compactly supported spatially inhomogeneous non-equilibrium data with nonzero collision operator), there exist a common positive kinetic time interval $[0, T]$, a classical nonnegative probability solution $f(t)$ of the **spatially inhomogeneous nonlinear non-cutoff Boltzmann equation** with the exact inverse-fourth-power collision kernel ($B(g, \theta) \sim \frac{\sqrt{3\pi\kappa}}{4} \theta^{-5/2}$ against solid angle), a diverging microscopic tail-cutoff schedule $R_N \to +∞$ (with macroscopic range $R_N \varepsilon_N \to 0$, $N(R_N\varepsilon_N)^3 \to 0$, and exact Boltzmann–Grad scaling $N\varepsilon_N^2 = 1$), and a sequence of smooth symmetric fixed-$N$ Newtonian initial laws $P_N \in C_c^∞(\mathbb{R}^{6N})$ with uniform Gaussian marginal bounds and asymptotic factorization such that for **every** fixed marginal order $k \ge 1$,
$$\lim_{N \to ∞} \sup_{0 \le t \le T} \bigl\| P_N^{(k)}(t) - f(t)^{\otimes k} \bigr\|_{L^1} = 0.$$

### Scope & External Input Disclosure

- **External fixed-range input:** For each fixed cutoff radius $R$, the microscopic limit relies on the fixed-range Boltzmann–Grad theorem of Deng, Jiang, and Wu (`arXiv:2611.20208v1`, Theorem 1.8; independently also available via the September 23, 2026 fixed-range manuscript cited as `[2]` in `PROOF.md`). All hypotheses (potential regularity, singular core, convexity, initial data, kinetic lifespan, ensemble, and $L^1$/total-variation convergence topology) are explicitly verified in `PROOF.md` §5.
- **Prepared laws & diagonal cutoff removal:** Following the problem statement's explicit allowance (*"any truncation of the long tail being removed in the limit"* and *"smooth initial data with fast velocity decay whose $k$-particle marginals factorize asymptotically"*), the proof constructs prepared smooth symmetric fixed-$N$ laws and removes the tail truncation along a single diagonal schedule $R_N \to ∞$ without claiming a quantitative removal rate or universality over arbitrary chaotic preparations.
- **Checker note:** Although the problem index lists `has_checker: true` (describing a narrower Lean milestone with untruncated forces at every finite $N$ and IID initial states), that narrower milestone remains open; `PC1128.lean` formalizes five supporting analytic-series, Catalan/geometric majorant, and simultaneous diagonal-schedule theorems (`ratio_bounds`, `radius_cost`, `analytic_bound`, `geometric_bound`, and `simultaneous_cutoff`) rather than a `Challenge.lean`/`Solution.lean` comparator. The complete mathematical proof resides in `PROOF.md`.

## Repository Contents

- `PROOF.md` — Complete self-contained mathematical proof (§§1–8).
- `PC1128.lean` — Lean 4.35.0 / Mathlib formalization of 5 supporting theorems (zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]` only).
- `verify_pc1128.py` — Pure Python 3 standard-library verifier checking cutoff identities, exponents, derivative weights, Catalan/tree bounds, and exact-$N$ label sampling (supports default and `--stress` modes).
- `check_lean.sh`, `lakefile.toml`, `lean-toolchain`, `lake-manifest.json` — Reproducible Lean 4.35.0 build configuration.
- `outputs/verification_output.txt` — Recorded verification transcript.
- `trace/session_trace.jsonl` & `AI_TRAJECTORY.md` — Redacted chronological UTC session trajectory.
- `SHA256SUMS.txt` — SHA-256 manifest of repository artifacts.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc1128.py --stress
shasum -a 256 -c SHA256SUMS.txt
```
