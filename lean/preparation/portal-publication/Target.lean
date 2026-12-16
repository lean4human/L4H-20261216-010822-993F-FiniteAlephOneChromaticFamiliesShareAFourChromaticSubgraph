import Mathlib

/-!
Paul Erdős, *Some problems on finite and infinite graphs*, Contemporary Mathematics 65
(1987), printed p. 224, Question 4.

“It seems more likely that any finite set of ℵ₁-chromatic graphs have a common
4-chromatic (ℵ₀-chromatic?) subgraph.”

This proposition takes the four-chromatic branch for finite families. `IsContained`
allows a separate injective adjacency-preserving map into each member of the family.
-/

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (V : Fin n → Type) (G : ∀ i, SimpleGraph (V i)),
    (∀ i, Nonempty ((G i).Coloring (Cardinal.aleph 1 : Cardinal.{0}).out) ∧
      ¬ Nonempty ((G i).Coloring ℕ)) →
    ∃ (W : Type) (H : SimpleGraph W),
      H.Colorable 4 ∧ ¬ H.Colorable 3 ∧ ∀ i, SimpleGraph.IsContained H (G i)
