import Mathlib

open scoped BigOperators
open Finset Polynomial SimpleGraph

def wishpool_target_prop : Prop :=
  ∀ (V E : Type) [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
    (src tgt : E → V),
    ((∀ i : E, src i ≠ tgt i) ∧
      Function.Injective (fun i : E => s(src i, tgt i)) ∧
      (SimpleGraph.fromEdgeSet (Set.range fun i : E => s(src i, tgt i))).IsTree) →
    2 ≤ Fintype.card E →
    ∀ (n : E → ℕ), (∀ i, 2 ≤ n i) →
    ∀ (w : E → ℕ → ℝ),
      (∀ (i : E) (j : ℕ), j ∈ Finset.Icc 1 (n i - 1) → 0 < w i j) →
    ∀ tau ∈ Set.Icc (-1 : ℝ) 1, ∀ z : ℂ,
      let p : Polynomial ℝ :=
        ∑ k ∈ Fintype.piFinset (fun i => Finset.Icc 1 (n i - 1)),
          C (∏ i : E, w i (k i)) *
            (∑ st : V → Bool,
              C (tau ^ (Finset.univ.filter (fun i => st (src i) ≠ st (tgt i))).card) *
                X ^ (∑ v ∈ Finset.univ.filter (fun v => st v = true),
                  (∑ i ∈ Finset.univ.filter (fun i => src i = v), k i) +
                  (∑ i ∈ Finset.univ.filter (fun i => tgt i = v), (n i - k i))))
      (p.map (algebraMap ℝ ℂ)).IsRoot z → ‖z‖ = 1
