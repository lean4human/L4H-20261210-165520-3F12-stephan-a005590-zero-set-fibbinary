import Mathlib

/-- The signed recurrence defining OEIS A005590. -/
def a005590 : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n + 2 =>
      if (n + 2) % 2 = 0 then a005590 ((n + 2) / 2)
      else a005590 ((n + 2) / 2 + 1) - a005590 ((n + 2) / 2)
termination_by n => n
decreasing_by all_goals omega

/-- The two low bits are never both one after a right shift. -/
def a005590No11 (n : ℕ) : Prop := ∀ j : ℕ, (n >>> j) % 4 ≠ 3

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, a005590 (3 * n) = 0 ↔ a005590No11 n
