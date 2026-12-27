# A Counterexample to the Quantile Mixture Conjecture of Chen, Liu, Liu and Wang

Archived on Zenodo: [doi:10.5281/zenodo.25693128](https://doi.org/10.5281/zenodo.25693128) (version 1.0.0).

A refutation of the conjecture was announced earlier by Zixuan He (Zenodo 10.5281/zenodo.24669509, 30 November 2026). That record has since been removed. We have not seen it, including any proof it gave, and we claim no priority.

Source: Y. Chen, P. Liu, Y. Liu and R. Wang, *Ordering and inequalities for mixtures on risk aggregation*, arXiv:2007.12338v2, Conjecture 1 (Mathematical Finance 32, 421-451; the journal text was not read).

Conjecture 1 of Chen, Liu, Liu and Wang is false, already in its weakest form (iii), for every n >= 2 and every strictly positive non-uniform weight vector (Lean-checked).

## The counterexample

Let lambda_1, ..., lambda_n be positive, not all equal, with sum one, put a_i = n lambda_i, and let
F = (1 - 1/n) U[0, eps] + (1/n) U[0, 1] with eps > 0 small. Some law of a sum with marginals the laws of
a_i X, X ~ F, is not the law of any sum with all n marginals equal to F. The proof is in
[the note](note/quantile-mixture-note.pdf).

## What Lean checks

| Statement | Lean name (namespace `QuantileMixture`) |
|---|---|
| Form (iii) fails for every n >= 2 and every such lambda | `conjecture_iii_false` |
| The same with an explicit condition on eps | `not_subset` |
| F has a density, non-increasing on its support [0, 1] | `F_eq_withDensity`, `density_antitone`, `density_support` |

The file also checks the instance n = 2, lambda = (3/4, 1/4), eps = 1/20. It contains no `sorry`, `admit` or
`native_decide`; the axioms are `propext`, `Classical.choice` and `Quot.sound`.

## Not formalised

- The other forms (i), (ii) and the main statement are false because each implies (iii). This is a hand argument.
- The versions for increasing and for strictly decreasing densities are hand arguments.
- A uniform example shows that the conclusion of the paper's Proposition 2 does not hold for n = 2, a case
  the authors call unclear (Section 9, before Conjecture 1). It is a hand proof; the impossibility in it also
  follows from Theorem 3.4 of Mao, Wang and Wang, *Sums of standard uniform random variables*
  (arXiv:1811.11981v2).
- The paper speaks of random variables on an atomless space and Lean of couplings. That the two give the same
  laws is standard and not formalised.

## Limits

The method is elementary: a mixture of two uniform laws and a counting inequality. It does not touch the
inequality for Value-at-Risk that the paper proves. The counterexample, the proof, the Lean file, the check of the statement and the search for an earlier answer were produced by AI; the search was not exhaustive, and no human referee has examined the work.

## Build

Lean 4.36.0 with Mathlib v4.36.0 (commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, pinned in
`lake-manifest.json`).

```sh
lake exe cache get
lake build
```

The build prints the axioms of the four main statements. It also shows warnings about deprecations and unused
variables.

## Layout

```text
lean/QuantileMixture.lean
note/quantile-mixture-note.tex, .pdf
CITATION.cff, LICENSE, RELEASE_NOTES_v1.0.0.md, RELEASE_NOTES_v1.0.1.md, .zenodo.json
lakefile.toml, lake-manifest.json, lean-toolchain
```

## License

This repository is licensed under the Apache License, Version 2.0. See [LICENSE](LICENSE).
