import Mathlib

/-- The nonempty fibers of the labeling are ordered by their least positions. -/
def OddBlockQ94.OrderedMinima {n k : ℕ} (label : Fin n → Fin k)
    (first : Fin k → Fin n) : Prop :=
  StrictMono first ∧
    ∀ i : Fin k, label (first i) = i ∧
      ∀ j : Fin n, label j = i → first i ≤ j

/-- Partitions with 2r blocks of odd cardinality. -/
def OddBlockQ94.Source (m r : ℕ) :=
  { label : Fin (m + 2 * r) → Fin (2 * r) //
    (∃ first : Fin (2 * r) → Fin (m + 2 * r), OddBlockQ94.OrderedMinima label first) ∧
      ∀ i : Fin (2 * r), Odd (Nat.card { j : Fin (m + 2 * r) // label j = i }) }

/-- The least position in each block has the parity of its block number. -/
def OddBlockQ94.Target (m r : ℕ) :=
  { label : Fin (m + r) → Fin r //
    ∃ first : Fin r → Fin (m + r), OddBlockQ94.OrderedMinima label first ∧
      ∀ i : Fin r, (first i).val % 2 = i.val % 2 }

def wishpool_target_prop : Prop :=
  ∀ m r : ℕ,
    ∃ f : OddBlockQ94.Source m r → OddBlockQ94.Target m r,
      ∀ p : OddBlockQ94.Target m r,
        Nat.card { q : OddBlockQ94.Source m r // f q = p } = 2 ^ m
