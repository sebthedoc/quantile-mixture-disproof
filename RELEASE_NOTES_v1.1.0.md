# v1.1.0: which quantile mixtures keep the inclusion

A refutation of the conjecture was announced earlier by Zixuan He (Zenodo 10.5281/zenodo.24669509, 30 November 2026). That record has since been removed. We have not seen it, including any proof it gave, cannot tell whether it contains any of the results here, and claim no priority.

## New
- For doubly stochastic Lambda, the inclusion holds for all decreasing densities if and only if Lambda is a
  permutation matrix; the same for strictly decreasing, increasing and strictly increasing densities.
- One law with a strictly decreasing density for all n and all positive a, b with equal sums and max b < max a.
- A total variation lower bound (lower bound only).
- Lean files `Classification.lean`, `Universal.lean`, `Distance.lean` and `check.sh`.

## Changed
- The uniform example for n = 2 is a proposition of its own, proved by hand, with a reference to Theorem 3.4
  of Mao, Wang and Wang (arXiv:1811.11981v2). For n = 2 and all entries of Lambda equal to 1/2 the conclusion
  of the paper's Proposition 2 fails; for uniform marginals and other Lambda the question remains open.
- The variants for strictly decreasing and increasing densities are now Lean-checked.
- Small corrections: existence of eps, the point mass F^0, inclusion symbols, reference data.

`QuantileMixture.lean` is unchanged.
