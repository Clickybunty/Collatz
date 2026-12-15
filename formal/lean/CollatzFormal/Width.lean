import CollatzFormal.Entropy
namespace Collatz
open Real
noncomputable section

def F (r : ℝ) := r^r / (r-1)^(r-1)
def theta (r : ℝ) := log (F r) / log 3

theorem log_F {r : ℝ} (h : 1 < r) : log (F r) = logF r := by
  have hr : 0 < r := by linarith
  have ht : 0 < r-1 := by linarith
  rw [F,log_div (by positivity) (by positivity),log_rpow hr,log_rpow ht,logF]

theorem logF_pos {r : ℝ} (h : 1 < r) : 0 < logF r := by
  have ht : 0 < r-1 := by linarith
  have a := log_lt_log ht (show r-1 < r by linarith)
  unfold logF
  nlinarith [log_pos h]

theorem R06 {w : Word} (r : Loop w) (pr : Primitive w)
    (u v : ℕ) (b : ∀ i, r.x u ≤ r.x i ∧ r.x i ≤ r.x v) :
    (2:ℝ)/3 * (w.k:ℝ)^(1/theta w.avg) ≤ (w.q:ℝ)*((r.x v : ℝ)-r.x u) := by
  have hd := (canonical r 0).1
  have pq : (0:ℚ) < w.q := by exact_mod_cast w.qp hd
  have hz (i : ℕ) : w.z u ≤ w.z i ∧ w.z i ≤ w.z v := by
    have e := b i
    rw [(canonical r u).2,(canonical r i).2,(canonical r v).2,
        div_le_div_iff_of_pos_right pq,div_le_div_iff_of_pos_right pq] at e
    exact_mod_cast e
  have hk := w.len
  have ne : w.z 0 ≠ w.z 1 := fun e => Nat.zero_ne_one (w.zInj hd pr 0 1 (by omega) hk e)
  have diff : 2 ≤ w.z v-w.z u := by
    have := hz 0
    have := hz 1
    have := Nat.odd_iff.mp (w.oddZ hd 0)
    have := Nat.odd_iff.mp (w.oddZ hd 1)
    omega
  let l := Nat.log 3 ((w.z v-w.z u)/2)+1
  have en : log w.k ≤ (l:ℝ)*logF w.avg := w.entropy hd pr _ _ hz
  have pk : (0:ℝ) < w.k := by exact_mod_cast (show 0 < w.k by omega)
  have lt : (w.k:ℝ)^(1/theta w.avg) ≤ (3:ℝ)^l := by
    have hp := logF_pos (w.avg_gt hd)
    apply (Real.log_le_log_iff (by positivity) (by positivity)).mp
    rw [log_rpow pk,log_pow,theta,log_F (w.avg_gt hd),one_div,inv_div]
    have h3 := log_pos (by norm_num : (1:ℝ)<3)
    rw [div_mul_eq_mul_div,div_le_iff₀ hp]
    nlinarith [mul_le_mul_of_nonneg_left en h3.le]
  have width : (2:ℝ)*3^l ≤ 3*((w.z v:ℝ)-w.z u) := by
    have a := Nat.pow_log_le_self 3 (show (w.z v-w.z u)/2 ≠ 0 by omega)
    have t : 2*3^l + 3*w.z u ≤ 3*w.z v := by unfold l; rw [pow_succ]; omega
    have c : (2:ℝ)*3^l+3*w.z u ≤ 3*w.z v := by exact_mod_cast t
    linarith
  have eq (i : ℕ) : (w.q:ℝ)*(r.x i : ℝ) = w.z i := by
    have h : (w.q:ℚ)*r.x i = w.z i := by
      rw [(canonical r i).2,mul_div_cancel₀ _ pq.ne']
    exact_mod_cast h
  rw [mul_sub,eq,eq]
  linarith
end
end Collatz
