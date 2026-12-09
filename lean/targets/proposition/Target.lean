import Mathlib.Order.Interval.Finset.Nat

/-- The integer block `(M, 2M]` in Kasel's Definition 15. -/
def KaselOrderGadget.block (M : ℕ) : Finset ℕ := Finset.Icc (M + 1) (2 * M)

/-- An in-block arithmetic progression is monotone in neither rank direction. -/
def KaselOrderGadget.APFree (M : ℕ) (rank : ℕ → ℕ) : Prop :=
  ∀ a b c : ℕ, a ∈ KaselOrderGadget.block M → b ∈ KaselOrderGadget.block M →
    c ∈ KaselOrderGadget.block M → a < b → b < c → a + c = 2 * b →
    ¬ (rank a < rank b ∧ rank b < rank c) ∧ ¬ (rank c < rank b ∧ rank b < rank a)

/-- All guards associated with the two values 15 and 16 precede their bottoms. -/
def KaselOrderGadget.Guards (M : ℕ) (rank : ℕ → ℕ) : Prop :=
  ∀ x : ℕ, (x = 15 ∨ x = 16) → ∀ j : ℕ, 1 ≤ j → j ≤ x / 2 →
    rank (2 * M + 2 * j - x) < rank (M + j)

/-- An injective ranking of the finite block encodes a strict linear order of it. -/
def KaselOrderGadget.Feasible (M : ℕ) : Prop :=
  ∃ rank : ℕ → ℕ,
    Set.InjOn rank (KaselOrderGadget.block M) ∧
      KaselOrderGadget.APFree M rank ∧ KaselOrderGadget.Guards M rank

/-- Kasel's conjecture in Remark 30 of arXiv:2609.02939v1. -/
def wishpool_target_prop : Prop :=
  ∀ M : ℕ, 16 ≤ M → ¬ KaselOrderGadget.Feasible M
