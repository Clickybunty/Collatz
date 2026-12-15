import CollatzFormal.Near

open Real
noncomputable section
namespace Collatz
def J := ⌈16*K⌉₊
def cutoff := max 2 (max (cut J) (((2*exp 1)^kappa*(4*(J:ℝ))^K)^2))
def gap := min (1/cutoff) ((2:ℝ)^((1:ℝ)+1/J)-2)

theorem J_lower : 16*K ≤ (J:ℝ) := Nat.le_ceil _
theorem Jpos : 64 < (J:ℝ) := by linarith [J_lower,bigK]

theorem gap_pos : 0 < gap := by
  have p : 0 < (J:ℝ) := by linarith [Jpos]
  have z : 0 < cutoff := lt_of_lt_of_le (by norm_num : (0:ℝ) < 2) (le_max_left ..)
  apply lt_min (by positivity)
  have := Real.rpow_lt_rpow_of_exponent_lt (by norm_num : (1:ℝ)<2)
    (show (1:ℝ)<1+1/J by linarith [one_div_pos.mpr p])
  rw [Real.rpow_one] at this
  linarith

theorem height_test {w : Word} (c : Cycle w) (u v : ℕ) {y : ℝ} :
    (c.x v:ℝ) ≤ (2:ℝ)^y*c.x u ↔ widthLog c.loop u v ≤ y := by
  have p (i) : (0:ℝ) < c.x i := by exact_mod_cast (show 0 < c.x i by have := c.large i; omega)
  rw [← log_le_log_iff (p v) (mul_pos (by positivity) (p u)),
    log_mul (by positivity) (p u).ne',log_rpow (by norm_num),c.H_eq,
    div_le_iff₀ (log_pos (by norm_num)),sub_le_iff_le_add]

theorem crush {N k H : ℝ} (p : 1 < N)
    (lo : log N < kappa*(1+log 2)+K*log k)
    (hi : log k ≤ log J + (2+log N/log 3)*(H-1+4/J)*log 2)
    (small : H ≤ 1+1/J) (b : cutoff ≤ N) : False := by
  have pj : 0 < (J:ℝ) := by linarith [Jpos]
  have pk : 0 < K := by linarith [bigK]
  have pn := log_pos p
  have p3 := log_pos (by norm_num : (1:ℝ)<3)
  have p2 := log_pos (by norm_num : (1:ℝ)<2)
  have r : 5/(J:ℝ) ≤ 1/(2*K) := by
    rw [div_le_div_iff₀ pj (by positivity)]
    linarith [J_lower]
  have r1 : 5/(J:ℝ) ≤ 1 := (div_le_iff₀ pj).mpr (by linarith [Jpos])
  have h : log k ≤ log (4*J)+log N/(2*K) := by
    rw [log_mul (by norm_num) pj.ne',show (4:ℝ)=2^2 by norm_num,log_pow]
    have a : (2+log N/log 3)*(H-1+4/J)*log 2 ≤
        (2+log N/log 3)*(5/J)*log 2 := by
      gcongr
      linarith [show (5:ℝ)/J = 1/J+4/J by ring]
    have y : log N/log 3*(5/J)*log 2 ≤ log N/(2*K) := by
      calc
        _ ≤ log N/log 3*(1/(2*K))*log 3 := by
          exact mul_le_mul (mul_le_mul_of_nonneg_left r (by positivity))
            (log_le_log (by norm_num) (by norm_num)) p2.le (by positivity)
        _ = _ := by field_simp
    norm_num
    linarith [mul_le_mul_of_nonneg_right r1 p2.le]
  have bd := (max_le_iff.mp (max_le_iff.mp b).2).2
  have z := log_le_log (by positivity) bd
  rw [log_pow,log_mul (by positivity) (by positivity),log_rpow (by positivity),
    log_rpow (by positivity),log_mul (by norm_num) (by positivity),log_exp] at z
  push_cast at z
  have eq : K*(log N/(2*K)) = log N/2 := by field_simp
  linarith [mul_le_mul_of_nonneg_left h pk.le]

theorem T03 {w : Word} (c : Cycle w) (u v : ℕ)
    (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) :
    (2+gap)*(c.x u:ℝ) < c.x v := by
  have pu : (1:ℝ) < c.x u := by exact_mod_cast c.large u
  have pos : (0:ℝ) < c.x u := by linarith
  by_contra! h
  by_cases sm : (c.x u:ℝ) < cutoff
  · have a := mul_le_mul_of_nonneg_right (show gap ≤ 1/cutoff from min_le_left ..) pos.le
    have d : 2*(c.x u:ℝ)+3 ≤ c.x v := by exact_mod_cast c.J06 u v b
    have y : 1/cutoff*c.x u < 1 := by rw [one_div,inv_mul_eq_div]; exact (div_lt_one (by linarith)).mpr sm
    linarith
  have pj : 0 < (J:ℝ) := by linarith [Jpos]
  have eq := (height_test c u v (y := 1+1/J)).mp (h.trans
    (mul_le_mul_of_nonneg_right (by linarith [show gap ≤ (2:ℝ)^(1+1/(J:ℝ))-2 from min_le_right ..]) pos.le))
  have small : 1/(J:ℝ) < 1/4 := by rw [div_lt_iff₀ pj]; linarith [Jpos]
  have hm : c.x v ≤ 3*c.x u := by
    have le : (2:ℝ)^(1+1/(J:ℝ)) ≤ 3 := by
      apply (log_le_log_iff (by positivity) (by norm_num)).mp
      rw [log_rpow (by norm_num)]
      have t := log_lt_log (by norm_num) (by norm_num : (2:ℝ)^5 < 3^4)
      rw [log_pow,log_pow] at t
      norm_num at t
      nlinarith [log_two_gt_d9]
    exact_mod_cast (((height_test c u v).mpr eq).trans (mul_le_mul_of_nonneg_right le pos.le))
  have hJ : 2 ≤ J := by exact_mod_cast (show (2:ℝ) ≤ J by linarith [Jpos])
  have bb := le_of_not_gt sm
  obtain ⟨lo,hi⟩ := c.near u v b J hJ (max_le_iff.mp (max_le_iff.mp bb).2).1 hm
    (by linarith [show (2:ℝ)/J = 2*(1/J) by ring])
  exact crush pu lo hi eq bb

theorem universalGap : ∃ ε : ℝ, 0 < ε ∧ ∀ (w : Word) (c : Cycle w) (u v : ℕ),
    (∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) → (2+ε)*(c.x u:ℝ) < c.x v :=
  ⟨gap,gap_pos,fun _ c u v => T03 c u v⟩
end Collatz
