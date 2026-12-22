import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace MethodM

def mark (x t : ℕ) : ℤ := if x ≤ t then 1 else 0
def cross (x y t : ℕ) : ℤ := if x ≤ t ∧ t < y then 1 else 0

theorem single (x y t : ℕ) :
    mark x t - mark y t = cross x y t - cross y x t := by
  unfold mark cross
  split_ifs <;> omega

def net (t : ℕ) : List (ℕ × ℕ) → ℤ
  | [] => 0
  | (x,y)::l => mark x t - mark y t + net t l

def flux (t : ℕ) : List (ℕ × ℕ) → ℤ
  | [] => 0
  | (x,y)::l => cross x y t - cross y x t + flux t l

theorem coarea (t : ℕ) (l : List (ℕ × ℕ)) : net t l = flux t l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    obtain ⟨x,y⟩ := a
    rw [net, flux, single, ih]

def gap (f : ℕ → ℤ) : List (ℕ × ℕ) → ℤ
  | [] => 0
  | (x,y)::l => f x - f y + gap f l

def cost : List (ℕ × ℕ) → ℤ
  | [] => 0
  | (x,y)::l => |(x:ℤ)-y| + cost l

theorem dual (f : ℕ → ℤ) (lip : ∀ x y, |f x - f y| ≤ |(x:ℤ)-y|)
    (l : List (ℕ × ℕ)) : |gap f l| ≤ cost l := by
  induction l with
  | nil => simp [gap, cost]
  | cons a l ih =>
    obtain ⟨x,y⟩ := a
    rw [gap, cost]
    exact (abs_add_le _ _).trans (add_le_add (lip x y) ih)

theorem signedBound (p n a b : ℚ)
    (hp : a*p ≤ b*n) (hn : a*n ≤ b*p) :
    (a+b)*|p-n| ≤ (b-a)*(p+n) := by
  rcases le_total n p with h|h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    linarith
  · rw [abs_of_nonpos (sub_nonpos.mpr h)]
    linarith

theorem forcedOne (x y N a : ℕ) (step : 2^a*y=3*x+1)
    (pos : 1 ≤ a) (lo : N ≤ y) (band : 3*x+1 < 4*N) : a = 1 := by
  by_contra h
  have ha : 2 ≤ a := by omega
  have t : 4 ≤ 2^a := by
    calc
      4 = 2^2 := by decide
      _ ≤ 2^a := Nat.pow_le_pow_right (by decide) ha
  have := Nat.mul_le_mul t lo
  omega

end MethodM
#print axioms MethodM.single
#print axioms MethodM.coarea
#print axioms MethodM.dual
#print axioms MethodM.signedBound
#print axioms MethodM.forcedOne
