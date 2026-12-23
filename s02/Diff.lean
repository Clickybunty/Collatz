import Grain
namespace Collatz.S02
open Grain
set_option maxHeartbeats 4000000
set_option maxRecDepth 8000

def clean : ℕ → ℕ → ℕ
 | 0,x => x
 | n+1,x => if 2 ∣ x then clean n (x/2) else if 3 ∣ x then clean n (x/3) else x

def C (x : ℕ) := clean x x

theorem strip (n x b : ℕ) (u : Nat.Coprime 2 b) (v : Nat.Coprime 3 b) :
    b ∣ clean n x ↔ b ∣ x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [clean]
    split
    · rename_i h
      rw [ih]
      exact ⟨fun a => Nat.dvd_trans a (Nat.div_dvd_of_dvd h),
        fun a => u.symm.dvd_of_dvd_mul_left (by rw [Nat.mul_div_cancel' h]; exact a)⟩
    split
    · rename_i h
      rw [ih]
      exact ⟨fun a => Nat.dvd_trans a (Nat.div_dvd_of_dvd h),
        fun a => v.symm.dvd_of_dvd_mul_left (by rw [Nat.mul_div_cancel' h]; exact a)⟩
    rfl

theorem normal (n x : ℕ) (p : 0 < x) (h : x ≤ n) :
    0 < clean n x ∧ ¬2 ∣ clean n x ∧ ¬3 ∣ clean n x ∧ clean n x ∣ x := by
  induction n generalizing x with
  | zero => omega
  | succ n ih =>
    rw [clean]
    split
    · rename_i a
      obtain ⟨i,j,k,l⟩ := ih (x/2) (by omega) (by omega)
      exact ⟨i,j,k,l.trans (Nat.div_dvd_of_dvd a)⟩
    split
    · rename_i a
      obtain ⟨i,j,k,l⟩ := ih (x/3) (by omega) (by omega)
      exact ⟨i,j,k,l.trans (Nat.div_dvd_of_dvd a)⟩
    exact ⟨p,by assumption,by assumption,dvd_refl _⟩

def L (t : Tape) (i j h : ℕ) := (top t i : ℤ) + top t j - 2*top t h
variable (t : Tape) (hd : 0 < d t) (i j h : ℕ)
include hd
theorem allDiv (a : d t ∣ top t 0) (n : ℕ) : (d t : ℤ) ∣ top t n := by
  have b := (residue t hd n).2.mpr (Nat.mod_eq_zero_of_dvd a)
  exact_mod_cast Nat.dvd_of_mod_eq_zero b
theorem L6a (a : d t ∣ top t 0) : (d t : ℤ) ∣ L t i j h :=
  dvd_sub (dvd_add (allDiv t hd a i) (allDiv t hd a j))
    (dvd_mul_of_dvd_right (allDiv t hd a h) _)
theorem L6b (a : d t ∣ top t 0) : (2*(d t : ℤ)) ∣ L t i j h := by
  obtain ⟨x,hx⟩ := (realize t hd a i).2.1
  obtain ⟨y,hy⟩ := (realize t hd a j).2.1
  refine ⟨(x:ℤ)+y+1-z t h,?_⟩
  rw [L,(realize t hd a i).1,(realize t hd a j).1,(realize t hd a h).1,hx,hy]
  push_cast
  ring
theorem L6c (a : d t ∣ top t 0) : d t ∣ C (L t i j h).natAbs := by
  obtain ⟨u,v⟩ := units t hd
  exact (strip _ _ _ u v).mpr (by simpa using Int.natAbs_dvd_natAbs.mpr (L6a t hd i j h a))
theorem L6d (p : 0 < C (L t i j h).natAbs) (s : C (L t i j h).natAbs < d t) :
    ¬ d t ∣ top t 0 := fun a => s.not_ge (Nat.le_of_dvd p (L6c t hd i j h a))
theorem L6e (p : 0 < C (L t i j h).natAbs) (s : C (L t i j h).natAbs < d t) :
    1 ≤ top t 0 % d t := by
  have a := mt Nat.dvd_of_mod_eq_zero (L6d t hd i j h p s)
  omega
def word (w : Tape) (l : 1 < w.k) : Word := ⟨w.k,w.a,l,w.pos,w.per⟩
theorem noCycle (l : 1 < t.k) (a : ¬ d t ∣ top t 0) : ¬ Nonempty (Cycle (word t l)) := by
  rintro ⟨c⟩
  have e := (closure t.a c.x t.k (fun i _ => c.step i)).mp (by simpa [word] using c.per 0)
  rw [← castD t hd,← zero] at e
  exact a ⟨c.x 0,by exact_mod_cast e.symm⟩
theorem L6f (l : 1 < t.k) (p : 0 < C (L t i j h).natAbs) (s : C (L t i j h).natAbs < d t) :
    ¬ Nonempty (Cycle (word t l)) := noCycle t hd l (L6d t hd i j h p s)
theorem L6g (p : 0 < C (L t i j h).natAbs) :
    g t ∣ C (L t i j h).natAbs ∧ d t ≤ q t * C (L t i j h).natAbs := by
  have a (n : ℕ) : (g t : ℤ) ∣ top t n := by
    rw [← gcdAll t hd n]
    exact_mod_cast Nat.gcd_dvd_left (top t n) (d t)
  have b : (g t : ℤ) ∣ L t i j h :=
    dvd_sub (dvd_add (a i) (a j)) (dvd_mul_of_dvd_right (a h) _)
  obtain ⟨u,v⟩ := units t hd
  have gd : g t ∣ d t := Nat.gcd_dvd_right ..
  have e : g t ∣ C (L t i j h).natAbs :=
    (strip _ _ _ (u.of_dvd_right gd) (v.of_dvd_right gd)).mpr
      (by simpa using Int.natAbs_dvd_natAbs.mpr b)
  exact ⟨e,by rw [mul_comm,← (Grain.reduced t hd 0).2.1]; exact Nat.mul_le_mul_right _ (Nat.le_of_dvd p e)⟩
theorem pair (p : 0 < C ((top t i : ℤ)-top t j).natAbs)
    (s : C ((top t i : ℤ)-top t j).natAbs < d t) : ¬ d t ∣ top t 0 := by
  apply L6d t hd i j j <;> rw [L,show (top t i : ℤ)+top t j-2*top t j=top t i-top t j by ring] <;> assumption
end Collatz.S02
