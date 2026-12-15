import CollatzFormal.GrowthMasks
import Mathlib.Data.Nat.Fib.Basic

namespace Collatz
open Nat

theorem fibSix (k : ℕ) :
    fib (6*k) % 4 = 0 ∧ fib (6*k+1) % 4 = 1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.mul_succ]
    have a := fib_add_two (n := 6*k)
    have b := fib_add_two (n := 6*k+1)
    have c := fib_add_two (n := 6*k+2)
    have d := fib_add_two (n := 6*k+3)
    have e := fib_add_two (n := 6*k+4)
    have f := fib_add_two (n := 6*k+5)
    norm_num [Nat.add_assoc] at a b c d e f ⊢
    omega

theorem fibFive (k : ℕ) : fib (6*k+5) % 4 = 1 := by
  have h := fibSix k
  have a := fib_add_two (n := 6*k)
  have b := fib_add_two (n := 6*k+1)
  have c := fib_add_two (n := 6*k+2)
  have d := fib_add_two (n := 6*k+3)
  norm_num [Nat.add_assoc] at a b c d ⊢
  omega

theorem firstMask (x : ℕ) : v x = 1 ↔ x % 4 = 3 := by
  constructor
  · intro h
    have e := exactStep x
    rw [h,pow_one] at e
    have o := Nat.odd_iff.mp (oddU x)
    omega
  · intro h
    exact (uniqueStep (x := x) (a := 1) (y := (3*x+1)/2)
      (Nat.odd_iff.mpr (by omega)) (by rw [pow_one]; omega)).1.symm

theorem primeFirst {p : ℕ} (_hp : Nat.Prime p) :
    v p = 1 ↔ p % 4 = 3 := firstMask p

theorem fibBarrier (k : ℕ) :
    v (fib (6*k+1)) ≠ 1 ∧ v (fib (6*k+5)) ≠ 1 := by
  rw [Ne,Ne,firstMask,firstMask]
  have := fibSix k
  have := fibFive k
  omega

theorem criticalFirst {x : ℕ} (o : Odd x) (h : 1 < x) (c : Critical x) :
    v x = 1 := by
  have r : x ≤ U x := rising x 1 (c 1)
  have p := posV o
  by_contra hn
  have e := Nat.mul_le_mul_right (U x)
    (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 2 ≤ v x))
  rw [exactStep,show (2:ℕ)^2 = 4 by decide] at e
  omega

theorem joined12 {x : ℕ} (a : v x = 1) (b : v (U x) = 2)
    (c : v (U (U x)) = 1) : x % 32 = 27 := by
  have e := exactStep x
  have f := exactStep (U x)
  rw [a,pow_one] at e
  rw [b,show (2:ℕ)^2 = 4 by decide] at f
  have := (firstMask _).mp c
  omega

theorem blockBound {l s : ℕ} (lo : 2^s < 3^l)
    (hi : 2*3^l ≤ 3*2^s) : 3^l < 2^(s+1) ∧ l ≠ 3 := by
  rw [pow_succ]
  refine ⟨by omega,?_⟩
  rintro rfl
  by_cases h : s ≤ 4
  · have := Nat.pow_le_pow_right (by decide : 0 < 2) h
    norm_num at hi this
    omega
  · have := Nat.pow_le_pow_right (by decide : 0 < 2) (show 5 ≤ s by omega)
    norm_num at lo this
    omega

theorem blockStay (s : Schedule) (k l : ℕ) :
    s.rep (k+l) = s.rep k ↔
      ∀ j < l, v (U^[k+j] (s.rep k)) = s.a (k+j) := by
  constructor
  · intro h j hj
    rw [← h]
    exact (s.repSpec (k+l)).2.2 _ (by omega)
  · intro h
    apply le_antisymm _ (s.increasing (by omega))
    apply s.leastRep (s.repSpec k).1
    intro i hi
    by_cases b : i < k
    · exact (s.repSpec k).2.2 i b
    · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (by omega : k ≤ i)
      exact h j (by omega)

theorem blockJump (s : Schedule) {k l j : ℕ} (hj : j < l)
    (bad : v (U^[k+j] (s.rep k)) ≠ s.a (k+j)) :
    s.rep k + s.modulus k ≤ s.rep (k+l) := by
  obtain ⟨t,e⟩ := s.nested (by omega : k ≤ k+l)
  have ne : t ≠ 0 := by
    intro z
    rw [z,mul_zero,add_zero] at e
    exact bad ((blockStay s k l).mp e j hj)
  rw [e]
  have h := Nat.mul_le_mul_left (s.modulus k) (show 1 ≤ t by omega)
  rw [mul_one] at h
  omega

theorem fibShift (i : ℕ) : fib (i+24) % 48 = fib i % 48 := by
  have e := fib_add i 23
  rw [show fib 23 = 28657 by decide, show fib 24 = 46368 by decide] at e
  change fib (i+24) = fib i * 28657 + fib (i+1) * 46368 at e
  omega

theorem fibGate (k : ℕ) :
    fib (24*k+10) % 48 = 7 ∧ fib (24*k+22) % 48 = 47 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 24*(k+1)+10 = (24*k+10)+24 by omega,
        show 24*(k+1)+22 = (24*k+22)+24 by omega,fibShift,fibShift]
    exact ih

theorem criticalSeven {x : ℕ} (h : x % 16 = 7) (c : Critical x) :
    v x = 1 ∧ v (U x) = 1 ∧ v (U (U x)) = 2 ∧ x % 32 = 7 := by
  have a := (firstMask x).mpr (by omega)
  have e := exactStep x
  rw [a,pow_one] at e
  have b := (firstMask (U x)).mpr (by omega)
  have f := exactStep (U x)
  rw [b,pow_one] at f
  have r : x ≤ U (U (U x)) := rising x 3 (c 3)
  have d : v (U (U x)) = 2 := by
    have p := posV (oddU (U x))
    have n : v (U (U x)) ≠ 1 := fun z => by
      have := (firstMask _).mp z
      omega
    by_contra hn
    have t := Nat.mul_le_mul_right (U (U (U x)))
      (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 3 ≤ v (U (U x))))
    rw [exactStep,show (2:ℕ)^3 = 8 by decide] at t
    omega
  have g := exactStep (U (U x))
  rw [d,show (2:ℕ)^2 = 4 by decide] at g
  have := Nat.odd_iff.mp (oddU (U (U x)))
  exact ⟨a,b,d,by omega⟩

theorem fifteen {x : ℕ} (h : x % 16 = 15) :
    v x = 1 ∧ v (U x) = 1 ∧ v (U (U x)) = 1 := by
  have a := (firstMask x).mpr (by omega)
  have e := exactStep x
  rw [a,pow_one] at e
  have b := (firstMask (U x)).mpr (by omega)
  have f := exactStep (U x)
  rw [b,pow_one] at f
  exact ⟨a,b,(firstMask _).mpr (by omega)⟩

theorem fiveCover (t : ℕ) :
    5 ∣ 2651+8192*t ∨ 5 ∣ 3977+12288*t ∨ 5 ∣ 4475+13824*t ∨
    5 ∣ 7553+23328*t ∨ 5 ∣ 4249+13122*t := by
  have h : t%5 = 0 ∨ t%5 = 1 ∨ t%5 = 2 ∨ t%5 = 3 ∨ t%5 = 4 := by omega
  rcases h with z|z|z|z|z
  · right; right; left; omega
  · right; left; omega
  · left; omega
  · right; right; right; right; omega
  · right; right; right; left; omega
end Collatz
