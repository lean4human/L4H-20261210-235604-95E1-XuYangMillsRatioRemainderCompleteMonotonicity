import Mathlib

open Set Real MeasureTheory Filter
open scoped Topology ContDiff Interval BigOperators

def xuYangCompletelyMonotoneOn (f : ℝ → ℝ) : Prop :=
  ContDiffOn ℝ ∞ f (Ioi 0) ∧
    ∀ m : ℕ, ∀ x : ℝ, 0 < x → 0 ≤ (-1 : ℝ) ^ m * iteratedDeriv m f x

noncomputable def xuYangMillsRatio (x : ℝ) : ℝ :=
  exp (x ^ 2 / 2) * ∫ t in Ioi x, exp (-t ^ 2 / 2)

noncomputable def xuYangY (a b x : ℝ) : ℝ :=
  (x ^ 2 + a) * xuYangMillsRatio x ^ 2 + b * x * xuYangMillsRatio x

noncomputable def xuYangU (k : ℕ) (a b : ℝ) : ℝ :=
  (b + 1) * 2 ^ k * Gamma (k + 1 / 2) / Gamma (1 / 2) +
    (k - a) * (k - 1).factorial *
      ∑ j ∈ Finset.range k, 2 ^ j * Gamma (j + 1 / 2) / (Gamma (1 / 2) * j.factorial)

noncomputable def xuYangD (n : ℕ) (x a : ℝ) : ℝ :=
  xuYangY a (a - 2) x -
    (a - 1 + ∑ k ∈ Finset.Icc 1 n, (-1 : ℝ) ^ k * xuYangU k a (a - 2) / x ^ (2 * k))

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    xuYangCompletelyMonotoneOn (fun x => (-1 : ℝ) ^ n * xuYangD n x (-1))
