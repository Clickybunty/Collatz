import CollatzFormal.Logarithms
import CollatzFormal.Threshold
import CollatzFormal.Budget

open Real
noncomputable section
namespace Collatz
theorem bigK : 4 < K := by
  have hp := Real.one_le_rpow (by norm_num : (1:ℝ) ≤ 2) (by norm_num : (0:ℝ) ≤ 4.5)
  have h : 20 ≤ Matveev.CReal 2 := by
    unfold Matveev.CReal
    norm_num
    linarith
  have l := lowerLog (by norm_num : (2:ℝ) ≤ 2)
  have g := lowerLog (by norm_num : (2:ℝ) ≤ 3)
  unfold K kappa
  nlinarith [mul_le_mul h l (by norm_num) (by linarith)]

def cut (j : ℕ) := max (1/(2^((8:ℝ)/5)-3))
  (((3:ℝ)^j*3^θ)^(1/(1-θ)))

theorem lengthBound {w : Word} (c : Cycle w) (u : ℕ) (mn : ∀ i, c.x u ≤ c.x i)
    (h : excess w ≤ 1) :
    log (c.x u) < kappa*(1+log 2)+K*log w.k := by
  obtain ⟨p,l,a⟩ := c.smallE u mn
  obtain ⟨d,e⟩ := logGap w p h
  have hd := (canonical c.loop 0).1
  unfold Word.d at hd
  have z := matveev23 _ _ a (show 3^w.k < 2^S w.a w.k by omega)
  have k : (0:ℝ) < w.k := by exact_mod_cast (show 0 < w.k by have := w.len; omega)
  have n : (0:ℝ) < c.x u := by exact_mod_cast (show 0 < c.x u by have := c.large u; omega)
  have g := log_lt_log d (e.trans_lt l)
  rw [log_div k.ne' n.ne'] at g
  rw [log_mul (by norm_num) k.ne'] at z
  unfold K
  linarith

theorem cut_effect {N : ℝ} (n : 1 < N) (j : ℕ) (large : cut j ≤ N) :
    log (3+1/N) ≤ 8/5*log 2 ∧ θ*(log 3+log N) ≤ log N - j*log 3 := by
  have pn : 0 < N := by linarith
  obtain ⟨f,g⟩ := max_le_iff.mp large
  have h : (3:ℝ) < 2^((8:ℝ)/5) := by
    apply lt_of_pow_lt_pow_left₀ 5 (by positivity)
    rw [← Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2)]
    norm_num
  have hh : 3+1/N ≤ (2:ℝ)^(8/5:ℝ) := by
    rw [div_le_iff₀ (by linarith : 0 < (2:ℝ)^((8:ℝ)/5)-3)] at f
    rw [← le_sub_iff_add_le',div_le_iff₀ pn]
    linarith
  have h1 := log_le_log (by positivity) hh
  rw [log_rpow (by norm_num)] at h1
  have h2 := log_le_log (by positivity) g
  rw [log_rpow (by positivity),log_mul (by positivity) (by positivity),log_pow,log_rpow (by norm_num)] at h2
  have hp := sub_pos.mpr theta_bounds.2
  rw [one_div,inv_mul_le_iff₀ hp] at h2
  exact ⟨h1,by linarith⟩

namespace Cycle
variable {w : Word} (c : Cycle w)
theorem H_eq (u v : ℕ) :
    widthLog c.loop u v = (log (c.x v) - log (c.x u))/log 2 := by
  simp [widthLog,height,loop,sub_div]

theorem near (u v : ℕ) (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v)
    (j : ℕ) (hj : 2 ≤ j) (large : cut j ≤ c.x u)
    (hm : c.x v ≤ 3*c.x u)
    (high : widthLog c.loop u v + 2/j < 2) :
    log (c.x u) < kappa*(1+log 2)+K*log w.k ∧
    log w.k ≤ log j + (2+log (c.x u)/log 3)*
      (widthLog c.loop u v-1+4/j)*log 2 := by
  have hu := c.large u
  have pn : (1:ℝ) < c.x u := by exact_mod_cast hu
  have pk : (0:ℝ) < w.k := by exact_mod_cast (show 0 < w.k by have := w.len; omega)
  have pj : (0:ℝ) < j := by exact_mod_cast (show 0 < j by omega)
  have pos := log_pos (by norm_num : (1:ℝ) < 3)
  have p2 := log_pos (by norm_num : (1:ℝ) < 2)
  have mn := fun i => (b i).1
  have hd := (canonical c.loop 0).1
  have e := c.J06 u v b
  have l : (lengthL w u v:ℝ) ≤ 1+log (c.x u)/log 3 := by
    unfold lengthL
    rw [c.zEq,c.zEq,Nat.cast_add,Nat.cast_one,add_comm]
    apply add_le_add_right
    rw [le_div_iff₀ pos,← log_pow]
    apply log_le_log (by positivity)
    have h := Nat.pow_log_le_self 3 (show (c.x v-c.x u)/2 ≠ 0 by omega)
    exact_mod_cast (show 3^Nat.log 3 ((c.x v-c.x u)/2) ≤ c.x u by omega)
  obtain ⟨a1,a2⟩ := cut_effect pn j large
  have ar : w.avg ≤ 8/5 := by
    unfold Word.avg
    rw [div_le_iff₀ pk]
    apply le_of_mul_le_mul_right _ p2
    linarith [c.budget u mn,mul_le_mul_of_nonneg_left a1 pk.le]
  have bd (i) : w.z u ≤ w.z i ∧ w.z i ≤ w.z v := by simp only [c.zEq]; exact b i
  have en : log w.k ≤ lengthL w u v * logF w.avg := w.entropy hd c.primitive _ _ bd
  have eu : log w.k ≤ log (c.x u) - j*log 3 := by
    apply le_trans _ a2
    apply en.trans
    have h : θ = logF (8/5)/log 3 := by rw [θ,theta,log_F (by norm_num)]
    rw [h,show logF (8/5)/log 3 * (log 3 + log (c.x u)) =
        (1+log (c.x u)/log 3)*logF (8/5) by field_simp]
    exact mul_le_mul l (logF_mono (w.avg_gt hd) ar) (logF_pos (w.avg_gt hd)).le
      (by linarith [Nat.cast_nonneg (α := ℝ) (lengthL w u v)])
  obtain ⟨ep,ek,_⟩ := c.smallE u mn
  have tiny : excess w < 1/(3:ℝ)^j := by
    apply ek.trans_le
    rw [← log_le_log_iff (by positivity) (by positivity),log_div pk.ne' (by positivity),
        log_div one_ne_zero (by positivity),log_one,log_pow]
    linarith
  have pow (m : ℕ) : (m:ℝ)+1 ≤ (3:ℝ)^m := by
    induction m with
    | zero => simp
    | succ m ih => rw [pow_succ]; push_cast; linarith [Nat.cast_nonneg (α := ℝ) m]
  have small := tiny.trans (one_div_lt_one_div_of_lt pj (by linarith [pow j]))
  have h1 : excess w ≤ 1 := by
    have h : (2:ℝ) ≤ j := by exact_mod_cast hj
    exact small.le.trans ((div_le_iff₀ pj).mpr (by linarith))
  have red := reduced w hd (logGap w ep h1).2
  have jt : j < periodT w := by
    by_contra! h
    exact (not_lt_of_ge (one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀
      (by norm_num : (1:ℝ) ≤ 3) h))) (red.trans_lt tiny)
  have t := one_div_lt_one_div_of_lt pj (by exact_mod_cast jt : (j:ℝ)<periodT w)
  have hh : 1 ≤ widthLog c.loop u v := by
    rw [H_eq,le_div_iff₀ p2,one_mul,le_sub_iff_add_le,← log_mul (by norm_num) (by positivity)]
    exact log_le_log (by positivity) (by exact_mod_cast (show 2*c.x u ≤ c.x v by omega))
  have bb (i) : c.loop.x u ≤ c.loop.x i ∧ c.loop.x i ≤ c.loop.x v := by
    simp only [loop]; exact_mod_cast b i
  have e2 : (2:ℝ)/j = 1/j+1/j := by ring
  have f := T01 c.loop c.primitive u v bb j (by omega)
    (by linarith [one_div_pos.mpr pj]) (by linarith)
  rw [log_div pk.ne' pj.ne',div_le_iff₀ p2] at f
  refine ⟨lengthBound c u mn h1,?_⟩
  rw [← sub_le_iff_le_add']
  apply f.trans
  apply mul_le_mul_of_nonneg_right _ p2.le
  exact mul_le_mul (by linarith) (by linarith [show (4:ℝ)/j = 2/j+2/j by ring])
    (by linarith [one_div_pos.mpr pj,one_div_pos.mpr (by exact_mod_cast (show 0 < periodT w by omega) :
      (0:ℝ)<periodT w)]) (by linarith [Nat.cast_nonneg (α := ℝ) (lengthL w u v)])
end Cycle
end Collatz
