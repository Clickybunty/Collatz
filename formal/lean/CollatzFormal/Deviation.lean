import CollatzFormal.Return

namespace Collatz
namespace Word
variable (w : Word)

/-- Integer part of the rational fixed point at a rotation. -/
def base (i : ℕ) := w.top i / w.d

/-- A positive rounding defect is necessary and sufficient for a nontrivial denominator. -/
theorem defect (hd : 0 < w.d) :
    1 < w.q ↔ ∃ i < w.k, 2^w.a i*w.base (i+1) < 3*w.base i+1 := by
  constructor
  · intro h
    by_contra! no
    have aux (n : ℕ) (hn : n ≤ w.k) :
        3^n*w.base 0+B w.a n ≤ 2^S w.a n*w.base n := by
      induction n with
      | zero => simp [S,B]
      | succ n ih =>
        rw [B,show S w.a (n+1) = S w.a n+w.a n from Finset.sum_range_succ _ _,
          pow_add 2,mul_assoc (2^S w.a n),pow_succ]
        have r := Nat.mul_le_mul_left (2^S w.a n) (no n hn)
        nlinarith [ih (by omega)]
    have f := aux w.k le_rfl
    have per : w.base w.k = w.base 0 := by
      have e := w.perTop 0
      rw [zero_add] at e
      simp only [base,e]
    rw [per] at f
    have d : 2^S w.a w.k = w.d+3^w.k := by unfold d at *; omega
    rw [d,add_mul] at f
    have le : B w.a w.k ≤ w.d*w.base 0 := by omega
    rw [base,top_zero] at le
    have eq := le_antisymm (Nat.mul_div_le (B w.a w.k) w.d) le
    have := (w.q_one hd).mpr (dvd_of_mul_right_eq _ eq)
    omega
  · rintro ⟨i,_,hi⟩
    by_contra! h
    have one : w.q = 1 := by have := w.qp hd; omega
    have a (j) : w.d*w.base j = w.top j :=
      Nat.mul_div_cancel' (w.divides hd dvd_rfl ((w.q_one hd).mp one) j)
    have f := Nat.mul_lt_mul_of_pos_left hi hd
    rw [mul_add,mul_one,mul_left_comm w.d (2^_),mul_left_comm w.d 3,
      a,a,w.shift i hd] at f
    exact (lt_irrefl _ f)

theorem residueJump (hd : 0 < w.d) :
    1 < w.q ↔ ∃ i < w.k, w.d + 3*(w.top i % w.d) ≤ 2^w.a i*(w.top (i+1) % w.d) := by
  rw [w.defect hd]
  refine exists_congr fun i => and_congr_right fun _ => ?_
  have e := w.shift i hd
  have a (j) : w.top j % w.d + w.d*w.base j = w.top j := Nat.mod_add_div ..
  have f : 2^w.a i*(w.top (i+1)%w.d) + w.d*(2^w.a i*w.base (i+1)) =
      3*(w.top i%w.d) + w.d*(3*w.base i+1) := by
    nlinarith only [e,congrArg (fun x => 2^w.a i*x) (a (i+1)),a i]
  rw [← Nat.succ_le_iff,← mul_le_mul_iff_right₀ hd,Nat.mul_succ]
  omega

theorem denominatorBase (hd : 0 < w.d) : 1 < w.d := by
  have high : 3^2 ≤ (3:ℕ)^w.k := Nat.pow_le_pow_right (by decide) w.len
  have big : 3 ≤ S w.a w.k := by
    by_contra! h
    have := Nat.pow_le_pow_right (by decide : 0 < 2) (show S w.a w.k ≤ 2 by omega)
    unfold d at hd
    norm_num at high this
    omega
  have mod8 (j : ℕ) : 3^j % 8 = 1 ∨ 3^j % 8 = 3 := by
    induction j with
    | zero => simp
    | succ j ih => rw [pow_succ]; omega
  have f := mod8 w.k
  have h : 8 ∣ 2^S w.a w.k := pow_dvd_pow 2 big
  unfold d at *
  omega

