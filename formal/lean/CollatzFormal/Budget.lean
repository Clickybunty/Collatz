import CollatzFormal.PhaseBound
import CollatzFormal.Extremes
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
open Real
noncomputable section
namespace Collatz
namespace Cycle
variable {w : Word} (c : Cycle w)
def loop : Loop w where
  x i := c.x i
  pos i := by exact_mod_cast (show 0 < c.x i by have := c.large i; omega)
  per i := by rw [c.per]
  step i := by exact_mod_cast c.step i

include c
theorem clearDen : w.q = 1 := by
  have hd := (canonical c.loop 0).1
  apply (w.q_one hd).mpr
  have e := (closure w.a c.x w.k (fun i _ => c.step i)).mp (by simpa using c.per 0)
  have he : (w.d:ℤ) = D w.a w.k := by
    unfold Word.d at hd ⊢
    rw [Int.ofNat_sub (by omega)]
    simp [D]
  rw [← he] at e
  exact ⟨c.x 0,by exact_mod_cast e.symm⟩

theorem zEq (i : ℕ) : w.z i = c.x i := by
  have e := (canonical c.loop i).2
  rw [c.clearDen, Nat.cast_one,div_one] at e
  exact_mod_cast (show (c.x i:ℚ) = w.z i from e).symm

theorem primitive : Primitive w := by
  intro i j hi hj h
  have rot : w.rot i = w.rot j := funext h
  apply c.inj i j hi hj
  rw [← c.zEq,← c.zEq j]
  simp [Word.z,Word.top,rot]

theorem budget (u : ℕ) (mn : ∀ i, c.x u ≤ c.x i) :
    (S w.a w.k:ℝ)*log 2 ≤ w.k*log (3+1/(c.x u:ℝ)) := by
  have pos (i) : (0:ℝ) < c.x i := by exact_mod_cast (show 0 < c.x i by have := c.large i; omega)
  have pn := pos u
  let L := log (3+1/(c.x u:ℝ))
  have aux (n : ℕ) : (S w.a n:ℝ)*log 2 + log (c.x n) ≤ n*L + log (c.x 0) := by
    induction n with
    | zero => simp [S]
    | succ i ih =>
      have t : (2:ℝ)^w.a i*c.x (i+1) ≤ (3+1/(c.x u:ℝ))*c.x i := by
        have eq : (2:ℝ)^w.a i*c.x (i+1) = 3*c.x i+1 := by exact_mod_cast c.step i
        rw [eq,add_mul,one_div,inv_mul_eq_div]
        exact add_le_add_right ((one_le_div pn).mpr (by exact_mod_cast mn i)) _
      have h := log_le_log (mul_pos (by positivity) (pos _)) t
      rw [log_mul (by positivity) (pos _).ne',log_pow,log_mul (by positivity) (pos _).ne'] at h
      rw [show S w.a (i+1) = S w.a i+w.a i from Finset.sum_range_succ _ _]
      push_cast
      unfold L at *
      linarith
  have z := aux w.k
  rw [show c.x w.k = c.x 0 by simpa using c.per 0] at z
  exact le_of_add_le_add_right z

theorem smallE (u : ℕ) (mn : ∀ i, c.x u ≤ c.x i) :
    0 < excess w ∧ excess w < (w.k:ℝ)/c.x u ∧ S w.a w.k ≤ 2*w.k := by
  have pn : (1:ℝ) < c.x u := by exact_mod_cast c.large u
  have pn' : (0:ℝ) < c.x u := by linarith
  have kp : (0:ℝ) < w.k := by exact_mod_cast (show 0 < w.k by have := w.len; omega)
  have up := c.budget u mn
  have lo : (3:ℝ)^w.k < 2^S w.a w.k := by
    have := (canonical c.loop 0).1
    unfold Word.d at this
    exact_mod_cast (show 3^w.k < 2^S w.a w.k by omega)
  have l := log_lt_log (by positivity) lo
  rw [log_pow,log_pow] at l
  have lp := log_le_sub_one_of_pos (by norm_num : (0:ℝ) < (2:ℝ)⁻¹)
  rw [log_inv] at lp
  have p : 0 < log 2 := by linarith
  have z := log_le_sub_one_of_pos (show (0:ℝ)<(3+1/(c.x u:ℝ))/3 by positivity)
  rw [log_div (by positivity) (by norm_num)] at z
  have lim : log (3+1/(c.x u:ℝ)) < log ((2:ℝ)^2) := by
    apply log_lt_log (by positivity)
    linarith [(div_lt_one pn').mpr pn]
  rw [log_pow] at lim
  norm_num only [Nat.cast_ofNat] at lim
  unfold excess alpha
  refine ⟨?_,?_,?_⟩
  · field_simp
    linarith
  · have hh : log (3+1/(c.x u:ℝ))-log 3 < log 2/c.x u := by
      have b : (3+1/(c.x u:ℝ))/3-1 < log 2/c.x u := by field_simp; linarith
      exact z.trans_lt b
    have a := mul_lt_mul_of_pos_left hh kp
    rw [← mul_div_assoc] at a
    apply lt_of_mul_lt_mul_right _ p.le
    rw [sub_mul,mul_assoc,div_mul_cancel₀ _ p.ne',div_mul_eq_mul_div]
    linarith
  · have hh : (S w.a w.k:ℝ) ≤ 2*w.k := by
      apply le_of_mul_le_mul_right _ p
      linarith [mul_lt_mul_of_pos_left lim kp]
    exact_mod_cast hh
end Cycle

theorem logGap (w : Word) (p : 0 < excess w) (h : excess w ≤ 1) :
    0 < (2:ℝ)^S w.a w.k/3^w.k-1 ∧ (2:ℝ)^S w.a w.k/3^w.k-1 ≤ excess w := by
  have e : exp (excess w * log 2) = (2:ℝ)^S w.a w.k/3^w.k := by
    unfold excess alpha
    rw [sub_mul,mul_assoc,div_mul_cancel₀ _ (log_pos (by norm_num : (1:ℝ)<2)).ne',
        exp_sub, exp_nat_mul,exp_nat_mul, exp_log (by norm_num),exp_log (by norm_num)]
  have t := convexOn_exp.2 (Set.mem_univ (log 2)) (Set.mem_univ 0) p.le
    (sub_nonneg.mpr h) (by ring)
  simp only [smul_eq_mul,mul_zero,add_zero,e,exp_log (by norm_num : (0:ℝ)<2),exp_zero] at t
  refine ⟨?_,by linarith⟩
  rw [← e,sub_pos,one_lt_exp_iff]
  exact mul_pos p (log_pos (by norm_num))
end Collatz
