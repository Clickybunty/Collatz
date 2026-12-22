import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Finset.Card
import Mathlib.Logic.Function.Iterate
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

-- Local copy of the parity lemma from CollatzFormal.VisitCover, isolated from project oleans.
def shortStep (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2
theorem shortExact (x : ℕ) : 2*shortStep x = 3^(x%2)*x+x%2 := by
  unfold shortStep
  by_cases e : x%2=0
  · simp [e]; omega
  · rw [show x%2=1 by omega]
    simp
    omega

theorem shortClass (x y b : ℕ)
    (h : ∀ i < b, shortStep^[i] x%2 = shortStep^[i] y%2) :
    x ≡ y [MOD 2^b] := by
  induction b generalizing x y with
  | zero => simp [Nat.ModEq,Nat.mod_one]
  | succ b ih =>
    have e : x%2=y%2 := h 0 (by omega)
    have d := ih (shortStep x) (shortStep y) (fun i hi => by
      simpa only [Function.iterate_succ_apply] using h (i+1) (by omega))
    have l := d.mul_left' 2
    rw [shortExact,shortExact,e,← pow_succ'] at l
    exact Nat.ModEq.cancel_left_of_coprime
      (((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _)
      (Nat.ModEq.add_right_cancel' _ l)


def bits (b x : ℕ) (i : Fin b) := shortStep^[i.val] x % 2

open Classical in
theorem distinctBlocks (n b : ℕ) (I : Finset ℕ)
    (inj : Function.Injective (fun i : ℕ => shortStep^[i] n))
    (small : ∀ i ∈ I, shortStep^[i] n < 2^b) :
    (I.image (fun i => bits b (shortStep^[i] n))).card = I.card := by
  classical
  apply Finset.card_image_iff.mpr
  intro i hi j hj eq
  have r := shortClass (shortStep^[i] n) (shortStep^[j] n) b
    (fun k hk => congrFun eq ⟨k,hk⟩)
  unfold Nat.ModEq at r
  rw [Nat.mod_eq_of_lt (small i hi), Nat.mod_eq_of_lt (small j hj)] at r
  exact inj r

end MethodM
#print axioms MethodM.shortExact
#print axioms MethodM.shortClass
#print axioms MethodM.distinctBlocks
#print axioms MethodM.single
#print axioms MethodM.coarea
#print axioms MethodM.dual
#print axioms MethodM.signedBound
#print axioms MethodM.forcedOne
