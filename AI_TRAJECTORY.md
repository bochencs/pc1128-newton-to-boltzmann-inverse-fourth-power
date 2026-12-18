# AI Session Trajectory (PC-1128)

- **Problem:** PC-1128 (*Newton-to-Boltzmann limit for a gas with inverse-power interactions*)
- **Trace file:** [`trace/session_trace.jsonl`](trace/session_trace.jsonl) (192 chronological UTC events, redacted for privacy)

## Workflow Summary

1. **Problem analysis & literature verification:** Reviewed Saffirio (`arXiv:1602.05355`), Deng–Hani–Ma (`arXiv:2503.01800`), Bodineau–Gallagher–Saint-Raymond–Simonella (Bourbaki 1247, 2026), Ayi (2017), Le Bihan (`arXiv:2408.03597`), and fixed-range microscopic theorem inputs Deng–Jiang–Wu (`arXiv:2611.20208v1`, Theorem 1.8) and the September 23, 2026 manuscript (`SHA-256: dce9fe5976f17b8953a134a43868b1d12c988093963472be3ac5f31e9cac2066`).
2. **Proof & hypothesis audit:** Verified $s=4$ classical scattering and $\theta^-2.5$ cross-section asymptotic, fractional-moment $3/5$ and Gevrey-$7/6$ cutoff-independent Boltzmann lifespan and convergence $f_R \to f$, every hypothesis of Deng–Jiang–Wu Theorem 1.8, grand-canonical to smooth fixed-$N$ chaotic law conversion, simultaneous diagonal cutoff removal, and exact $N\varepsilon^2 = 1$ dilation.
3. **Formal & computational checks:** Verified all 5 theorems in `PC1128.lean` under Lean 4.35.0 (`-DwarningAsError=true`) and executed `verify_pc1128.py --stress` offline.