/-- At the last internal cut a unit transfer changes just one summand. -/
theorem transfer (v : Word) (n : ℕ) (len : w.k = n+2) (len' : v.k = w.k)
    (sameB : B v.a (n+1) = B w.a (n+1))
    (changed : S v.a (n+1) = S w.a (n+1)+1) :
    B v.a v.k = B w.a w.k + 2^S w.a (n+1) := by
  rw [len',len]
  change 3*B v.a (n+1)+2^S v.a (n+1) =
    3*B w.a (n+1)+2^S w.a (n+1)+2^S w.a (n+1)
  rw [sameB,changed,pow_succ]
  ring

theorem cover (v : Word) (hd : 0 < w.d) (same : v.d = w.d)
    (s : ℕ) (shifted : B v.a v.k = B w.a w.k + 2^s) :
    w.d ∣ w.q*v.q := by
  have a (t : Word) (e : t.d = w.d) : w.d ∣ t.q * B t.a t.k := by
    rw [← e,← t.top_zero,← t.gz (by omega) 0,← t.gq]
    exact ⟨t.z 0,by ring⟩
  have l : w.d ∣ (w.q*v.q)*B v.a v.k := by
    rw [mul_assoc]
    exact dvd_mul_of_dvd_right (a v same) _
  have r : w.d ∣ (w.q*v.q)*B w.a w.k := by
    rw [mul_comm w.q,mul_assoc]
    exact dvd_mul_of_dvd_right (a w rfl) _
  rw [shifted,mul_add] at l
  exact ((Nat.coprime_two_left.mpr (w.oddD hd)).symm.pow_right s).dvd_of_dvd_mul_right
    ((Nat.dvd_add_iff_right r).mpr l)

theorem neighborObstruction (v : Word) (hd : 0 < w.d) (same : v.d = w.d)
    (s : ℕ) (shifted : B v.a v.k = B w.a w.k + 2^s) (cancel : v.q < w.d) :
    1 < w.q := by
  have f := w.cover v hd same s shifted
  by_contra! h
  have e : w.q = 1 := by have := w.qp hd; omega
  rw [e,one_mul] at f
  exact (not_le_of_gt cancel) (Nat.le_of_dvd (v.qp (by omega)) f)

end Word
namespace Cycle
variable {w : Word} (c : Cycle w)

/-- Two consecutive starts cannot both have a small normalized suffix residual. -/
theorem adjacentBarrier (u i : ℕ) (mn : ∀ j, c.x u ≤ c.x j) :
    4*c.x u ≤ 3*max (c.x i) (c.x (i+1))+1 := by
  have f := c.step i
  have p := w.pos i
  by_cases a : w.a i = 1
  · rw [a,pow_one] at f
    have := mn i
    omega
  have g := Nat.mul_le_mul_right (c.x (i+1))
    (Nat.pow_le_pow_right (by decide : 0 < 2) (show 2 ≤ w.a i by omega))
  norm_num at g
  have := mn (i+1)
  omega

theorem suffixResidual (u i h : ℕ) (mn : ∀ j, c.x u ≤ c.x j)
    (e : c.x (i+h) = c.x u) :
    2^S (fun j => w.a (i+j)) h * c.x u -
      (3^h*c.x u + B (fun j => w.a (i+j)) h) = 3^h*(c.x i-c.x u) := by
  have f := openPath (fun j => w.a (i+j)) (fun j => c.x (i+j)) h
    (fun j _ => by simpa only [Nat.add_assoc] using c.step (i+j))
  simp only [e,Nat.add_zero] at f
  have d := Nat.sub_add_cancel (mn i)
  rw [f]
  exact Nat.sub_eq_of_eq_add (by nlinarith only [congrArg (fun x => 3^h*x) d])
end Cycle
end Collatz
