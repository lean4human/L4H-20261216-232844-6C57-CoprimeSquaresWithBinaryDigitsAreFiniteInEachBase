import Mathlib

def wishpool_target_prop : Prop :=
  ∀ g : ℕ, 5 ≤ g →
    Set.Finite {a : ℕ |
      Nat.Coprime a g ∧
      (∃ x : ℕ, 0 < x ∧ a = x ^ 2) ∧
      (∃ S : Finset ℕ, a = Finset.sum S (fun n => g ^ n))}
