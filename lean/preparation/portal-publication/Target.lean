import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Data.Nat.Choose.Basic

open scoped Pointwise

/-- The ordinary iterated sumset, with the empty sum at zero. -/
def NathansonP12.sumset (A : Finset ℤ) : ℕ → Finset ℤ
  | 0 => {0}
  | h + 1 => NathansonP12.sumset A h + A

/-- The size at step h for a normalized triple with largest element b. -/
def NathansonP12.trajectoryEntry (h b : ℕ) : ℕ :=
  Nat.choose (h + 2) 2 - Nat.choose (h + 2 - b) 2

/-- Nathanson's Problem 12, using the counting formula from Theorem 9. -/
def wishpool_target_prop : Prop :=
  ∀ (ℓ : ℕ), 4 ≤ ℓ → ∀ trajectory : Fin ℓ → ℕ,
    (∃ A : Finset ℤ, A.card = 3 ∧
      ∀ i : Fin ℓ, trajectory i = (NathansonP12.sumset A (i.val + 1)).card) ↔
    (∃ b : ℕ, 2 ≤ b ∧ b ≤ ℓ + 1 ∧
      ∀ i : Fin ℓ, trajectory i = NathansonP12.trajectoryEntry (i.val + 1) b)
