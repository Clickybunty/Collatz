import More
namespace Collatz.S03
open Grain S02
set_option maxHeartbeats 3000000
abbrev Weights := List (ℤ × ℕ)
def lin (t : Tape) (w : Weights) (j : ℕ) : ℤ :=
  (w.map fun z => z.1 * (top t (z.2+j):ℤ)).sum
def H (t : Tape) (w : Weights) := S02.C (lin t w 0).natAbs
variable (t : Tape) (hd : 0 < d t) (w : Weights)
include hd
theorem inheritD (a : d t ∣ top t 0) : (d t:ℤ) ∣ lin t w 0 := by
  induction w with
  | nil => exact dvd_zero _
  | cons z w ih =>
    exact dvd_add (dvd_mul_of_dvd_right (allDiv t hd a (z.2+0)) z.1) ih
theorem inheritCore (a : d t ∣ top t 0) : d t ∣ H t w := by
  obtain ⟨u,v⟩ := units t hd
  exact (strip _ _ _ u v).mpr (by simpa using Int.natAbs_dvd_natAbs.mpr (inheritD t hd w a))
theorem multiplier (a : d t ∣ top t 0) (p : 0 < H t w) :
    ∃ m : ℕ, H t w = d t*m ∧ 0 < m ∧ Nat.Coprime 6 m ∧ (m%6=1 ∨ m%6=5) := by
  have hn : 0 < (lin t w 0).natAbs := by
    by_contra! h
    unfold H at p
    rw [show (lin t w 0).natAbs=0 by omega] at p
    exact (by decide : ¬ 0 < S02.C 0) p
  obtain ⟨x,y⟩ := coreUnits _ hn
  obtain ⟨m,e⟩ := inheritCore t hd w a
  have dv : m ∣ S02.C (lin t w 0).natAbs := ⟨d t, e.trans (mul_comm ..)⟩
  have u := x.of_dvd_right dv
  have v := y.of_dvd_right dv
  have l := Nat.prime_two.coprime_iff_not_dvd.mp u
  have r := Nat.prime_three.coprime_iff_not_dvd.mp v
  exact ⟨m,e,by omega,u.mul_left v,by omega⟩
theorem interval (p : 0 < H t w) (a b s : ℕ)
    (lo : a*d t < s*H t w) (hi : s*H t w < b*d t)
    (empty : ∀ m : ℕ, 0 < m → Nat.Coprime 6 m → a < s*m → s*m < b → False) :
    ¬ d t ∣ top t 0 := by
  intro u
  obtain ⟨m,e,mp,c,_⟩ := multiplier t hd w u p
  rw [e,mul_comm (d t),← mul_assoc] at lo hi
  exact empty m mp c ((mul_lt_mul_iff_left₀ hd).mp lo) ((mul_lt_mul_iff_left₀ hd).mp hi)
theorem gaps (p : 0 < H t w)
    (test : (H t w < 5*d t ∧ H t w ≠ d t) ∨ (5*d t < H t w ∧ H t w < 7*d t) ∨
      (7*d t < H t w ∧ H t w < 11*d t)) : ¬ d t ∣ top t 0 := by
  intro u
  obtain ⟨m,e,_,_,r⟩ := multiplier t hd w u p
  have split : m=1 ∨ m=5 ∨ m=7 ∨ 11≤m := by omega
  rcases split with h|h|h|h
  · rw [h,mul_one] at e; omega
  · rw [h] at e; omega
  · rw [h] at e; omega
  · have := Nat.mul_le_mul_left (d t) h; omega
theorem five (p : 0 < H t w) (a : H t w < 5*d t) (b : H t w ≠ d t) :
    ¬ d t ∣ top t 0 := gaps t hd w p (.inl ⟨a,b⟩)
theorem finish (l : 1 < t.k) (a : ¬ d t ∣ top t 0) :
    0 < top t 0 % d t ∧ 5 ≤ q t ∧ ¬ Nonempty (Cycle (word t l)) := by
  have h := mt Nat.dvd_of_mod_eq_zero a
  have n := mt (one t hd).mp a
  have := (Grain.reduced t hd 0).2.2.2.2.1
  exact ⟨by omega,minimumQ t hd (by omega),noCycle t hd l a⟩
theorem moreClean (a : d t ∣ top t 0) (s z : ℕ) (u : Nat.Coprime (d t) s)
    (eq : H t w = s*z) : d t ∣ z :=
  u.dvd_of_dvd_mul_left (eq ▸ inheritCore t hd w a)
theorem defect (p n : ℕ) (factor : p^n ∣ d t) (miss : ¬ p^n ∣ H t w) :
    ¬ d t ∣ top t 0 := fun a => miss (factor.trans (inheritCore t hd w a))
omit hd

theorem primeProduct (P : Finset ℕ) (c : ℕ → ℕ) (m : ℕ)
    (pr : ∀ i ∈ P, Nat.Prime i) (dv : ∀ i ∈ P, i^c i ∣ m) :
    (∏ i ∈ P, i^c i) ∣ m := by
  induction P using Finset.induction_on with
  | empty => simp
  | @insert p P h ih =>
    rw [Finset.prod_insert h]
    simp only [Finset.mem_insert,forall_eq_or_imp] at pr dv
    have aux (T : Finset ℕ) (ht : T ⊆ P) : Nat.Coprime (p^c p) (∏ i ∈ T, i^c i) := by
      induction T using Finset.induction_on with
      | empty => simp
      | @insert x T hx ih' =>
        rw [Finset.prod_insert hx]
        have xp := ht (Finset.mem_insert_self x T)
        have ne : p ≠ x := fun e => h (e.symm ▸ xp)
        exact (((Nat.coprime_primes pr.1 (pr.2 x xp)).mpr ne).pow _ _).mul_right
          (ih' (fun y hy => ht (Finset.mem_insert_of_mem hy)))
    exact (aux P (Finset.Subset.refl _)).mul_dvd_of_dvd_of_dvd dv.1 (ih pr.2 dv.2)
include hd
theorem primeCapacity (P : Finset ℕ) (c : ℕ → ℕ)
    (pr : ∀ i ∈ P, Nat.Prime i)
    (force : ∀ m : ℕ, H t w = d t*m → ∀ i ∈ P, i^c i ∣ m)
    (p : 0 < H t w) (s : H t w < d t*(∏ i ∈ P, i^c i)) : ¬ d t ∣ top t 0 := by
  intro u
  obtain ⟨m,e,mp,_⟩ := multiplier t hd w u p
  rw [e] at s
  exact s.not_ge (Nat.mul_le_mul_left _ (Nat.le_of_dvd mp (primeProduct P c m pr (force m e))))
end Collatz.S03
