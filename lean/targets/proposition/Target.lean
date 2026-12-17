import Mathlib

def leeSumset (A B : Set ℕ) : Set ℕ :=
  {n | ∃ a ∈ A, ∃ b ∈ B, a + b = n}

noncomputable def leeSumsetCounting (A B : Set ℕ) (x : ℝ) : ℕ :=
  (leeSumset A B ∩ Set.Icc 1 (Nat.floor x)).ncard

noncomputable def leePrimeCounting (x : ℝ) : ℕ :=
  ({p : ℕ | Nat.Prime p} ∩ Set.Icc 1 (Nat.floor x)).ncard

def wishpool_target_prop : Prop :=
  ∀ A B : Set ℕ,
    (∀ a ∈ A, 0 < a) →
    (∀ b ∈ B, 0 < b) →
    (leeSumset A B).Pairwise Nat.Coprime →
    ∀ x : ℝ, 1 ≤ x → leeSumsetCounting A B x ≤ leePrimeCounting x
