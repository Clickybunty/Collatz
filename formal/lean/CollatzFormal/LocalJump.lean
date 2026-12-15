import CollatzFormal.Mask
import CollatzFormal.Deviation

namespace Collatz.Word
variable (w : Word)

def remAt (i : ℕ) := w.top i % w.d

theorem noJumpBound (hd : 0 < w.d) (n : ℕ)
    (no : ∀ i < n, 3*w.base i + 1 ≤ 2^w.a i*w.base (i+1)) :
    2^S w.a n*w.remAt n ≤ 3^n*w.remAt 0 := by
  induction n with
  | zero => simp [S]
  | succ n ih =>
    have a (j) : w.remAt j+w.d*w.base j = w.top j := Nat.mod_add_div ..
    have f : 2^w.a n*w.remAt (n+1) ≤ 3*w.remAt n := by
      nlinarith only [w.shift n hd,congrArg (fun x => 2^w.a n*x) (a (n+1)),
        a n,Nat.mul_le_mul_left w.d (no n (by omega))]
    rw [show S w.a (n+1) = S w.a n + w.a n from Finset.sum_range_succ _ _,
      pow_add 2,mul_assoc,pow_succ]
    nlinarith only [Nat.mul_le_mul_left (2^S w.a n) f,ih (fun i hi => no i (by omega))]

theorem localJump (hd : 0 < w.d) (n : ℕ) (hn : n ≤ w.k)
    (rise : 3^n < 2^S w.a n) (order : w.remAt 0 ≤ w.remAt n) :
    1 < w.q ↔ ∃ i < n, 2^w.a i*w.base (i+1) < 3*w.base i+1 := by
  constructor
  · intro h
    have pos : 0 < w.remAt 0 := by
      by_contra! hz
      have e : w.remAt 0 = 0 := by omega
      rw [remAt,top_zero] at e
      have := (w.q_one hd).mpr (Nat.dvd_of_mod_eq_zero e)
      omega
    by_contra! no
    exact (not_lt_of_ge (w.noJumpBound hd n no))
      (lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right rise pos)
        (Nat.mul_le_mul_left _ order))
  · rintro ⟨i,hi,g⟩
    exact (w.defect hd).mpr ⟨i,by omega,g⟩

/-- An open realization near the rational fixed point must close. -/
theorem maskClearance (hd : 0 < w.d) (n : ℕ) (o : Odd n)
    (path : ∀ i < w.k, v (U^[i] n) = w.a i)
    (near : |(B w.a w.k:ℤ)-(w.d:ℤ)*n| < (2:ℤ)^(S w.a w.k+1)) :
    U^[w.k] n = n ∧ w.q = 1 := by
  have oy : Odd (U^[w.k] n) := by
    obtain ⟨i,hi⟩ := Nat.exists_eq_succ_of_ne_zero (show w.k ≠ 0 by have := w.len; omega)
    rw [hi,Function.iterate_succ_apply']
    exact oddU _
  have f := (maskIff w.a n w.k _ o oy (fun i _ => w.pos i)).mpr ⟨rfl,path⟩
  have d : 2^S w.a w.k = w.d+3^w.k := by unfold d at *; omega
  have e : (B w.a w.k:ℤ)-(w.d:ℤ)*n =
      (2:ℤ)^S w.a w.k*((U^[w.k] n:ℤ)-n) := by
    have p : (2:ℤ)^S w.a w.k*U^[w.k] n = 3^w.k*(n:ℤ)+B w.a w.k := by exact_mod_cast f
    have z : (2:ℤ)^S w.a w.k = w.d+3^w.k := by exact_mod_cast d
    linarith only [p,congrArg (fun x : ℤ => x*n) z]
  rw [e,abs_mul,abs_of_pos (by positivity : (0:ℤ)<2^S w.a w.k),pow_succ,
    mul_lt_mul_iff_right₀ (by positivity : (0:ℤ)<2^S w.a w.k)] at near
  rw [abs_lt] at near
  rw [Nat.odd_iff] at o oy
  have ret : U^[w.k] n = n := by omega
  refine ⟨ret,(w.q_one hd).mpr ⟨n,?_⟩⟩
  rw [ret,d,add_mul] at f
  omega
end Collatz.Word
