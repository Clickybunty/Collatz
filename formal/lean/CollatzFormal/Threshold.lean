import CollatzFormal.PhaseBound
open Real
noncomputable section
namespace Collatz
def θ := theta (8/5)

theorem logF_mono {r b : ℝ} (p : 1 < r) (le : r ≤ b) : logF r ≤ logF b := by
  have pr : 0 < r := by linarith
  have pb : 0 < b := by linarith
  have t : 0 < r-1 := by linarith
  have u : 0 < b-1 := by linarith
  have h := log_le_sub_one_of_pos (show 0 < r/b by positivity)
  have f := log_le_sub_one_of_pos (show 0 < r*(b-1)/(b*(r-1)) by positivity)
  rw [log_div pr.ne' pb.ne'] at h
  rw [log_div (by positivity) (by positivity),log_mul pr.ne' u.ne',log_mul pb.ne' t.ne'] at f
  have a := mul_le_mul_of_nonneg_left f t.le
  have e : (r-1)*(r*(b-1)/(b*(r-1))-1)+(r/b-1) = 0 := by field_simp; ring
  have z := mul_nonneg (sub_nonneg.mpr le) (sub_nonneg.mpr (log_le_log u (by linarith : b-1 ≤ b)))
  unfold logF
  linarith

theorem theta_bounds : 0 < θ ∧ θ < 1 := by
  unfold θ theta
  rw [log_F (by norm_num)]
  have l := log_pos (by norm_num : (1:ℝ) < 3)
  refine ⟨div_pos (logF_pos (by norm_num)) l,?_⟩
  rw [div_lt_iff₀ l,one_mul,logF,show (8:ℝ)/5-1 = 3/5 by norm_num]
  have h := log_lt_log (by norm_num) (by norm_num : (8:ℝ)^8 < 3^8*5^5)
  rw [log_pow,log_mul (by positivity) (by positivity),log_pow,log_pow] at h
  rw [log_div (by norm_num) (by norm_num),log_div (by norm_num) (by norm_num)]
  norm_num at h
  linarith

theorem reduced (w : Word) (hd : 0 < w.d)
    (b : (2:ℝ)^S w.a w.k/3^w.k-1 ≤ excess w) :
    1/(3:ℝ)^periodT w ≤ excess w := by
  let g := Nat.gcd (S w.a w.k) w.k
  let m := S w.a w.k/g
  let t := periodT w
  have gp : 0 < g := Nat.gcd_pos_of_pos_right _ (by have := w.len; omega)
  have ma : m*g = S w.a w.k := Nat.div_mul_cancel (Nat.gcd_dvd_left ..)
  have tk : t*g = w.k := Nat.div_mul_cancel (Nat.gcd_dvd_right ..)
  have d : 3^t < 2^m := by
    by_contra! h
    have r := Nat.pow_le_pow_left h g
    rw [← pow_mul,← pow_mul,ma,tk] at r
    unfold Word.d at hd
    omega
  have a : (3:ℝ)^t+1 ≤ 2^m := by exact_mod_cast (show 3^t+1 ≤ 2^m by omega)
  have z : 1+1/(3:ℝ)^t ≤ 2^m/3^t := by field_simp; linarith
  have h : (2:ℝ)^m/3^t ≤ (2^m/3^t:ℝ)^g := by
    exact le_self_pow₀ (by linarith [show (0:ℝ) < 1/3^t by positivity]) gp.ne'
  rw [div_pow,← pow_mul,← pow_mul,ma,tk] at h
  change 1/(3:ℝ)^t ≤ _
  linarith
end Collatz
