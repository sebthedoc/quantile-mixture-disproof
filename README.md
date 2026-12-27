# A Counterexample to the Quantile Mixture Conjecture of Chen, Liu, Liu and Wang

Archived on Zenodo: [doi:10.5281/zenodo.25694356](https://doi.org/10.5281/zenodo.25694356) (version 1.1.0); all versions: [doi:10.5281/zenodo.25693127](https://doi.org/10.5281/zenodo.25693127).

A refutation of the conjecture was announced earlier by Zixuan He (Zenodo 10.5281/zenodo.24669509, 30 November 2026). That record has since been removed. We have not seen it, including any proof it gave, cannot tell whether it contains any of the results here, and claim no priority.

Source: Y. Chen, P. Liu, Y. Liu and R. Wang, *Ordering and inequalities for mixtures on risk aggregation*, arXiv:2007.12338v2, Conjecture 1 (Mathematical Finance 32, 421-451; the journal text was not read).

Conjecture 1 of Chen, Liu, Liu and Wang is false, already in its weakest form (iii), for every n >= 2 and every strictly positive non-uniform weight vector (Lean-checked).

## The counterexample

Let lambda_1, ..., lambda_n be positive, not all equal, with sum one, put a_i = n lambda_i, and let
F = (1 - 1/n) U[0, eps] + (1/n) U[0, 1] with eps > 0 small. Some law of a sum with marginals the laws of
a_i X, X ~ F, is not the law of any sum with all n marginals equal to F. The proof is in
[the note](note/quantile-mixture-note.pdf).

## Further results

For n >= 2 and a doubly stochastic matrix Lambda:

- The aggregation set of F is contained in that of the quantile mixture of F by Lambda for all tuples F of laws
  with decreasing densities if and only if Lambda is a permutation matrix. The same holds for strictly
  decreasing, increasing and strictly increasing densities.
- One law with a strictly decreasing density separates the aggregation sets of its scaled versions for every n
  and all positive a, b with equal sums and max b < max a. The cases with b majorised by a and max b = max a,
  b not a permutation of a, are not decided.
- A lower bound for the total variation distance between the separating law and the other aggregation set.
  It is a lower bound only.

## The authors' question on uniform marginals

In Section 9, before Conjecture 1, the authors write of their Proposition 2: "It remains unclear whether the
same conclusion holds for n = 2 or other choices of Lambda." For n = 2 and all entries of Lambda equal to 1/2
the conclusion fails; for uniform marginals and other Lambda the question remains open. The example is proved
by hand; its impossibility part also follows from Theorem 3.4 of Mao, Wang and Wang, *Sums of standard uniform
random variables* (arXiv:1811.11981v2). The results above use non-uniform marginals and do not answer the
question.

## What Lean checks

| Statement | Lean names | File |
|---|---|---|
| Form (iii) fails for every n >= 2 and every positive non-uniform lambda | `conjecture_iii_false`, `not_subset` | `QuantileMixture` |
| The density of the counterexample law | `F_eq_withDensity`, `density_antitone`, `density_support` | `QuantileMixture` |
| Classification of Lambda | `quantileMix_scale`, `classification_decreasing`, `classification_strictly_decreasing`, `classification_increasing`, `classification_of` (covers strictly increasing), `separation` | `Classification` |
| One law for all problems | `localisation`, `univF_strictDec`, `universal_witness`, `universal_form_iii`, `universal_matrix`, `universal_increasing` | `Universal` |
| Total variation at fixed eps | `tv_lower` | `Distance` |

The namespaces are `QuantileMixture` and, for the last three files, `QuantileClassification`. There is no
`sorry`, `admit` or `native_decide`; the axioms are `propext`, `Classical.choice` and `Quot.sound`.

## Not formalised

- That forms (i), (ii) and the main statement are false because each implies (iii).
- The uniform example for n = 2.
- The limit form of the total variation bound.
- The paper speaks of random variables on an atomless space and Lean of couplings. That the two give the same
  laws is standard and not formalised.

## Limits

The methods are elementary. They do not touch the inequality for Value-at-Risk that the paper proves. In Lean a
decreasing density lives on a bounded interval, a subclass of the paper's class. The counterexample, the classification, the universal law, the distance bound, the proofs, the Lean files, the check of the statements and the search for an earlier answer were produced by AI; the search was not exhaustive, and no human referee has examined the work.

## Build

Lean 4.36.0 with Mathlib v4.36.0 (commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, pinned in
`lake-manifest.json`).

```sh
lake exe cache get
lake build
```

`./check.sh` runs the same build.

The build prints the axioms of the main statements. `QuantileMixture.lean` also shows warnings about
deprecations and unused variables.

## Layout

```text
lean/QuantileMixture.lean, Classification.lean, Universal.lean, Distance.lean
check.sh
note/quantile-mixture-note.tex, .pdf
CITATION.cff, LICENSE, RELEASE_NOTES_v1.0.0.md, RELEASE_NOTES_v1.1.0.md, .zenodo.json
lakefile.toml, lake-manifest.json, lean-toolchain
```

## License

This repository is licensed under the Apache License, Version 2.0. See [LICENSE](LICENSE).
