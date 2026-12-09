import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.List.OfFn

/-- The position set and its complement are read in increasing order. -/
def shufflePermutationSimilar {k n : ℕ}
    (word : Fin (n + n) → Fin k) (permutation : Equiv.Perm (Fin n)) : Prop :=
  ∃ positions : Finset (Fin (n + n)),
    ∃ leftSize : positions.card = n, ∃ rightSize : positionsᶜ.card = n,
      (∀ i, word (positions.orderEmbOfFin leftSize i) =
        word (positionsᶜ.orderEmbOfFin rightSize (permutation i))) ∨
      (∀ i, word (positionsᶜ.orderEmbOfFin rightSize i) =
        word (positions.orderEmbOfFin leftSize (permutation i)))

/-- Conjecture 3 of Grytczuk, Pawlik and Pleszczyński, in its covering-family form. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, ∃ C : ℕ, ∀ n : ℕ, 0 < n →
    ∃ cover : Finset (Equiv.Perm (Fin n)), cover.card ≤ C * n ∧
      ∀ word : Fin (n + n) → Fin k, (∀ a, Even ((List.ofFn word).count a)) →
        ∃ permutation ∈ cover, shufflePermutationSimilar word permutation
