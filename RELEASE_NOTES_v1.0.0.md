# v1.0.0: a counterexample to the quantile mixture conjecture

A refutation of the conjecture was announced earlier by Zixuan He (Zenodo 10.5281/zenodo.24669509, 30 November 2026). That record has since been removed. We have not seen it, including any proof it gave, and we claim no priority.

Conjecture 1 of Chen, Liu, Liu and Wang is false, already in its weakest form (iii), for every n >= 2 (Lean-checked).

## Contents
- `lean/QuantileMixture.lean`: `QuantileMixture.conjecture_iii_false` and `not_subset`; the law used has a
  non-increasing density (`F_eq_withDensity`, `density_antitone`). Axioms: `propext`, `Classical.choice`,
  `Quot.sound`. No `sorry`. Lean 4.36.0, Mathlib v4.36.0.
- `note/quantile-mixture-note.pdf` and its LaTeX source.

## Not formalised
The other forms of the conjecture, the variants for increasing and strictly decreasing densities, and the
uniform example for n = 2 are hand arguments.
